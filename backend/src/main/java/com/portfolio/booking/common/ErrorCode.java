package com.portfolio.booking.common;

import org.springframework.http.HttpStatus;

/**
 * Stable, machine-readable error codes. The app shows a translated message (zh-TW / ja)
 * for each code, so the backend never has to know the user's language.
 */
public enum ErrorCode {
    VALIDATION_FAILED(HttpStatus.BAD_REQUEST),
    UNAUTHORIZED(HttpStatus.UNAUTHORIZED),
    FORBIDDEN(HttpStatus.FORBIDDEN),

    EMAIL_ALREADY_REGISTERED(HttpStatus.CONFLICT),
    INVALID_CREDENTIALS(HttpStatus.UNAUTHORIZED),
    INVALID_REFRESH_TOKEN(HttpStatus.UNAUTHORIZED),

    SHOP_NOT_FOUND(HttpStatus.NOT_FOUND),
    SHOP_ALREADY_EXISTS(HttpStatus.CONFLICT),
    SCHEDULE_SETTINGS_LOCKED(HttpStatus.CONFLICT),
    CLOSED_DATE_ALREADY_EXISTS(HttpStatus.CONFLICT),
    CLOSED_DATE_NOT_FOUND(HttpStatus.NOT_FOUND),

    BOOKING_NOT_FOUND(HttpStatus.NOT_FOUND),
    SLOT_NOT_AVAILABLE(HttpStatus.UNPROCESSABLE_CONTENT),
    SLOT_ALREADY_BOOKED(HttpStatus.CONFLICT),
    BOOKING_NOT_MODIFIABLE(HttpStatus.CONFLICT),
    CONCURRENT_MODIFICATION(HttpStatus.CONFLICT);

    private final HttpStatus status;

    ErrorCode(HttpStatus status) {
        this.status = status;
    }

    public HttpStatus status() {
        return status;
    }
}
