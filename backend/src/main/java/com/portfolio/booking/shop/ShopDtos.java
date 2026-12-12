package com.portfolio.booking.shop;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.OffsetDateTime;
import java.util.List;

public final class ShopDtos {

    private ShopDtos() {
    }

    public record ShopRequest(
            @NotBlank @Size(max = 100) String name,
            @Size(max = 1000) String description,
            @NotBlank @Size(max = 200) String address,
            @NotBlank @Size(max = 30) String phone,
            @NotBlank @Size(max = 50) String timezone,
            @NotNull Integer slotMinutes) {
    }

    /** dayOfWeek: 1 = Monday ... 7 = Sunday (ISO-8601). Times are the shop's local time, e.g. "10:00". */
    public record BusinessHourDto(
            @NotNull @Min(1) @Max(7) Integer dayOfWeek,
            @NotNull LocalTime openTime,
            @NotNull LocalTime closeTime) {

        static BusinessHourDto from(BusinessHour h) {
            return new BusinessHourDto(h.getDayOfWeek().getValue(), h.getOpenTime(), h.getCloseTime());
        }
    }

    public record BusinessHoursRequest(@NotNull @Size(max = 7) List<@Valid @NotNull BusinessHourDto> hours) {
    }

    public record ShopSummaryResponse(Long id, String name, String description, String address, String timezone,
            int slotMinutes) {

        static ShopSummaryResponse from(Shop s) {
            return new ShopSummaryResponse(s.getId(), s.getName(), s.getDescription(), s.getAddress(),
                    s.getTimezone(), s.getSlotMinutes());
        }
    }

    public record ShopDetailResponse(Long id, String name, String description, String address, String phone,
            String timezone, int slotMinutes, List<BusinessHourDto> businessHours) {

        static ShopDetailResponse from(Shop s, List<BusinessHour> hours) {
            return new ShopDetailResponse(s.getId(), s.getName(), s.getDescription(), s.getAddress(), s.getPhone(),
                    s.getTimezone(), s.getSlotMinutes(), hours.stream().map(BusinessHourDto::from).toList());
        }
    }

    public record ClosedDateRequest(@NotNull LocalDate date, @Size(max = 100) String reason) {
    }

    public record ClosedDateResponse(LocalDate date, String reason) {

        static ClosedDateResponse from(ClosedDate c) {
            return new ClosedDateResponse(c.getClosedOn(), c.getReason());
        }
    }

    /** Times are given with the shop's UTC offset, e.g. 2026-12-20T10:00:00+08:00. */
    public record SlotResponse(OffsetDateTime startAt, OffsetDateTime endAt, boolean available) {
    }

    public record AvailabilityResponse(Long shopId, LocalDate date, String timezone, boolean closed,
            List<SlotResponse> slots) {
    }
}
