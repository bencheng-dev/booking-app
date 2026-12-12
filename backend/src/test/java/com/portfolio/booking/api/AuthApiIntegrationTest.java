package com.portfolio.booking.api;

import static org.hamcrest.Matchers.containsInAnyOrder;
import static org.hamcrest.Matchers.not;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.portfolio.booking.support.ApiTest;
import com.portfolio.booking.support.TestFixtures;
import java.time.Duration;
import org.junit.jupiter.api.Test;

class AuthApiIntegrationTest extends ApiTest {

    @Test
    void registerReturnsTokensAndTheAccessTokenWorks() throws Exception {
        String tokens = register("New.User@Example.com", "CUSTOMER");

        mvc.perform(bearer(get("/api/v1/me"), accessTokenOf(tokens)))
                .andExpect(status().isOk())
                // Emails are stored in lower case, so "New.User@..." and "new.user@..." are one account.
                .andExpect(jsonPath("$.email").value("new.user@example.com"))
                .andExpect(jsonPath("$.role").value("CUSTOMER"))
                .andExpect(jsonPath("$.locale").value("zh-TW"))
                .andExpect(jsonPath("$.passwordHash").doesNotExist());
    }

    @Test
    void anEmailCanOnlyBeRegisteredOnceIgnoringCase() throws Exception {
        register("taken@example.com", "CUSTOMER");

        mvc.perform(json(post("/api/v1/auth/register"), """
                        {"email":"TAKEN@example.com","password":"password123","displayName":"X","role":"OWNER"}"""))
                .andExpect(status().isConflict())
                .andExpect(jsonPath("$.code").value("EMAIL_ALREADY_REGISTERED"));
    }

    @Test
    void invalidFieldsAreListedOneByOne() throws Exception {
        mvc.perform(json(post("/api/v1/auth/register"), """
                        {"email":"not-an-email","password":"short","displayName":"","role":"CUSTOMER","locale":"fr"}"""))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.code").value("VALIDATION_FAILED"))
                .andExpect(jsonPath("$.errors[*].field")
                        .value(containsInAnyOrder("email", "password", "displayName", "locale")));
    }

    @Test
    void wrongPasswordAndUnknownEmailGiveTheSameAnswer() throws Exception {
        register("someone@example.com", "CUSTOMER");

        for (String email : new String[] {"someone@example.com", "nobody@example.com"}) {
            mvc.perform(json(post("/api/v1/auth/login"), """
                            {"email":"%s","password":"wrong-password"}""".formatted(email)))
                    .andExpect(status().isUnauthorized())
                    .andExpect(jsonPath("$.code").value("INVALID_CREDENTIALS"))
                    .andExpect(jsonPath("$.detail").value("Email or password is incorrect."));
        }
    }

    @Test
    void loginWorksWithTheRightPassword() throws Exception {
        register("someone@example.com", "OWNER");

        mvc.perform(json(post("/api/v1/auth/login"), """
                        {"email":"someone@example.com","password":"%s"}""".formatted(TestFixtures.PASSWORD)))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.tokenType").value("Bearer"))
                .andExpect(jsonPath("$.expiresIn").value(900))
                .andExpect(jsonPath("$.user.role").value("OWNER"));
    }

    @Test
    void accessTokenStopsWorkingAfter15Minutes() throws Exception {
        String token = accessTokenOf(register("someone@example.com", "CUSTOMER"));

        clock.advance(Duration.ofMinutes(14));
        mvc.perform(bearer(get("/api/v1/me"), token)).andExpect(status().isOk());

        // Past 15 minutes + the validator's 60-second allowance for clock differences between machines.
        // (At exactly 16:00 the token is still on the boundary of valid, so check at 17:00.)
        clock.advance(Duration.ofMinutes(3));
        mvc.perform(bearer(get("/api/v1/me"), token))
                .andExpect(status().isUnauthorized())
                .andExpect(jsonPath("$.code").value("UNAUTHORIZED"));
    }

    @Test
    void refreshGivesANewPairAndTheOldRefreshTokenStopsWorking() throws Exception {
        String first = register("someone@example.com", "CUSTOMER");

        String second = body(mvc.perform(json(post("/api/v1/auth/refresh"), refreshBody(first)))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.refreshToken").value(not(refreshTokenOf(first))))
                .andReturn());

        mvc.perform(bearer(get("/api/v1/me"), accessTokenOf(second))).andExpect(status().isOk());
        mvc.perform(json(post("/api/v1/auth/refresh"), refreshBody(first)))
                .andExpect(status().isUnauthorized())
                .andExpect(jsonPath("$.code").value("INVALID_REFRESH_TOKEN"));
    }

    @Test
    void reusingAnOldRefreshTokenRevokesEverySessionOfThatUser() throws Exception {
        String first = register("someone@example.com", "CUSTOMER");
        String second = body(mvc.perform(json(post("/api/v1/auth/refresh"), refreshBody(first))).andReturn());

        // Someone replays the old token (maybe it was stolen) ...
        mvc.perform(json(post("/api/v1/auth/refresh"), refreshBody(first))).andExpect(status().isUnauthorized());

        // ... so the newer token is revoked as well, and the real user must log in again.
        mvc.perform(json(post("/api/v1/auth/refresh"), refreshBody(second)))
                .andExpect(status().isUnauthorized())
                .andExpect(jsonPath("$.code").value("INVALID_REFRESH_TOKEN"));
    }

    @Test
    void refreshTokenExpiresAfter14Days() throws Exception {
        String tokens = register("someone@example.com", "CUSTOMER");

        clock.advance(Duration.ofDays(14));

        mvc.perform(json(post("/api/v1/auth/refresh"), refreshBody(tokens))).andExpect(status().isUnauthorized());
    }

    @Test
    void logoutRevokesTheRefreshToken() throws Exception {
        String tokens = register("someone@example.com", "CUSTOMER");

        mvc.perform(json(post("/api/v1/auth/logout"), refreshBody(tokens))).andExpect(status().isNoContent());

        mvc.perform(json(post("/api/v1/auth/refresh"), refreshBody(tokens))).andExpect(status().isUnauthorized());
    }

    private String refreshBody(String tokenResponse) {
        return "{\"refreshToken\":\"%s\"}".formatted(refreshTokenOf(tokenResponse));
    }
}
