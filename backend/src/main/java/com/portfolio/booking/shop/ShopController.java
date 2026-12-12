package com.portfolio.booking.shop;

import com.portfolio.booking.common.PageResponse;
import com.portfolio.booking.shop.ShopDtos.AvailabilityResponse;
import com.portfolio.booking.shop.ShopDtos.ShopDetailResponse;
import com.portfolio.booking.shop.ShopDtos.ShopSummaryResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import java.time.LocalDate;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "Shops", description = "Public shop browsing (no login needed)")
@RestController
@RequestMapping("/api/v1/shops")
public class ShopController {

    private final ShopService shopService;
    private final AvailabilityService availabilityService;

    public ShopController(ShopService shopService, AvailabilityService availabilityService) {
        this.shopService = shopService;
        this.availabilityService = availabilityService;
    }

    @Operation(summary = "List shops, optionally filtered by name or address")
    @GetMapping
    PageResponse<ShopSummaryResponse> list(
            @RequestParam(required = false) String keyword,
            @RequestParam(defaultValue = "0") @Min(0) int page,
            @RequestParam(defaultValue = "20") @Min(1) @Max(50) int size) {
        return shopService.search(keyword, page, size);
    }

    @Operation(summary = "Shop details with weekly business hours")
    @GetMapping("/{shopId}")
    ShopDetailResponse detail(@PathVariable Long shopId) {
        return shopService.detail(shopId);
    }

    @Operation(summary = "All slots of a date (shop's local date, yyyy-MM-dd) and whether each can be booked")
    @GetMapping("/{shopId}/availability")
    AvailabilityResponse availability(@PathVariable Long shopId,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return availabilityService.availability(shopId, date);
    }
}
