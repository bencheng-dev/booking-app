package com.portfolio.booking.shop;

import static com.portfolio.booking.support.TestFixtures.TUESDAY;
import static com.portfolio.booking.support.TestFixtures.taipei;
import static com.portfolio.booking.support.TestFixtures.taipeiOffset;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import com.portfolio.booking.auth.User;
import com.portfolio.booking.booking.BookingDtos.BookingResponse;
import com.portfolio.booking.booking.BookingDtos.CreateBookingRequest;
import com.portfolio.booking.booking.BookingService;
import com.portfolio.booking.common.ApiException;
import com.portfolio.booking.common.ErrorCode;
import com.portfolio.booking.shop.ShopDtos.AvailabilityResponse;
import com.portfolio.booking.shop.ShopDtos.BusinessHourDto;
import com.portfolio.booking.shop.ShopDtos.ShopRequest;
import com.portfolio.booking.shop.ShopDtos.SlotResponse;
import com.portfolio.booking.support.IntegrationTest;
import java.time.LocalTime;
import java.util.List;
import org.assertj.core.api.ThrowableAssert.ThrowingCallable;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;

/** Availability and the owner's schedule settings. */
class ShopScheduleIntegrationTest extends IntegrationTest {

    @Autowired
    private AvailabilityService availabilityService;

    @Autowired
    private OwnerShopService ownerShopService;

    @Autowired
    private BookingService bookingService;

    private User owner;
    private Shop shop;

    @BeforeEach
    void setUp() {
        owner = fixtures.owner();
        shop = fixtures.openEveryDay(owner);
    }

    @Test
    void availabilityGreysOutTakenAndPastSlots() {
        User customer = fixtures.customer();
        bookingService.create(customer.getId(), new CreateBookingRequest(shop.getId(), taipeiOffset(TUESDAY, 15), null));
        clock.setInstant(taipei(TUESDAY, 12).plusSeconds(30 * 60)); // Tuesday 12:30

        AvailabilityResponse day = availabilityService.availability(shop.getId(), TUESDAY);

        assertThat(day.closed()).isFalse();
        assertThat(day.slots()).hasSize(12);
        assertThat(day.slots()).filteredOn(SlotResponse::available)
                .extracting(s -> s.startAt().getHour())
                // 09-12 are past, 15 is taken.
                .containsExactly(13, 14, 16, 17, 18, 19, 20);
    }

    @Test
    void aCancelledBookingFreesTheSlotInAvailability() {
        User customer = fixtures.customer();
        BookingResponse b = bookingService.create(customer.getId(),
                new CreateBookingRequest(shop.getId(), taipeiOffset(TUESDAY, 15), null));
        bookingService.cancelByCustomer(customer.getId(), b.id());

        assertThat(availabilityService.availability(shop.getId(), TUESDAY).slots())
                .allMatch(SlotResponse::available);
    }

    @Test
    void aClosedDateShowsAsClosedWithNoSlots() {
        fixtures.closeOn(shop, TUESDAY);

        AvailabilityResponse day = availabilityService.availability(shop.getId(), TUESDAY);

        assertThat(day.closed()).isTrue();
        assertThat(day.slots()).isEmpty();
    }

    @Test
    void ownerCannotChangeSlotLengthOrTimeZoneWhileFutureBookingsExist() {
        User customer = fixtures.customer();
        BookingResponse b = bookingService.create(customer.getId(),
                new CreateBookingRequest(shop.getId(), taipeiOffset(TUESDAY, 10), null));

        assertCode(() -> ownerShopService.update(owner.getId(), request("Asia/Taipei", 30)),
                ErrorCode.SCHEDULE_SETTINGS_LOCKED);
        assertCode(() -> ownerShopService.update(owner.getId(), request("Asia/Tokyo", 60)),
                ErrorCode.SCHEDULE_SETTINGS_LOCKED);

        // Other fields can still change.
        assertThat(ownerShopService.update(owner.getId(), request("Asia/Taipei", 60)).name()).isEqualTo("Renamed");

        // Once no future booking is left, the slot length can change.
        bookingService.cancelByCustomer(customer.getId(), b.id());
        assertThat(ownerShopService.update(owner.getId(), request("Asia/Taipei", 30)).slotMinutes()).isEqualTo(30);
    }

    @Test
    void replacingBusinessHoursSwapsTheWholeWeek() {
        List<BusinessHourDto> week = List.of(
                new BusinessHourDto(1, LocalTime.of(10, 0), LocalTime.of(14, 0)),
                new BusinessHourDto(2, LocalTime.of(12, 0), LocalTime.of(20, 0)));

        List<BusinessHourDto> saved = ownerShopService.replaceBusinessHours(owner.getId(), week);

        assertThat(saved).containsExactlyElementsOf(week);
        // Wednesday had hours before; it is now closed.
        assertThat(availabilityService.availability(shop.getId(), TUESDAY.plusDays(1)).closed()).isTrue();
        assertThat(availabilityService.availability(shop.getId(), TUESDAY).slots()).hasSize(8);
    }

    @Test
    void businessHoursMustBeValid() {
        assertCode(() -> ownerShopService.replaceBusinessHours(owner.getId(), List.of(
                        new BusinessHourDto(1, LocalTime.of(10, 0), LocalTime.of(14, 0)),
                        new BusinessHourDto(1, LocalTime.of(15, 0), LocalTime.of(18, 0)))),
                ErrorCode.VALIDATION_FAILED);
        assertCode(() -> ownerShopService.replaceBusinessHours(owner.getId(), List.of(
                        new BusinessHourDto(1, LocalTime.of(18, 0), LocalTime.of(10, 0)))),
                ErrorCode.VALIDATION_FAILED);
    }

    @Test
    void anOwnerCanHaveOnlyOneShop() {
        assertCode(() -> ownerShopService.create(owner.getId(), request("Asia/Taipei", 60)),
                ErrorCode.SHOP_ALREADY_EXISTS);
    }

    @Test
    void shopSettingsAreValidated() {
        User newOwner = fixtures.owner();

        assertCode(() -> ownerShopService.create(newOwner.getId(), request("Mars/Olympus", 60)),
                ErrorCode.VALIDATION_FAILED);
        assertCode(() -> ownerShopService.create(newOwner.getId(), request("Asia/Taipei", 25)),
                ErrorCode.VALIDATION_FAILED);
    }

    private static ShopRequest request(String timezone, int slotMinutes) {
        return new ShopRequest("Renamed", "", "Test address", "02-0000-0000", timezone, slotMinutes);
    }

    private static void assertCode(ThrowingCallable call, ErrorCode expected) {
        assertThatThrownBy(call).isInstanceOfSatisfying(ApiException.class,
                e -> assertThat(e.code()).isEqualTo(expected));
    }
}
