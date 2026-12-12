package com.portfolio.booking.shop;

import java.time.DayOfWeek;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface BusinessHourRepository extends JpaRepository<BusinessHour, Long> {

    List<BusinessHour> findByShopIdOrderByDayOfWeekAsc(Long shopId);

    Optional<BusinessHour> findByShopIdAndDayOfWeek(Long shopId, DayOfWeek dayOfWeek);

    /**
     * A bulk delete runs immediately. A normal deleteAll() would be queued, and Hibernate runs queued INSERTs
     * before DELETEs, so re-adding the same weekday would hit the (shop_id, day_of_week) unique constraint.
     */
    @Modifying
    @Query("delete from BusinessHour b where b.shopId = :shopId")
    void deleteAllByShopId(@Param("shopId") Long shopId);
}
