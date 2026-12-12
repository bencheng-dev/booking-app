package com.portfolio.booking.booking;

import com.portfolio.booking.auth.CurrentUser;
import com.portfolio.booking.booking.BookingDtos.BookingResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.time.LocalDate;
import java.util.List;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "Owner: bookings", description = "Bookings of the logged-in owner's shop")
@SecurityRequirement(name = "bearerAuth")
@RestController
public class OwnerBookingController {

    private final BookingService service;

    public OwnerBookingController(BookingService service) {
        this.service = service;
    }

    @Operation(summary = "All bookings on a local date (yyyy-MM-dd), including cancelled ones")
    @GetMapping("/api/v1/owner/shop/bookings")
    List<BookingResponse> onDate(@AuthenticationPrincipal Jwt jwt,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return service.shopBookingsOn(CurrentUser.id(jwt), date);
    }

    @Operation(summary = "Cancel a booking of my shop")
    @PostMapping("/api/v1/owner/bookings/{bookingId}/cancel")
    BookingResponse cancel(@AuthenticationPrincipal Jwt jwt, @PathVariable Long bookingId) {
        return service.cancelByOwner(CurrentUser.id(jwt), bookingId);
    }
}
