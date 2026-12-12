package com.portfolio.booking.booking;

import java.time.Instant;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface BookingRepository extends JpaRepository<Booking, Long> {

    @EntityGraph(attributePaths = {"shop", "customer"})
    Optional<Booking> findWithDetailsById(Long id);

    /** Start times already taken on a shop's day; used to grey out slots. */
    @Query("""
            select b.startAt from Booking b
            where b.shop.id = :shopId and b.status = com.portfolio.booking.booking.BookingStatus.CONFIRMED
              and b.startAt >= :from and b.startAt < :to""")
    List<Instant> findTakenStartTimes(@Param("shopId") Long shopId, @Param("from") Instant from,
            @Param("to") Instant to);

    @EntityGraph(attributePaths = {"shop", "customer"})
    @Query("""
            select b from Booking b
            where b.customer.id = :customerId and b.status = com.portfolio.booking.booking.BookingStatus.CONFIRMED
              and b.startAt >= :now
            order by b.startAt asc""")
    List<Booking> findUpcomingForCustomer(@Param("customerId") Long customerId, @Param("now") Instant now);

    @EntityGraph(attributePaths = {"shop", "customer"})
    @Query("""
            select b from Booking b
            where b.customer.id = :customerId
              and (b.status = com.portfolio.booking.booking.BookingStatus.CANCELLED or b.startAt < :now)
            order by b.startAt desc""")
    List<Booking> findPastForCustomer(@Param("customerId") Long customerId, @Param("now") Instant now);

    @EntityGraph(attributePaths = {"shop", "customer"})
    @Query("""
            select b from Booking b
            where b.shop.id = :shopId and b.startAt >= :from and b.startAt < :to
            order by b.startAt asc, b.id asc""")
    List<Booking> findForShopBetween(@Param("shopId") Long shopId, @Param("from") Instant from,
            @Param("to") Instant to);

    boolean existsByShopIdAndStatusAndStartAtAfter(Long shopId, BookingStatus status, Instant after);
}
