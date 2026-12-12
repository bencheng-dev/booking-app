package com.portfolio.booking.api;

import static org.hamcrest.Matchers.startsWith;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.portfolio.booking.support.ApiTest;
import org.junit.jupiter.api.Test;

class SecurityApiIntegrationTest extends ApiTest {

    @Test
    void protectedEndpointWithoutTokenGives401InProblemDetailsFormat() throws Exception {
        mvc.perform(get("/api/v1/bookings/me"))
                .andExpect(status().isUnauthorized())
                .andExpect(header().string("WWW-Authenticate", startsWith("Bearer")))
                .andExpect(content().contentTypeCompatibleWith("application/problem+json"))
                .andExpect(jsonPath("$.status").value(401))
                .andExpect(jsonPath("$.code").value("UNAUTHORIZED"));
    }

    @Test
    void malformedTokenIsRejected() throws Exception {
        mvc.perform(bearer(get("/api/v1/me"), "not-a-jwt")).andExpect(status().isUnauthorized());
    }

    @Test
    void tokenWithAChangedSignatureIsRejected() throws Exception {
        String token = accessTokenOf(register("someone@example.com", "CUSTOMER"));
        String tampered = token.substring(0, token.length() - 4) + (token.endsWith("AAAA") ? "BBBB" : "AAAA");

        mvc.perform(bearer(get("/api/v1/me"), tampered)).andExpect(status().isUnauthorized());
    }

    @Test
    void customerCannotUseOwnerEndpoints() throws Exception {
        String token = accessTokenOf(register("customer@example.com", "CUSTOMER"));

        mvc.perform(bearer(get("/api/v1/owner/shop"), token))
                .andExpect(status().isForbidden())
                .andExpect(jsonPath("$.code").value("FORBIDDEN"));
    }

    @Test
    void ownerCannotUseCustomerBookingEndpoints() throws Exception {
        String token = accessTokenOf(register("owner@example.com", "OWNER"));

        mvc.perform(bearer(get("/api/v1/bookings/me"), token))
                .andExpect(status().isForbidden())
                .andExpect(jsonPath("$.code").value("FORBIDDEN"));
    }

    @Test
    void shopBrowsingAndApiDocsArePublic() throws Exception {
        mvc.perform(get("/api/v1/shops")).andExpect(status().isOk());
        mvc.perform(get("/v3/api-docs")).andExpect(status().isOk())
                .andExpect(jsonPath("$.info.title").value("Booking API"));
        mvc.perform(get("/actuator/health")).andExpect(status().isOk());
    }
}
