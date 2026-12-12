package com.portfolio.booking.shop;

import com.portfolio.booking.booking.BookingRepository;
import com.portfolio.booking.booking.BookingStatus;
import com.portfolio.booking.common.ApiException;
import com.portfolio.booking.common.DbConstraints;
import com.portfolio.booking.common.ErrorCode;
import com.portfolio.booking.shop.ShopDtos.BusinessHourDto;
import com.portfolio.booking.shop.ShopDtos.ClosedDateRequest;
import com.portfolio.booking.shop.ShopDtos.ClosedDateResponse;
import com.portfolio.booking.shop.ShopDtos.ShopDetailResponse;
import com.portfolio.booking.shop.ShopDtos.ShopRequest;
import java.time.Clock;
import java.time.DateTimeException;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/** Shop management for the logged-in owner. Every method looks up "my shop" from the owner id in the JWT. */
@Service
public class OwnerShopService {

    static final Set<Integer> ALLOWED_SLOT_MINUTES = Set.of(15, 30, 45, 60, 90, 120);

    private final ShopRepository shops;
    private final BusinessHourRepository businessHours;
    private final ClosedDateRepository closedDates;
    private final BookingRepository bookings;
    private final Clock clock;

    public OwnerShopService(ShopRepository shops, BusinessHourRepository businessHours,
            ClosedDateRepository closedDates, BookingRepository bookings, Clock clock) {
        this.shops = shops;
        this.businessHours = businessHours;
        this.closedDates = closedDates;
        this.bookings = bookings;
        this.clock = clock;
    }

    @Transactional
    public ShopDetailResponse create(Long ownerId, ShopRequest req) {
        if (shops.existsByOwnerId(ownerId)) {
            throw new ApiException(ErrorCode.SHOP_ALREADY_EXISTS, "This account already has a shop.");
        }
        validate(req);
        Shop shop = new Shop(ownerId, req.name().trim(), description(req), req.address().trim(), req.phone().trim(),
                req.timezone(), req.slotMinutes());
        try {
            shops.saveAndFlush(shop);
        } catch (DataIntegrityViolationException ex) {
            if (DbConstraints.isViolation(ex, "uq_shops_owner")) {
                throw new ApiException(ErrorCode.SHOP_ALREADY_EXISTS, "This account already has a shop.");
            }
            throw ex;
        }
        return ShopDetailResponse.from(shop, List.of());
    }

    @Transactional(readOnly = true)
    public ShopDetailResponse myShop(Long ownerId) {
        Shop shop = requireShop(ownerId);
        return ShopDetailResponse.from(shop, businessHours.findByShopIdOrderByDayOfWeekAsc(shop.getId()));
    }

    @Transactional
    public ShopDetailResponse update(Long ownerId, ShopRequest req) {
        Shop shop = requireShop(ownerId);
        validate(req);
        boolean scheduleChanged = shop.getSlotMinutes() != req.slotMinutes() || !shop.getTimezone().equals(req.timezone());
        // Changing slot length or time zone would move the slot grid away from existing bookings
        // (e.g. a 60-min booking at 10:00 and a new 30-min slot at 10:30 would overlap), so we refuse it
        // while future bookings exist.
        if (scheduleChanged && bookings.existsByShopIdAndStatusAndStartAtAfter(shop.getId(), BookingStatus.CONFIRMED,
                clock.instant())) {
            throw new ApiException(ErrorCode.SCHEDULE_SETTINGS_LOCKED,
                    "Slot length and time zone can't change while future bookings exist.");
        }
        shop.update(req.name().trim(), description(req), req.address().trim(), req.phone().trim(), req.timezone(),
                req.slotMinutes());
        return ShopDetailResponse.from(shop, businessHours.findByShopIdOrderByDayOfWeekAsc(shop.getId()));
    }

