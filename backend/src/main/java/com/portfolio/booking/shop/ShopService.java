package com.portfolio.booking.shop;

import com.portfolio.booking.common.ApiException;
import com.portfolio.booking.common.ErrorCode;
import com.portfolio.booking.common.PageResponse;
import com.portfolio.booking.shop.ShopDtos.ShopDetailResponse;
import com.portfolio.booking.shop.ShopDtos.ShopSummaryResponse;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/** Read-only shop queries for customers (no login needed). */
@Service
public class ShopService {

    private final ShopRepository shops;
    private final BusinessHourRepository businessHours;

    public ShopService(ShopRepository shops, BusinessHourRepository businessHours) {
        this.shops = shops;
        this.businessHours = businessHours;
    }

    @Transactional(readOnly = true)
    public PageResponse<ShopSummaryResponse> search(String keyword, int page, int size) {
        PageRequest pageable = PageRequest.of(page, size, Sort.by("id"));
        Page<Shop> result = (keyword == null || keyword.isBlank())
                ? shops.findAll(pageable)
                : shops.findByNameContainingIgnoreCaseOrAddressContainingIgnoreCase(keyword.trim(), keyword.trim(),
                        pageable);
        return PageResponse.of(result, ShopSummaryResponse::from);
    }

    @Transactional(readOnly = true)
    public ShopDetailResponse detail(Long shopId) {
        Shop shop = shops.findById(shopId)
                .orElseThrow(() -> new ApiException(ErrorCode.SHOP_NOT_FOUND, "Shop not found."));
        return ShopDetailResponse.from(shop, businessHours.findByShopIdOrderByDayOfWeekAsc(shopId));
    }
}
