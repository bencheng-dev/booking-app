package com.portfolio.booking.booking;

import jakarta.validation.constraints.Min;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.validation.annotation.Validated;

/** Settings under {@code app.booking.*}. */
@Validated
@ConfigurationProperties("app.booking")
public record BookingProperties(@Min(1) int maxDaysAhead) {
}
