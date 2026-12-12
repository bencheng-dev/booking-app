package com.portfolio.booking.booking;

import static com.portfolio.booking.support.TestFixtures.TUESDAY;
import static com.portfolio.booking.support.TestFixtures.taipei;
import static com.portfolio.booking.support.TestFixtures.taipeiOffset;
import static org.assertj.core.api.Assertions.assertThat;

import com.portfolio.booking.auth.User;
import com.portfolio.booking.booking.BookingDtos.BookingResponse;
import com.portfolio.booking.booking.BookingDtos.CreateBookingRequest;
import com.portfolio.booking.common.ApiException;
import com.portfolio.booking.common.ErrorCode;
import com.portfolio.booking.shop.Shop;
import com.portfolio.booking.support.Concurrency;
import com.portfolio.booking.support.Concurrency.Outcome;
import com.portfolio.booking.support.IntegrationTest;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.stream.IntStream;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.RepeatedTest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.ObjectOptimisticLockingFailureException;

/**
 * The core claim of the project: under truly simultaneous requests, a slot is never booked twice.
 * <p>
 * Each test is repeated, because a race condition can hide on a single lucky run.
 */
class BookingConcurrencyIntegrationTest extends IntegrationTest {

    private static final int REPEATS = 5;

    @Autowired
    private BookingService bookingService;

    @RepeatedTest(REPEATS)
    @DisplayName("20 customers book the same slot at once: exactly 1 succeeds, 19 get SLOT_ALREADY_BOOKED")
    void onlyOneOfManySimultaneousBookingsGetsTheSlot() throws Exception {
        Shop shop = fixtures.openEveryDay(fixtures.owner());
        List<User> customers = IntStream.range(0, 20).mapToObj(i -> fixtures.customer()).toList();
        OffsetDateTime tenAm = taipeiOffset(TUESDAY, 10);

        List<Outcome<BookingResponse>> outcomes = Concurrency.runAtOnce(customers.stream()
                .<Callable<BookingResponse>>map(c -> () ->
                        bookingService.create(c.getId(), new CreateBookingRequest(shop.getId(), tenAm, null)))
                .toList());

        assertThat(outcomes).filteredOn(Outcome::succeeded).hasSize(1);
        assertThat(outcomes).filteredOn(o -> !o.succeeded()).hasSize(19)
                .allSatisfy(o -> assertErrorCode(o.error(), ErrorCode.SLOT_ALREADY_BOOKED));
        assertThat(confirmedAt(shop, tenAm)).isEqualTo(1);
    }

    @RepeatedTest(REPEATS)
    @DisplayName("10 customers move their bookings to the same free slot at once: exactly 1 succeeds")
    void onlyOneOfManySimultaneousReschedulesGetsTheFreeSlot() throws Exception {
        Shop shop = fixtures.openEveryDay(fixtures.owner());
        // 10 customers hold 09:00 ... 18:00. 20:00 is free.
        List<long[]> held = IntStream.range(0, 10).mapToObj(i -> {
            User c = fixtures.customer();
            BookingResponse b = bookingService.create(c.getId(),
                    new CreateBookingRequest(shop.getId(), taipeiOffset(TUESDAY, 9 + i), null));
            return new long[] {c.getId(), b.id()};
        }).toList();
        OffsetDateTime eightPm = taipeiOffset(TUESDAY, 20);

        List<Outcome<BookingResponse>> outcomes = Concurrency.runAtOnce(held.stream()
                .<Callable<BookingResponse>>map(h -> () ->
                        bookingService.reschedule(h[0], h[1], eightPm.toInstant()))
                .toList());

        assertThat(outcomes).filteredOn(Outcome::succeeded).hasSize(1);
        assertThat(outcomes).filteredOn(o -> !o.succeeded()).hasSize(9)
                .allSatisfy(o -> assertErrorCode(o.error(), ErrorCode.SLOT_ALREADY_BOOKED));
        assertThat(confirmedAt(shop, eightPm)).isEqualTo(1);
        // The 9 failed moves were rolled back: nobody lost their original booking, and no slot is doubled.
        assertThat(jdbc.queryForObject(
                "SELECT count(DISTINCT start_at) FROM bookings WHERE shop_id = ? AND status = 'CONFIRMED'",
                Integer.class, shop.getId())).isEqualTo(10);
    }

    /**
     * Cancel and reschedule hit the SAME booking at once. Without the @Version optimistic lock, a "lost update"
     * can happen: both report success, but the cancel writes back the old start time and silently undoes the
     * reschedule. Whatever the timing, the final row must match one valid order of events.
     */
    @RepeatedTest(REPEATS)
    @DisplayName("Cancel and reschedule of one booking at once never lose an update")
    void cancelAndRescheduleOfTheSameBookingNeverLoseAnUpdate() throws Exception {
        Shop shop = fixtures.openEveryDay(fixtures.owner());
        User customer = fixtures.customer();
        Long bookingId = bookingService.create(customer.getId(),
                new CreateBookingRequest(shop.getId(), taipeiOffset(TUESDAY, 10), null)).id();

        List<Outcome<BookingResponse>> outcomes = Concurrency.runAtOnce(List.of(
                () -> bookingService.cancelByCustomer(customer.getId(), bookingId),
                () -> bookingService.reschedule(customer.getId(), bookingId, taipei(TUESDAY, 11))));
        boolean cancelled = outcomes.get(0).succeeded();
        boolean rescheduled = outcomes.get(1).succeeded();

        var row = jdbc.queryForMap("SELECT status, start_at FROM bookings WHERE id = ?", bookingId);
        OffsetDateTime startAt = ((java.sql.Timestamp) row.get("start_at")).toInstant()
                .atOffset(java.time.ZoneOffset.UTC);
        String status = (String) row.get("status");

        assertThat(cancelled || rescheduled).as("at least one of them succeeds").isTrue();
        if (cancelled && rescheduled) {
            // Ran one after the other: reschedule first, then cancel. Both changes are kept.
            assertThat(status).isEqualTo("CANCELLED");
            assertThat(startAt.toInstant()).isEqualTo(taipei(TUESDAY, 11));
        } else if (cancelled) {
            assertThat(status).isEqualTo("CANCELLED");
            assertThat(startAt.toInstant()).isEqualTo(taipei(TUESDAY, 10));
            assertLostRace(outcomes.get(1).error());
        } else {
            assertThat(status).isEqualTo("CONFIRMED");
            assertThat(startAt.toInstant()).isEqualTo(taipei(TUESDAY, 11));
            assertLostRace(outcomes.get(0).error());
        }
    }

    /** The loser either saw the other change already (not modifiable) or was stopped by the version check. */
    private static void assertLostRace(Throwable error) {
        assertThat(error).satisfiesAnyOf(
                e -> assertThat(e).isInstanceOf(ObjectOptimisticLockingFailureException.class),
                e -> assertErrorCode(e, ErrorCode.BOOKING_NOT_MODIFIABLE));
    }

    private static void assertErrorCode(Throwable error, ErrorCode expected) {
        assertThat(error).isInstanceOfSatisfying(ApiException.class, e -> assertThat(e.code()).isEqualTo(expected));
    }

    private int confirmedAt(Shop shop, OffsetDateTime start) {
        return jdbc.queryForObject(
                "SELECT count(*) FROM bookings WHERE shop_id = ? AND start_at = ? AND status = 'CONFIRMED'",
                Integer.class, shop.getId(), start);
    }
}
