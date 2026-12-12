package com.portfolio.booking.api;

import static org.hamcrest.Matchers.contains;
import static org.hamcrest.Matchers.hasItem;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.jayway.jsonpath.JsonPath;
import com.portfolio.booking.support.ApiTest;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * The whole story over HTTP, as the app will use it: an owner opens a shop, customers book, reschedule and
 * cancel. The test clock is Monday 2026-12-14 08:00 Taipei; bookings are made for Tuesday 2026-12-15.
 */
class BookingApiFlowIntegrationTest extends ApiTest {

    private static final String TEN_AM = "2026-12-15T10:00:00+08:00";
    private static final String ELEVEN_AM = "2026-12-15T11:00:00+08:00";

    private String ownerToken;
    private String aliceToken;
    private String bobToken;
    private long shopId;

    @BeforeEach
    void ownerOpensAShop() throws Exception {
        ownerToken = accessTokenOf(register("owner@example.com", "OWNER"));
        aliceToken = accessTokenOf(register("alice@example.com", "CUSTOMER"));
        bobToken = accessTokenOf(register("bob@example.com", "CUSTOMER"));

        String shop = body(mvc.perform(bearer(json(post("/api/v1/owner/shop"), """
                        {"name":"測試咖啡","description":"安靜的店","address":"台北市示範路 1 號",
                         "phone":"02-0000-0000","timezone":"Asia/Taipei","slotMinutes":60}"""), ownerToken))
                .andExpect(status().isCreated())
                .andReturn());
        shopId = ((Number) JsonPath.read(shop, "$.id")).longValue();

        mvc.perform(bearer(json(put("/api/v1/owner/shop/business-hours"), """
                        {"hours":[{"dayOfWeek":2,"openTime":"09:00","closeTime":"18:00"},
                                  {"dayOfWeek":3,"openTime":"09:00","closeTime":"18:00"}]}"""), ownerToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(2));
    }

    @Test
    void customerFindsTheShopAndSeesTodaysSlots() throws Exception {
        mvc.perform(get("/api/v1/shops").param("keyword", "咖啡"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.totalElements").value(1))
                .andExpect(jsonPath("$.items[0].name").value("測試咖啡"));

        mvc.perform(get("/api/v1/shops/{id}", shopId))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.businessHours[0].dayOfWeek").value(2));

        mvc.perform(get("/api/v1/shops/{id}/availability", shopId).param("date", "2026-12-15"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.closed").value(false))
                .andExpect(jsonPath("$.timezone").value("Asia/Taipei"))
                .andExpect(jsonPath("$.slots.length()").value(9))
                .andExpect(jsonPath("$.slots[0].startAt").value("2026-12-15T09:00:00+08:00"))
                .andExpect(jsonPath("$.slots[0].available").value(true));

        // Monday has no business hours.
        mvc.perform(get("/api/v1/shops/{id}/availability", shopId).param("date", "2026-12-14"))
                .andExpect(jsonPath("$.closed").value(true));
    }

    @Test
    void secondCustomerGets409AndTheSlotShowsAsTaken() throws Exception {
        mvc.perform(bearer(json(post("/api/v1/bookings"), bookingBody(TEN_AM)), aliceToken))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.status").value("CONFIRMED"))
                .andExpect(jsonPath("$.startAt").value(TEN_AM))
                .andExpect(jsonPath("$.shopName").value("測試咖啡"));

        mvc.perform(bearer(json(post("/api/v1/bookings"), bookingBody(TEN_AM)), bobToken))
                .andExpect(status().isConflict())
                .andExpect(jsonPath("$.code").value("SLOT_ALREADY_BOOKED"));

        mvc.perform(get("/api/v1/shops/{id}/availability", shopId).param("date", "2026-12-15"))
                .andExpect(jsonPath("$.slots[?(@.startAt == '%s')].available".formatted(TEN_AM)).value(contains(false)));
    }

    @Test
    void customerReschedulesThenCancelsAndTheOwnerSeesIt() throws Exception {
        long bookingId = createBooking(aliceToken, TEN_AM);

        mvc.perform(bearer(json(post("/api/v1/bookings/{id}/reschedule", bookingId),
                        "{\"startAt\":\"%s\"}".formatted(ELEVEN_AM)), aliceToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.startAt").value(ELEVEN_AM));

        mvc.perform(bearer(get("/api/v1/bookings/me"), aliceToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(1))
                .andExpect(jsonPath("$[0].startAt").value(ELEVEN_AM));

        mvc.perform(bearer(get("/api/v1/owner/shop/bookings").param("date", "2026-12-15"), ownerToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].customerName").value("Test User"))
                .andExpect(jsonPath("$[0].status").value("CONFIRMED"));

        mvc.perform(bearer(post("/api/v1/bookings/{id}/cancel", bookingId), aliceToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("CANCELLED"))
                .andExpect(jsonPath("$.cancelledBy").value("CUSTOMER"));

        mvc.perform(bearer(get("/api/v1/bookings/me").param("scope", "PAST"), aliceToken))
                .andExpect(jsonPath("$[0].status").value("CANCELLED"));

        // Already cancelled, so the owner can't cancel it again.
        mvc.perform(bearer(post("/api/v1/owner/bookings/{id}/cancel", bookingId), ownerToken))
                .andExpect(status().isConflict())
                .andExpect(jsonPath("$.code").value("BOOKING_NOT_MODIFIABLE"));
    }

    @Test
    void ownerCancelsACustomersBooking() throws Exception {
        long bookingId = createBooking(aliceToken, TEN_AM);

        mvc.perform(bearer(post("/api/v1/owner/bookings/{id}/cancel", bookingId), ownerToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.cancelledBy").value("OWNER"));
    }

    @Test
    void customersCannotSeeEachOthersBookings() throws Exception {
        long bookingId = createBooking(aliceToken, TEN_AM);

        mvc.perform(bearer(get("/api/v1/bookings/{id}", bookingId), bobToken))
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.code").value("BOOKING_NOT_FOUND"));
    }

    @Test
    void ownerManagesClosedDates() throws Exception {
        mvc.perform(bearer(json(post("/api/v1/owner/shop/closed-dates"),
                        "{\"date\":\"2026-12-15\",\"reason\":\"店休\"}"), ownerToken))
                .andExpect(status().isCreated());
        mvc.perform(bearer(json(post("/api/v1/owner/shop/closed-dates"), "{\"date\":\"2026-12-15\"}"), ownerToken))
                .andExpect(status().isConflict())
                .andExpect(jsonPath("$.code").value("CLOSED_DATE_ALREADY_EXISTS"));
        mvc.perform(bearer(get("/api/v1/owner/shop/closed-dates"), ownerToken))
                .andExpect(jsonPath("$[*].date").value(hasItem("2026-12-15")));
        mvc.perform(get("/api/v1/shops/{id}/availability", shopId).param("date", "2026-12-15"))
                .andExpect(jsonPath("$.closed").value(true));

        mvc.perform(bearer(delete("/api/v1/owner/shop/closed-dates/2026-12-15"), ownerToken))
                .andExpect(status().isNoContent());
        mvc.perform(get("/api/v1/shops/{id}/availability", shopId).param("date", "2026-12-15"))
                .andExpect(jsonPath("$.closed").value(false));
    }

    @Test
    void anOwnerWithoutAShopIsToldToCreateOne() throws Exception {
        String newOwner = accessTokenOf(register("new-owner@example.com", "OWNER"));

        mvc.perform(bearer(get("/api/v1/owner/shop"), newOwner))
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.code").value("SHOP_NOT_FOUND"));
    }

    @Test
    void badInputGetsClearErrorCodes() throws Exception {
        // No time-zone offset: refused rather than guessed.
        mvc.perform(bearer(json(post("/api/v1/bookings"), bookingBody("2026-12-15T10:00:00")), aliceToken))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.code").value("VALIDATION_FAILED"));

        // A real time, but not one of the shop's slots.
        mvc.perform(bearer(json(post("/api/v1/bookings"), bookingBody("2026-12-15T10:30:00+08:00")), aliceToken))
                .andExpect(status().isUnprocessableContent())
                .andExpect(jsonPath("$.code").value("SLOT_NOT_AVAILABLE"));

        mvc.perform(get("/api/v1/shops/{id}/availability", shopId).param("date", "15/12/2026"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.code").value("VALIDATION_FAILED"));

        mvc.perform(get("/api/v1/shops/{id}", 999_999))
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.code").value("SHOP_NOT_FOUND"));
    }

    private long createBooking(String token, String startAt) throws Exception {
        String created = body(mvc.perform(bearer(json(post("/api/v1/bookings"), bookingBody(startAt)), token))
                .andExpect(status().isCreated())
                .andReturn());
        return ((Number) JsonPath.read(created, "$.id")).longValue();
    }

    private String bookingBody(String startAt) {
        return "{\"shopId\":%d,\"startAt\":\"%s\",\"note\":\"靠窗\"}".formatted(shopId, startAt);
    }
}
