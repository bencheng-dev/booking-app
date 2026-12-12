package com.portfolio.booking.booking;

import static com.portfolio.booking.support.TestFixtures.TUESDAY;
import static com.portfolio.booking.support.TestFixtures.taipei;
import static com.portfolio.booking.support.TestFixtures.taipeiOffset;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import com.portfolio.booking.auth.User;
import com.portfolio.booking.booking.BookingDtos.BookingResponse;
import com.portfolio.booking.booking.BookingDtos.CreateBookingRequest;
import com.portfolio.booking.booking.BookingDtos.Scope;
import com.portfolio.booking.common.ApiException;
import com.portfolio.booking.common.ErrorCode;
import com.portfolio.booking.shop.Shop;
import com.portfolio.booking.support.IntegrationTest;
import java.time.DayOfWeek;
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.OffsetDateTime;
import org.assertj.core.api.ThrowableAssert.ThrowingCallable;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.ObjectOptimisticLockingFailureException;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.TransactionDefinition;
import org.springframework.transaction.support.TransactionTemplate;

/** Business rules of booking, cancelling and rescheduling. The test clock is Monday 2026-12-14 08:00 Taipei. */
class BookingRulesIntegrationTest extends IntegrationTest {

    @Autowired
    private BookingService bookingService;

    @Autowired
    private BookingRepository bookingRepository;

    @Autowired
    private PlatformTransactionManager txManager;

    private Shop shop;
    private User customer;

    @BeforeEach
    void setUp() {
        shop = fixtures.openEveryDay(fixtures.owner());
        customer = fixtures.customer();
    }

    @Nested
    class Creating {

        @Test
        void bookingAValidSlotReturnsItInTheShopsTimeZone() {
            BookingResponse b = book(customer, taipeiOffset(TUESDAY, 10));

            assertThat(b.status()).isEqualTo(BookingStatus.CONFIRMED);
            assertThat(b.startAt()).hasToString("2026-12-15T10:00+08:00");
            assertThat(b.endAt()).hasToString("2026-12-15T11:00+08:00");
        }

        @Test
        void theSameMomentWrittenInUtcIsTheSameSlot() {
            book(customer, taipeiOffset(TUESDAY, 10));

            OffsetDateTime sameMomentInUtc = OffsetDateTime.parse("2026-12-15T02:00:00Z");
            assertCode(() -> book(fixtures.customer(), sameMomentInUtc), ErrorCode.SLOT_ALREADY_BOOKED);
        }

        @Test
        void rejectsATimeInThePast() {
            clock.setInstant(taipei(TUESDAY, 11));

            assertCode(() -> book(customer, taipeiOffset(TUESDAY, 10)), ErrorCode.SLOT_NOT_AVAILABLE);
        }

        @Test
        void rejectsATimeNotOnTheSlotGrid() {
            OffsetDateTime halfPastTen = taipeiOffset(TUESDAY, 10).plusMinutes(30);

            assertCode(() -> book(customer, halfPastTen), ErrorCode.SLOT_NOT_AVAILABLE);
        }

        @Test
        void rejectsASlotThatWouldEndAfterClosingTime() {
            // Open until 21:00 with 60-minute slots: the last slot starts at 20:00.
            assertCode(() -> book(customer, taipeiOffset(TUESDAY, 21)), ErrorCode.SLOT_NOT_AVAILABLE);
        }

        @Test
        void rejectsAWeekdayWithoutBusinessHours() {
            Shop closedOnSunday = fixtures.shop(fixtures.owner(), 60, LocalTime.of(9, 0), LocalTime.of(18, 0),
                    DayOfWeek.MONDAY, DayOfWeek.TUESDAY, DayOfWeek.WEDNESDAY, DayOfWeek.THURSDAY,
                    DayOfWeek.FRIDAY, DayOfWeek.SATURDAY);
            LocalDate sunday = LocalDate.of(2026, 12, 20);

            assertCode(() -> bookingService.create(customer.getId(),
                    new CreateBookingRequest(closedOnSunday.getId(), taipeiOffset(sunday, 10), null)),
                    ErrorCode.SLOT_NOT_AVAILABLE);
        }

        @Test
        void rejectsAClosedDate() {
            fixtures.closeOn(shop, TUESDAY);

            assertCode(() -> book(customer, taipeiOffset(TUESDAY, 10)), ErrorCode.SLOT_NOT_AVAILABLE);
        }

