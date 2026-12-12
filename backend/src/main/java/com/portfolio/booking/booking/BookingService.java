package com.portfolio.booking.booking;

import com.portfolio.booking.auth.User;
import com.portfolio.booking.auth.UserRepository;
import com.portfolio.booking.booking.BookingDtos.BookingResponse;
import com.portfolio.booking.booking.BookingDtos.CreateBookingRequest;
import com.portfolio.booking.booking.BookingDtos.Scope;
import com.portfolio.booking.common.ApiException;
import com.portfolio.booking.common.DbConstraints;
import com.portfolio.booking.common.ErrorCode;
import com.portfolio.booking.shop.AvailabilityService;
import com.portfolio.booking.shop.OwnerShopService;
import com.portfolio.booking.shop.Shop;
import com.portfolio.booking.shop.ShopRepository;
import com.portfolio.booking.shop.SlotGrid.Slot;
import java.time.Clock;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.List;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * How double booking is prevented:
 * <ol>
 *   <li>Check the request makes sense (real slot, in the future, shop open). That's ordinary validation.</li>
 *   <li>Just INSERT/UPDATE. We do NOT "check if the slot is free, then insert": two requests can both pass that
 *       check before either one inserts (a race condition).</li>
 *   <li>The partial unique index {@code uq_bookings_active_slot} lets only one CONFIRMED booking exist per
 *       shop + start time. The database handles concurrent writers safely, so the second write fails.</li>
 *   <li>We catch that failure and return 409 SLOT_ALREADY_BOOKED.</li>
 * </ol>
 */
@Service
public class BookingService {

    static final String ACTIVE_SLOT_CONSTRAINT = "uq_bookings_active_slot";

    private final BookingRepository bookings;
    private final ShopRepository shops;
    private final UserRepository users;
    private final AvailabilityService availability;
    private final OwnerShopService ownerShops;
    private final Clock clock;

    public BookingService(BookingRepository bookings, ShopRepository shops, UserRepository users,
            AvailabilityService availability, OwnerShopService ownerShops, Clock clock) {
        this.bookings = bookings;
        this.shops = shops;
        this.users = users;
        this.availability = availability;
        this.ownerShops = ownerShops;
        this.clock = clock;
    }

    @Transactional
    public BookingResponse create(Long customerId, CreateBookingRequest req) {
        Shop shop = shops.findById(req.shopId())
                .orElseThrow(() -> new ApiException(ErrorCode.SHOP_NOT_FOUND, "Shop not found."));
        Slot slot = availability.requireBookableSlot(shop, req.startAt().toInstant());
        User customer = users.getReferenceById(customerId);
        Booking booking = Booking.confirmed(shop, customer, slot.startAt(), slot.endAt(), req.note());
        saveGuardingSlot(booking);
        return BookingResponse.from(booking);
    }

    /**
     * Moves the booking to a new slot by updating the same row inside one transaction. The unique index
     * also guards UPDATEs, so moving into a taken slot fails exactly like a new booking would.
     */
    @Transactional
    public BookingResponse reschedule(Long customerId, Long bookingId, Instant newStartAt) {
        Booking booking = requireCustomerBooking(customerId, bookingId);
        requireModifiable(booking);
        Slot slot = availability.requireBookableSlot(booking.getShop(), newStartAt);
        if (!slot.startAt().equals(booking.getStartAt())) {
            booking.reschedule(slot.startAt(), slot.endAt());
            saveGuardingSlot(booking);
        }
        return BookingResponse.from(booking);
    }

    @Transactional
    public BookingResponse cancelByCustomer(Long customerId, Long bookingId) {
        Booking booking = requireCustomerBooking(customerId, bookingId);
        requireModifiable(booking);
        booking.cancel(CancelledBy.CUSTOMER, clock.instant());
        return BookingResponse.from(booking);
    }

    @Transactional
    public BookingResponse cancelByOwner(Long ownerId, Long bookingId) {
        Booking booking = bookings.findWithDetailsById(bookingId)
                .filter(b -> b.getShop().getOwnerId().equals(ownerId))
                .orElseThrow(BookingService::notFound);
        requireModifiable(booking);
        booking.cancel(CancelledBy.OWNER, clock.instant());
        return BookingResponse.from(booking);
    }

    @Transactional(readOnly = true)
    public BookingResponse get(Long customerId, Long bookingId) {
        return BookingResponse.from(requireCustomerBooking(customerId, bookingId));
    }

    @Transactional(readOnly = true)
    public List<BookingResponse> myBookings(Long customerId, Scope scope) {
        Instant now = clock.instant();
        List<Booking> list = scope == Scope.PAST
                ? bookings.findPastForCustomer(customerId, now)
                : bookings.findUpcomingForCustomer(customerId, now);
        return list.stream().map(BookingResponse::from).toList();
    }

    /** All bookings (including cancelled) on one local date of the owner's shop. */
    @Transactional(readOnly = true)
    public List<BookingResponse> shopBookingsOn(Long ownerId, LocalDate date) {
        Shop shop = ownerShops.requireShop(ownerId);
        ZoneId zone = shop.zoneId();
        return bookings.findForShopBetween(shop.getId(), date.atStartOfDay(zone).toInstant(),
                        date.plusDays(1).atStartOfDay(zone).toInstant())
                .stream().map(BookingResponse::from).toList();
    }

    private void saveGuardingSlot(Booking booking) {
        try {
            // saveAndFlush sends the SQL now (not at commit), so the constraint error surfaces here.
            bookings.saveAndFlush(booking);
        } catch (DataIntegrityViolationException ex) {
            if (DbConstraints.isViolation(ex, ACTIVE_SLOT_CONSTRAINT)) {
                throw new ApiException(ErrorCode.SLOT_ALREADY_BOOKED, "Someone has just booked this slot.");
            }
            throw ex;
        }
    }

    /** Someone else's booking gives 404, not 403, so ids can't be probed to learn which bookings exist. */
    private Booking requireCustomerBooking(Long customerId, Long bookingId) {
        return bookings.findWithDetailsById(bookingId)
                .filter(b -> b.getCustomer().getId().equals(customerId))
                .orElseThrow(BookingService::notFound);
    }

    private void requireModifiable(Booking booking) {
        if (!booking.isModifiable(clock.instant())) {
            throw new ApiException(ErrorCode.BOOKING_NOT_MODIFIABLE,
                    "Only upcoming confirmed bookings can be changed.");
        }
    }

    private static ApiException notFound() {
        return new ApiException(ErrorCode.BOOKING_NOT_FOUND, "Booking not found.");
    }
}
