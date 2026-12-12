package com.portfolio.booking.shop;

import java.time.LocalDate;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ClosedDateRepository extends JpaRepository<ClosedDate, Long> {

    boolean existsByShopIdAndClosedOn(Long shopId, LocalDate closedOn);

    List<ClosedDate> findByShopIdAndClosedOnGreaterThanEqualOrderByClosedOnAsc(Long shopId, LocalDate from);

    long deleteByShopIdAndClosedOn(Long shopId, LocalDate closedOn);
}