        @Test
        void acceptsUpTo60DaysAheadButNotFurther() {
            LocalDate today = LocalDate.of(2026, 12, 14);

            book(customer, taipeiOffset(today.plusDays(60), 10));
            assertCode(() -> book(customer, taipeiOffset(today.plusDays(61), 10)), ErrorCode.SLOT_NOT_AVAILABLE);
        }

        @Test
        void rejectsAnUnknownShop() {
            assertCode(() -> bookingService.create(customer.getId(),
                    new CreateBookingRequest(999_999L, taipeiOffset(TUESDAY, 10), null)), ErrorCode.SHOP_NOT_FOUND);
        }

        @Test
        void aCancelledSlotCanBeBookedAgain() {
            BookingResponse first = book(customer, taipeiOffset(TUESDAY, 10));
            bookingService.cancelByCustomer(customer.getId(), first.id());

            BookingResponse second = book(fixtures.customer(), taipeiOffset(TUESDAY, 10));

            assertThat(second.status()).isEqualTo(BookingStatus.CONFIRMED);
        }
    }

    @Nested
    class CancellingAndRescheduling {

        @Test
        void customerCanCancelAnUpcomingBooking() {
            BookingResponse b = book(customer, taipeiOffset(TUESDAY, 10));

            BookingResponse cancelled = bookingService.cancelByCustomer(customer.getId(), b.id());

            assertThat(cancelled.status()).isEqualTo(BookingStatus.CANCELLED);
            assertThat(cancelled.cancelledBy()).isEqualTo(CancelledBy.CUSTOMER);
        }

        @Test
        void cannotCancelTwice() {
            BookingResponse b = book(customer, taipeiOffset(TUESDAY, 10));
            bookingService.cancelByCustomer(customer.getId(), b.id());

            assertCode(() -> bookingService.cancelByCustomer(customer.getId(), b.id()),
                    ErrorCode.BOOKING_NOT_MODIFIABLE);
        }

        @Test
        void cannotCancelOrMoveABookingThatHasStarted() {
            BookingResponse b = book(customer, taipeiOffset(TUESDAY, 10));
            clock.setInstant(taipei(TUESDAY, 10));

            assertCode(() -> bookingService.cancelByCustomer(customer.getId(), b.id()),
                    ErrorCode.BOOKING_NOT_MODIFIABLE);
            assertCode(() -> bookingService.reschedule(customer.getId(), b.id(), taipei(TUESDAY, 15)),
                    ErrorCode.BOOKING_NOT_MODIFIABLE);
        }

        @Test
        void anotherCustomersBookingLooksLikeItDoesNotExist() {
            BookingResponse b = book(customer, taipeiOffset(TUESDAY, 10));
            User stranger = fixtures.customer();

            assertCode(() -> bookingService.get(stranger.getId(), b.id()), ErrorCode.BOOKING_NOT_FOUND);
            assertCode(() -> bookingService.cancelByCustomer(stranger.getId(), b.id()), ErrorCode.BOOKING_NOT_FOUND);
            assertCode(() -> bookingService.reschedule(stranger.getId(), b.id(), taipei(TUESDAY, 11)),
                    ErrorCode.BOOKING_NOT_FOUND);
        }

        @Test
        void reschedulingMovesTheSameBookingAndFreesTheOldSlot() {
            BookingResponse b = book(customer, taipeiOffset(TUESDAY, 10));

            BookingResponse moved = bookingService.reschedule(customer.getId(), b.id(), taipei(TUESDAY, 15));

            assertThat(moved.id()).isEqualTo(b.id());
            assertThat(moved.startAt().toInstant()).isEqualTo(taipei(TUESDAY, 15));
            assertThat(book(fixtures.customer(), taipeiOffset(TUESDAY, 10)).status())
                    .isEqualTo(BookingStatus.CONFIRMED);
        }

        @Test
        void reschedulingToTheSameSlotChangesNothing() {
            BookingResponse b = book(customer, taipeiOffset(TUESDAY, 10));

            BookingResponse same = bookingService.reschedule(customer.getId(), b.id(), taipei(TUESDAY, 10));

            assertThat(same.startAt()).isEqualTo(b.startAt());
        }

        @Test
        void reschedulingFollowsTheSameSlotRules() {
            BookingResponse b = book(customer, taipeiOffset(TUESDAY, 10));
            book(fixtures.customer(), taipeiOffset(TUESDAY, 11));

            assertCode(() -> bookingService.reschedule(customer.getId(), b.id(), taipei(TUESDAY, 11)),
                    ErrorCode.SLOT_ALREADY_BOOKED);
            assertCode(() -> bookingService.reschedule(customer.getId(), b.id(), taipei(TUESDAY, 21)),
                    ErrorCode.SLOT_NOT_AVAILABLE);
            // The failed attempts left the booking where it was.
            assertThat(bookingService.get(customer.getId(), b.id()).startAt().toInstant())
                    .isEqualTo(taipei(TUESDAY, 10));
        }

