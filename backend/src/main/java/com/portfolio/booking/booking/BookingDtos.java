package com.portfolio.booking.booking;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.time.OffsetDateTime;
import java.time.ZoneId;

public final class BookingDtos {

    private BookingDtos() {
    }

    /** startAt must include an offset, e.g. 2026-12-20T10:00:00+08:00, so there is no time-zone guessing. */
    public record CreateBookingRequest(@NotNull Long shopId, @NotNull OffsetDateTime startAt,
            @Size(max = 200) String note) {
    }

    public record RescheduleRequest(@NotNull OffsetDateTime startAt) {
    }

    public enum Scope {
        UPCOMING,
        PAST
    }

    /** Times are returned in the shop's own time zone, which is what the user expects to see. */
    public record BookingResponse(Long id, Long shopId, String shopName, String shopTimezone, Long customerId,
            String customerName, OffsetDateTime startAt, OffsetDateTime endAt, BookingStatus status, String note,
            CancelledBy cancelledBy) {

        static BookingResponse from(Booking b) {
            ZoneId zone = b.getShop().zoneId();
            return new BookingResponse(b.getId(), b.getShop().getId(), b.getShop().getName(),
                    b.getShop().getTimezone(), b.getCustomer().getId(), b.getCustomer().getDisplayName(),
                    b.getStartAt().atZone(zone).toOffsetDateTime(), b.getEndAt().atZone(zone).toOffsetDateTime(),
                    b.getStatus(), b.getNote(), b.getCancelledBy());
        }
    }
}
