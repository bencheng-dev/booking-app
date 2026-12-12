package com.portfolio.booking.shop;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import com.portfolio.booking.shop.SlotGrid.Slot;
import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.ZoneId;
import java.util.List;
import org.junit.jupiter.api.Test;

class SlotGridTest {

    private static final ZoneId TAIPEI = ZoneId.of("Asia/Taipei");
    private static final ZoneId TOKYO = ZoneId.of("Asia/Tokyo");
    private static final LocalDate DATE = LocalDate.of(2026, 12, 20);

    @Test
    void splitsOpeningHoursIntoSlotsThatEndByClosingTime() {
        List<Slot> slots = SlotGrid.slotsFor(DATE, TAIPEI, LocalTime.of(10, 0), LocalTime.of(12, 0), 30);

        assertThat(slots).extracting(Slot::startAt).containsExactly(
                Instant.parse("2026-12-20T02:00:00Z"),
                Instant.parse("2026-12-20T02:30:00Z"),
                Instant.parse("2026-12-20T03:00:00Z"),
                Instant.parse("2026-12-20T03:30:00Z"));
        assertThat(slots.getLast().endAt()).isEqualTo(Instant.parse("2026-12-20T04:00:00Z"));
    }

    @Test
    void dropsTheLastSlotIfItWouldRunPastClosingTime() {
        // 11:00-20:00 with 90-minute slots: 11:00 ... 17:00 fit; 18:30 would end at 20:00 and still fits.
        List<Slot> slots = SlotGrid.slotsFor(DATE, TOKYO, LocalTime.of(11, 0), LocalTime.of(19, 59), 90);

        assertThat(slots).hasSize(5);
        assertThat(slots.getLast().startAt().atZone(TOKYO).toLocalTime()).isEqualTo(LocalTime.of(17, 0));
    }

    @Test
    void sameLocalTimeIsADifferentInstantInTaipeiAndTokyo() {
        Slot taipei = SlotGrid.slotsFor(DATE, TAIPEI, LocalTime.of(10, 0), LocalTime.of(11, 0), 60).getFirst();
        Slot tokyo = SlotGrid.slotsFor(DATE, TOKYO, LocalTime.of(10, 0), LocalTime.of(11, 0), 60).getFirst();

        // Tokyo is one hour ahead of Taipei, so 10:00 in Tokyo happens one hour earlier.
        assertThat(tokyo.startAt()).isEqualTo(taipei.startAt().minusSeconds(3600));
    }

    @Test
    void returnsNoSlotsWhenOpeningHoursAreShorterThanOneSlot() {
        assertThat(SlotGrid.slotsFor(DATE, TAIPEI, LocalTime.of(10, 0), LocalTime.of(10, 45), 60)).isEmpty();
    }

    @Test
    void handlesHoursRunningUpToMidnight() {
        List<Slot> slots = SlotGrid.slotsFor(DATE, TAIPEI, LocalTime.of(22, 0), LocalTime.of(23, 59), 60);

        assertThat(slots).hasSize(1);
        assertThat(slots.getFirst().startAt().atZone(TAIPEI).toLocalTime()).isEqualTo(LocalTime.of(22, 0));
    }

    @Test
    void rejectsNonPositiveSlotLength() {
        assertThatThrownBy(() -> SlotGrid.slotsFor(DATE, TAIPEI, LocalTime.of(10, 0), LocalTime.of(12, 0), 0))
                .isInstanceOf(IllegalArgumentException.class);
    }
}
