package com.portfolio.booking.booking;

import static com.portfolio.booking.support.TestFixtures.TUESDAY;
import static com.portfolio.booking.support.TestFixtures.taipeiOffset;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import com.portfolio.booking.auth.User;
import com.portfolio.booking.shop.Shop;
import com.portfolio.booking.support.IntegrationTest;
import java.time.OffsetDateTime;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.dao.DuplicateKeyException;

/**
 * Tests the partial unique index uq_bookings_active_slot with plain SQL, bypassing all Java code.
 * This shows the database itself refuses a double booking, whatever the application does.
 */
class BookingConstraintIntegrationTest extends IntegrationTest {

    private static final OffsetDateTime TEN_AM = taipeiOffset(TUESDAY, 10);

    private Shop shop;
    private User alice;
    private User bob;

    @BeforeEach
    void setUp() {
        shop = fixtures.openEveryDay(fixtures.owner());
        alice = fixtures.customer();
        bob = fixtures.customer();
    }

    @Test
    void twoConfirmedBookingsForTheSameSlotAreRejected() {
        insert(shop, alice, TEN_AM, "CONFIRMED");

        assertThatThrownBy(() -> insert(shop, bob, TEN_AM, "CONFIRMED"))
                .isInstanceOf(DuplicateKeyException.class)
                .hasMessageContaining("uq_bookings_active_slot");
    }

    @Test
    void cancelledBookingsDoNotBlockTheSlot() {
        insert(shop, alice, TEN_AM, "CANCELLED");
        insert(shop, bob, TEN_AM, "CANCELLED");
        insert(shop, bob, TEN_AM, "CONFIRMED");

        assertThat(count("status = 'CONFIRMED'")).isEqualTo(1);
        assertThat(count("status = 'CANCELLED'")).isEqualTo(2);
    }

    @Test
    void theSameTimeAtDifferentShopsIsFine() {
        Shop otherShop = fixtures.openEveryDay(fixtures.owner());

        insert(shop, alice, TEN_AM, "CONFIRMED");
        insert(otherShop, bob, TEN_AM, "CONFIRMED");

        assertThat(count("status = 'CONFIRMED'")).isEqualTo(2);
    }

    @Test
    void movingABookingOntoATakenSlotWithUpdateIsRejectedToo() {
        insert(shop, alice, TEN_AM, "CONFIRMED");
        insert(shop, bob, taipeiOffset(TUESDAY, 11), "CONFIRMED");

        assertThatThrownBy(() -> jdbc.update(
                "UPDATE bookings SET start_at = ?, end_at = ? WHERE customer_id = ?",
                TEN_AM, TEN_AM.plusHours(1), bob.getId()))
                .isInstanceOf(DuplicateKeyException.class);
    }

    private void insert(Shop s, User customer, OffsetDateTime start, String status) {
        jdbc.update("""
                INSERT INTO bookings (shop_id, customer_id, start_at, end_at, status)
                VALUES (?, ?, ?, ?, ?)""", s.getId(), customer.getId(), start, start.plusHours(1), status);
    }

    private int count(String where) {
        return jdbc.queryForObject("SELECT count(*) FROM bookings WHERE " + where, Integer.class);
    }
}
