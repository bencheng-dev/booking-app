package com.portfolio.booking.booking;

import com.portfolio.booking.auth.CurrentUser;
import com.portfolio.booking.booking.BookingDtos.BookingResponse;
import com.portfolio.booking.booking.BookingDtos.CreateBookingRequest;
import com.portfolio.booking.booking.BookingDtos.RescheduleRequest;
import com.portfolio.booking.booking.BookingDtos.Scope;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "Bookings", description = "The logged-in customer's bookings")
@SecurityRequirement(name = "bearerAuth")
@RestController
@RequestMapping("/api/v1/bookings")
public class BookingController {

    private final BookingService service;

    public BookingController(BookingService service) {
        this.service = service;
    }

    @Operation(summary = "Book a slot")
    @ApiResponse(responseCode = "201", description = "Booked")
    @ApiResponse(responseCode = "409", description = "SLOT_ALREADY_BOOKED: someone else got the slot first")
    @ApiResponse(responseCode = "422", description = "SLOT_NOT_AVAILABLE: not a real, open, future slot")
    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    BookingResponse create(@AuthenticationPrincipal Jwt jwt, @Valid @RequestBody CreateBookingRequest req) {
        return service.create(CurrentUser.id(jwt), req);
    }

    @Operation(summary = "My bookings: UPCOMING (default) or PAST (finished or cancelled)")
    @GetMapping("/me")
    List<BookingResponse> mine(@AuthenticationPrincipal Jwt jwt,
            @RequestParam(defaultValue = "UPCOMING") Scope scope) {
        return service.myBookings(CurrentUser.id(jwt), scope);
    }

    @Operation(summary = "One of my bookings")
    @GetMapping("/{bookingId}")
    BookingResponse get(@AuthenticationPrincipal Jwt jwt, @PathVariable Long bookingId) {
        return service.get(CurrentUser.id(jwt), bookingId);
    }

    @Operation(summary = "Cancel my booking")
    @PostMapping("/{bookingId}/cancel")
    BookingResponse cancel(@AuthenticationPrincipal Jwt jwt, @PathVariable Long bookingId) {
        return service.cancelByCustomer(CurrentUser.id(jwt), bookingId);
    }

    @Operation(summary = "Move my booking to another slot of the same shop")
    @PostMapping("/{bookingId}/reschedule")
    BookingResponse reschedule(@AuthenticationPrincipal Jwt jwt, @PathVariable Long bookingId,
            @Valid @RequestBody RescheduleRequest req) {
        return service.reschedule(CurrentUser.id(jwt), bookingId, req.startAt().toInstant());
    }
}
