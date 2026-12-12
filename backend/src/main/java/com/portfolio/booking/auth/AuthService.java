package com.portfolio.booking.auth;

import com.portfolio.booking.auth.AuthDtos.LoginRequest;
import com.portfolio.booking.auth.AuthDtos.RegisterRequest;
import com.portfolio.booking.auth.AuthDtos.TokenResponse;
import com.portfolio.booking.auth.AuthDtos.UserResponse;
import com.portfolio.booking.common.ApiException;
import com.portfolio.booking.common.DbConstraints;
import com.portfolio.booking.common.ErrorCode;
import java.time.Clock;
import java.time.Instant;
import java.util.Locale;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AuthService {

    private final UserRepository users;
    private final RefreshTokenRepository refreshTokens;
    private final PasswordEncoder passwordEncoder;
    private final TokenService tokenService;
    private final Clock clock;

    public AuthService(UserRepository users, RefreshTokenRepository refreshTokens, PasswordEncoder passwordEncoder,
            TokenService tokenService, Clock clock) {
        this.users = users;
        this.refreshTokens = refreshTokens;
        this.passwordEncoder = passwordEncoder;
        this.tokenService = tokenService;
        this.clock = clock;
    }

    @Transactional
    public TokenResponse register(RegisterRequest req) {
        String email = normalize(req.email());
        // Friendly early check. The UNIQUE constraint below still catches two sign-ups racing each other.
        if (users.existsByEmail(email)) {
            throw new ApiException(ErrorCode.EMAIL_ALREADY_REGISTERED, "This email is already registered.");
        }
        String locale = req.locale() == null ? "zh-TW" : req.locale();
        User user = new User(email, passwordEncoder.encode(req.password()), req.displayName().trim(), req.role(),
                locale);
        try {
            users.saveAndFlush(user);
        } catch (DataIntegrityViolationException ex) {
            if (DbConstraints.isViolation(ex, "uq_users_email")) {
                throw new ApiException(ErrorCode.EMAIL_ALREADY_REGISTERED, "This email is already registered.");
            }
            throw ex;
        }
        return issueTokens(user);
    }

    @Transactional
    public TokenResponse login(LoginRequest req) {
        User user = users.findByEmail(normalize(req.email()))
                .filter(u -> passwordEncoder.matches(req.password(), u.getPasswordHash()))
                // Same error whether the email or the password is wrong, so attackers can't probe which emails exist.
                .orElseThrow(() -> new ApiException(ErrorCode.INVALID_CREDENTIALS, "Email or password is incorrect."));
        return issueTokens(user);
    }

    /**
     * Refresh-token rotation: each refresh token works once. Using it returns a new pair and revokes the old one.
     * If an already-revoked token shows up again, someone may have stolen it, so every session of that user is
     * revoked. {@code noRollbackFor} keeps that revocation saved even though we then return an error.
     */
    @Transactional(noRollbackFor = ApiException.class)
    public TokenResponse refresh(String refreshTokenValue) {
        Instant now = clock.instant();
        // Row lock: if the same token is sent twice at the same moment, the second request waits,
        // then sees it already revoked. Without the lock both could succeed.
        RefreshToken token = refreshTokens.findForUpdateByTokenHash(TokenService.sha256(refreshTokenValue))
                .orElseThrow(AuthService::invalidRefreshToken);
        if (token.isRevoked()) {
            refreshTokens.revokeAllForUser(token.getUser().getId(), now);
            throw invalidRefreshToken();
        }
        if (token.isExpired(now)) {
            throw invalidRefreshToken();
        }
        token.revoke(now);
        return issueTokens(token.getUser());
    }

    @Transactional
    public void logout(String refreshTokenValue) {
        refreshTokens.findByTokenHash(TokenService.sha256(refreshTokenValue))
                .ifPresent(t -> t.revoke(clock.instant()));
    }

    @Transactional(readOnly = true)
    public UserResponse me(Long userId) {
        return users.findById(userId).map(UserResponse::from)
                .orElseThrow(() -> new ApiException(ErrorCode.UNAUTHORIZED, "User no longer exists."));
    }

    private TokenResponse issueTokens(User user) {
        String refreshValue = tokenService.newRefreshTokenValue();
        refreshTokens.save(new RefreshToken(user, TokenService.sha256(refreshValue), tokenService.refreshTokenExpiry()));
        return new TokenResponse(tokenService.createAccessToken(user), refreshValue, "Bearer",
                tokenService.accessTokenTtlSeconds(), UserResponse.from(user));
    }

    private static String normalize(String email) {
        return email.trim().toLowerCase(Locale.ROOT);
    }

    private static ApiException invalidRefreshToken() {
        return new ApiException(ErrorCode.INVALID_REFRESH_TOKEN, "Refresh token is invalid or expired.");
    }
}