        @Test
        void ownerCanCancelBookingsOfTheirOwnShopOnly() {
            BookingResponse b = book(customer, taipeiOffset(TUESDAY, 10));
            User otherOwner = fixtures.owner();
            fixtures.openEveryDay(otherOwner);

            assertCode(() -> bookingService.cancelByOwner(otherOwner.getId(), b.id()), ErrorCode.BOOKING_NOT_FOUND);

            BookingResponse cancelled = bookingService.cancelByOwner(shop.getOwnerId(), b.id());
            assertThat(cancelled.cancelledBy()).isEqualTo(CancelledBy.OWNER);
        }
    }

    @Nested
    class OptimisticLocking {

        /**
         * A deterministic version of the race in the concurrency test. Transaction A reads the booking; while A
         * is still open, transaction B cancels it and commits. When A then tries to save its change, the version
         * no longer matches and the save is refused instead of overwriting B's cancellation.
         */
        @Test
        void aStaleCopyOfABookingCannotOverwriteANewerChange() {
            Long id = book(customer, taipeiOffset(TUESDAY, 10)).id();
            TransactionTemplate txA = new TransactionTemplate(txManager);
            TransactionTemplate txB = new TransactionTemplate(txManager);
            txB.setPropagationBehavior(TransactionDefinition.PROPAGATION_REQUIRES_NEW);

            assertThatThrownBy(() -> txA.executeWithoutResult(a -> {
                Booking staleCopy = bookingRepository.findById(id).orElseThrow();

                txB.executeWithoutResult(b ->
                        bookingRepository.findById(id).orElseThrow().cancel(CancelledBy.OWNER, clock.instant()));

                staleCopy.reschedule(taipei(TUESDAY, 15), taipei(TUESDAY, 16));
                bookingRepository.flush();
            })).isInstanceOf(ObjectOptimisticLockingFailureException.class);

            Booking saved = bookingRepository.findById(id).orElseThrow();
            assertThat(saved.getStatus()).isEqualTo(BookingStatus.CANCELLED);
            assertThat(saved.getStartAt()).isEqualTo(taipei(TUESDAY, 10));
        }
    }

    @Nested
    class Listing {

        @Test
        void upcomingAndPastAreSeparated() {
            BookingResponse tuesday = book(customer, taipeiOffset(TUESDAY, 10));
            BookingResponse wednesday = book(customer, taipeiOffset(TUESDAY.plusDays(1), 10));
            BookingResponse cancelled = book(customer, taipeiOffset(TUESDAY.plusDays(2), 10));
            bookingService.cancelByCustomer(customer.getId(), cancelled.id());

            // Move time to Tuesday 12:00: the Tuesday booking is now in the past.
            clock.advance(Duration.ofHours(28));

            assertThat(bookingService.myBookings(customer.getId(), Scope.UPCOMING))
                    .extracting(BookingResponse::id).containsExactly(wednesday.id());
            assertThat(bookingService.myBookings(customer.getId(), Scope.PAST))
                    .extracting(BookingResponse::id).containsExactly(cancelled.id(), tuesday.id());
        }

        @Test
        void ownerSeesAllBookingsOfOneLocalDayIncludingCancelled() {
            BookingResponse keep = book(customer, taipeiOffset(TUESDAY, 10));
            BookingResponse cancel = book(fixtures.customer(), taipeiOffset(TUESDAY, 9));
            bookingService.cancelByCustomer(cancel.customerId(), cancel.id());
            book(customer, taipeiOffset(TUESDAY.plusDays(1), 10)); // another day: not included

            assertThat(bookingService.shopBookingsOn(shop.getOwnerId(), TUESDAY))
                    .extracting(BookingResponse::id).containsExactly(cancel.id(), keep.id());
        }
    }

    private BookingResponse book(User who, OffsetDateTime startAt) {
        return bookingService.create(who.getId(), new CreateBookingRequest(shop.getId(), startAt, null));
    }

    private static void assertCode(ThrowingCallable call, ErrorCode expected) {
        assertThatThrownBy(call).isInstanceOfSatisfying(ApiException.class,
                e -> assertThat(e.code()).isEqualTo(expected));
    }
}
