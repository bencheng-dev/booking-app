package com.portfolio.booking.auth;

import org.springframework.security.oauth2.jwt.Jwt;

/** The JWT "sub" (subject) claim holds the user id. */
public final class CurrentUser {

    private CurrentUser() {
    }

    public static Long id(Jwt jwt) {
        return Long.valueOf(jwt.getSubject());
    }
}