    /** Replaces the whole week in one go: simpler for the app than editing day by day. */
    @Transactional
    public List<BusinessHourDto> replaceBusinessHours(Long ownerId, List<BusinessHourDto> hours) {
        Shop shop = requireShop(ownerId);
        Set<Integer> seen = new HashSet<>();
        for (BusinessHourDto h : hours) {
            if (!seen.add(h.dayOfWeek())) {
                throw validation("Each weekday may appear only once.");
            }
            if (!h.openTime().isBefore(h.closeTime())) {
                throw validation("Opening time must be before closing time.");
            }
        }
        businessHours.deleteAllByShopId(shop.getId());
        businessHours.saveAll(hours.stream()
                .map(h -> new BusinessHour(shop.getId(), DayOfWeek.of(h.dayOfWeek()), h.openTime(), h.closeTime()))
                .toList());
        return businessHours.findByShopIdOrderByDayOfWeekAsc(shop.getId()).stream().map(BusinessHourDto::from).toList();
    }

    @Transactional(readOnly = true)
    public List<BusinessHourDto> businessHours(Long ownerId) {
        Shop shop = requireShop(ownerId);
        return businessHours.findByShopIdOrderByDayOfWeekAsc(shop.getId()).stream().map(BusinessHourDto::from).toList();
    }

    @Transactional(readOnly = true)
    public List<ClosedDateResponse> upcomingClosedDates(Long ownerId) {
        Shop shop = requireShop(ownerId);
        LocalDate today = LocalDate.now(clock.withZone(shop.zoneId()));
        return closedDates.findByShopIdAndClosedOnGreaterThanEqualOrderByClosedOnAsc(shop.getId(), today).stream()
                .map(ClosedDateResponse::from).toList();
    }

    /** Existing bookings on that day are kept: the owner decides whether to cancel them. */
    @Transactional
    public ClosedDateResponse addClosedDate(Long ownerId, ClosedDateRequest req) {
        Shop shop = requireShop(ownerId);
        if (closedDates.existsByShopIdAndClosedOn(shop.getId(), req.date())) {
            throw new ApiException(ErrorCode.CLOSED_DATE_ALREADY_EXISTS, "This date is already marked as closed.");
        }
        ClosedDate closed = new ClosedDate(shop.getId(), req.date(), req.reason() == null ? "" : req.reason().trim());
        try {
            closedDates.saveAndFlush(closed);
        } catch (DataIntegrityViolationException ex) {
            if (DbConstraints.isViolation(ex, "uq_closed_dates_day")) {
                throw new ApiException(ErrorCode.CLOSED_DATE_ALREADY_EXISTS, "This date is already marked as closed.");
            }
            throw ex;
        }
        return ClosedDateResponse.from(closed);
    }

    @Transactional
    public void removeClosedDate(Long ownerId, LocalDate date) {
        Shop shop = requireShop(ownerId);
        if (closedDates.deleteByShopIdAndClosedOn(shop.getId(), date) == 0) {
            throw new ApiException(ErrorCode.CLOSED_DATE_NOT_FOUND, "This date is not marked as closed.");
        }
    }

    public Shop requireShop(Long ownerId) {
        return shops.findByOwnerId(ownerId)
                .orElseThrow(() -> new ApiException(ErrorCode.SHOP_NOT_FOUND, "Create your shop first."));
    }

    private static void validate(ShopRequest req) {
        if (!ALLOWED_SLOT_MINUTES.contains(req.slotMinutes())) {
            throw validation("slotMinutes must be one of " + ALLOWED_SLOT_MINUTES + ".");
        }
        try {
            ZoneId.of(req.timezone());
        } catch (DateTimeException ex) {
            throw validation("Unknown time zone: " + req.timezone());
        }
    }

    private static String description(ShopRequest req) {
        return req.description() == null ? "" : req.description().trim();
    }

    private static ApiException validation(String detail) {
        return new ApiException(ErrorCode.VALIDATION_FAILED, detail);
    }
}
