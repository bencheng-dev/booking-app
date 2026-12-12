package com.portfolio.booking.shop;

import com.portfolio.booking.booking.BookingProperties;
import com.portfolio.booking.booking.BookingRepository;
import com.portfolio.booking.common.ApiException;
import com.portfolio.booking.common.ErrorCode;
import com.portfolio.booking.shop.ShopDtos.AvailabilityResponse;
import com.portfolio.booking.shop.ShopDtos.SlotResponse;
import com.portfolio.booking.shop.SlotGrid.Slot;
import java.time.Clock;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/** Works out which slots a shop offers on a date, and whether a requested start time is a real slot. */
@Service
public class AvailabilityService {

    private final ShopRepository shops;
    private final BusinessHourRepository businessHours;
    private final ClosedDateRepository closedDates;
    private final BookingRepository bookings;
    private final BookingProperties bookingProps;
    private final Clock clock;

    public AvailabilityService(ShopRepository shops, BusinessHourRepository businessHours,
            ClosedDateRepository closedDates, BookingRepository bookings, BookingProperties bookingProps,
            Clock clock) {
        this.shops = shops;
        this.businessHours = businessHours;
        this.closedDates = closedDates;
        this.bookings = bookings;
        this.bookingProps = bookingProps;
        this.clock = clock;
    }

    @Transactional(readOnly = true)
    public AvailabilityResponse availability(Long shopId, LocalDate date) {
        Shop shop = shops.findById(shopId)
                .orElseThrow(() -> new ApiException(ErrorCode.SHOP_NOT_FOUND, "Shop not found."));
        ZoneId zone = shop.zoneId();
        List<Slot> grid = slotsOn(shop, date);
        if (grid.isEmpty()) {
            return new AvailabilityResponse(shopId, date, shop.getTimezone(), true, List.of());
        }

        Instant from = date.atStartOfDay(zone).toInstant();
        Instant to = date.plusDays(1).atStartOfDay(zone).toInstant();
        Set<Instant> taken = new HashSet<>(bookings.findTakenStartTimes(shopId, from, to));
        Instant now = clock.instant();
        boolean withinWindow = !date.isAfter(lastBookableDate(zone));

        List<SlotResponse> slots = grid.stream()
                .map(s -> new SlotResponse(
                        s.startAt().atZone(zone).toOffsetDateTime(),
                        s.endAt().atZone(zone).toOffsetDateTime(),
                        withinWindow && s.startAt().isAfter(now) && !taken.contains(s.startAt())))
                .toList();
        return new AvailabilityResponse(shopId, date, shop.getTimezone(), false, slots);
    }

    /**
     * Checks that {@code startAt} is one of the shop's slots: in the future, within the booking window,
     * on an open day and aligned to the slot grid. Whether someone already holds it is NOT checked here:
     * the database unique index decides that, because only the database can see concurrent requests.
     */
    public Slot requireBookableSlot(Shop shop, Instant startAt) {
        ZoneId zone = shop.zoneId();
        if (!startAt.isAfter(clock.instant())) {
            throw notAvailable("This time is in the past.");
        }
        LocalDate date = startAt.atZone(zone).toLocalDate();
        if (date.isAfter(lastBookableDate(zone))) {
            throw notAvailable("Bookings open " + bookingProps.maxDaysAhead() + " days ahead.");
        }
        return slotsOn(shop, date).stream()
                .filter(s -> s.startAt().equals(startAt))
                .findFirst()
                .orElseThrow(() -> notAvailable("The shop does not offer this time slot."));
    }

    private List<Slot> slotsOn(Shop shop, LocalDate date) {
        if (closedDates.existsByShopIdAndClosedOn(shop.getId(), date)) {
            return List.of();
        }
        return businessHours.findByShopIdAndDayOfWeek(shop.getId(), date.getDayOfWeek())
                .map(h -> SlotGrid.slotsFor(date, shop.zoneId(), h.getOpenTime(), h.getCloseTime(),
                        shop.getSlotMinutes()))
                .orElse(List.of());
    }

    private LocalDate lastBookableDate(ZoneId zone) {
        return LocalDate.now(clock.withZone(zone)).plusDays(bookingProps.maxDaysAhead());
    }

    private static ApiException notAvailable(String detail) {
        return new ApiException(ErrorCode.SLOT_NOT_AVAILABLE, detail);
    }
}
