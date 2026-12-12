package com.portfolio.booking.auth;

import static org.assertj.core.api.Assertions.assertThat;

import com.portfolio.booking.auth.AuthDtos.LoginRequest;
import com.portfolio.booking.auth.AuthDtos.TokenResponse;
import com.portfolio.booking.common.ApiException;
import com.portfolio.booking.common.ErrorCode;
import com.portfolio.booking.support.Concurrency;
import com.portfolio.booking.support.Concurrency.Outcome;
import com.portfolio.booking.support.IntegrationTest;
import com.portfolio.booking.support.TestFixtures;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.Callable;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.RepeatedTest;
import org.springframework.beans.factory.annotation.Autowired;

class RefreshTokenConcurrencyIntegrationTest extends IntegrationTest {

    @Autowired
    private AuthService authService;

    /**
     * The row lock (SELECT ... FOR UPDATE) makes the second request wait for the first one to finish, so it
     * then sees the token already used. Without the lock, both could read "not used yet" and both succeed.
     */
    @RepeatedTest(5)
    @DisplayName("The same refresh token sent 5 times at once is accepted only once")
    void sameRefreshTokenUsedAtOnceIsAcceptedOnlyOnce() throws Exception {
        User user = fixtures.customer();
        TokenResponse login = authService.login(new LoginRequest(user.getEmail(), TestFixtures.PASSWORD));

        List<Outcome<TokenResponse>> outcomes = Concurrency.runAtOnce(
                Collections.<Callable<TokenResponse>>nCopies(5, () -> authService.refresh(login.refreshToken())));

        assertThat(outcomes).filteredOn(Outcome::succeeded).hasSize(1);
        assertThat(outcomes).filteredOn(o -> !o.succeeded()).hasSize(4).allSatisfy(o ->
                assertThat(o.error()).isInstanceOfSatisfying(ApiException.class,
                        e -> assertThat(e.code()).isEqualTo(ErrorCode.INVALID_REFRESH_TOKEN)));
    }
}
