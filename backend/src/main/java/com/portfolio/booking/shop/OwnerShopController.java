package com.portfolio.booking.shop;

import com.portfolio.booking.auth.CurrentUser;
import com.portfolio.booking.shop.ShopDtos.BusinessHourDto;
import com.portfolio.booking.shop.ShopDtos.BusinessHoursRequest;
import com.portfolio.booking.shop.ShopDtos.ClosedDateRequest;
import com.portfolio.booking.shop.ShopDtos.ClosedDateResponse;
import com.portfolio.booking.shop.ShopDtos.ShopDetailResponse;
import com.portfolio.booking.shop.ShopDtos.ShopRequest;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.time.LocalDate;
import java.util.List;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "Owner: shop", description = "Manage the logged-in owner's shop")
@SecurityRequirement(name = "bearerAuth")
@RestController
@RequestMapping("/api/v1/owner/shop")
public class OwnerShopController {

    private final OwnerShopService service;

    public OwnerShopController(OwnerShopService service) {
        this.service = service;
    }

    @Operation(summary = "Create my shop")
    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    ShopDetailResponse create(@AuthenticationPrincipal Jwt jwt, @Valid @RequestBody ShopRequest req) {
        return service.create(CurrentUser.id(jwt), req);
    }

    @Operation(summary = "Get my shop")
    @GetMapping
    ShopDetailResponse get(@AuthenticationPrincipal Jwt jwt) {
        return service.myShop(CurrentUser.id(jwt));
    }

    @Operation(summary = "Update my shop")
    @PutMapping
    ShopDetailResponse update(@AuthenticationPrincipal Jwt jwt, @Valid @RequestBody ShopRequest req) {
        return service.update(CurrentUser.id(jwt), req);
    }

    @Operation(summary = "Weekly business hours")
    @GetMapping("/business-hours")
    List<BusinessHourDto> businessHours(@AuthenticationPrincipal Jwt jwt) {
        return service.businessHours(CurrentUser.id(jwt));
    }

    @Operation(summary = "Replace the whole week's business hours (a missing weekday = closed)")
    @PutMapping("/business-hours")
    List<BusinessHourDto> replaceBusinessHours(@AuthenticationPrincipal Jwt jwt,
            @Valid @RequestBody BusinessHoursRequest req) {
        return service.replaceBusinessHours(CurrentUser.id(jwt), req.hours());
    }

    @Operation(summary = "Upcoming closed dates")
    @GetMapping("/closed-dates")
    List<ClosedDateResponse> closedDates(@AuthenticationPrincipal Jwt jwt) {
        return service.upcomingClosedDates(CurrentUser.id(jwt));
    }

    @Operation(summary = "Mark a date as closed")
    @PostMapping("/closed-dates")
    @ResponseStatus(HttpStatus.CREATED)
    ClosedDateResponse addClosedDate(@AuthenticationPrincipal Jwt jwt, @Valid @RequestBody ClosedDateRequest req) {
        return service.addClosedDate(CurrentUser.id(jwt), req);
    }

    @Operation(summary = "Re-open a closed date")
    @DeleteMapping("/closed-dates/{date}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    void removeClosedDate(@AuthenticationPrincipal Jwt jwt,
            @PathVariable @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        service.removeClosedDate(CurrentUser.id(jwt), date);
    }
}
