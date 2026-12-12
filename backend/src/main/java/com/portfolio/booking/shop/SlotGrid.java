package com.portfolio.booking.shop;

import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Pure calculation, no database: splits one day's opening hours into fixed-length slots.
 * <p>
 * Example: open 10:00, close 12:00, 30-minute slots gives 10:00, 10:30, 11:00, 11:30.
 * A slot must finish by closing time, so 11:30-12:00 is the last one.
 * Times are converted from the shop's local time zone to UTC instants.
 */
public final class SlotGrid {

    public record Slot(Instant startAt, Instant endAt) {
    }

    private SlotGrid() {
    }

    public static List<Slot> slotsFor(LocalDate date, ZoneId zone, LocalTime open, LocalTime close, int slotMinutes) {
        if (slotMinutes <= 0) {
            throw new IllegalArgumentException("slotMinutes must be positive");
        }
        // Work in "minutes since midnight" so the loop can never wrap past midnight.
        int openMinute = open.getHour() * 60 + open.getMinute();
        int closeMinute = close.getHour() * 60 + close.getMinute();
        List<Slot> slots = new ArrayList<>();
        for (int m = openMinute; m + slotMinutes <= closeMinute; m += slotMinutes) {
            ZonedDateTime start = ZonedDateTime.of(date, LocalTime.of(m / 60, m % 60), zone);
            slots.add(new Slot(start.toInstant(), start.plusMinutes(slotMinutes).toInstant()));
        }
        return slots;
    }
}
