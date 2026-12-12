package com.portfolio.booking.common;

import java.util.List;
import java.util.function.Function;
import org.springframework.data.domain.Page;

/** A small, stable JSON shape for paged lists (instead of serializing Spring's Page directly). */
public record PageResponse<T>(List<T> items, int page, int size, long totalElements, int totalPages) {

    public static <E, T> PageResponse<T> of(Page<E> page, Function<E, T> mapper) {
        return new PageResponse<>(page.map(mapper).getContent(), page.getNumber(), page.getSize(),
                page.getTotalElements(), page.getTotalPages());
    }
}
