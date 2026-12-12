package com.portfolio.booking.booking;

import com.portfolio.booking.auth.User;
import com.portfolio.booking.shop.Shop;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import jakarta.persistence.Version;
import java.time.Instant;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

@Entity
@Table(name = "bookings")
public class Booking {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // LAZY: load the shop/customer only when needed. Queries that need them use an @EntityGraph to fetch
    // them in the same SQL query, avoiding the "N+1 queries" problem.
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "shop_id")
    private Shop shop;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "customer_id")
    private User customer;

    @Column(nullable = false)
    private Instant startAt;

    @Column(nullable = false)
    private Instant endAt;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private BookingStatus status;

    @Column(nullable = false)
    private String note;

    @Enumerated(EnumType.STRING)
    private CancelledBy cancelledBy;

    private Instant cancelledAt;

    @CreationTimestamp
    @Column(nullable = false, updatable = false)
    private Instant createdAt;

    @UpdateTimestamp
    @Column(nullable = false)
    private Instant updatedAt;

    /**
     * Optimistic lock. Every UPDATE runs "... WHERE id = ? AND version = ?" and bumps the version.
     * If someone else changed the row first, no row matches and Hibernate throws, instead of silently
     * overwriting their change.
     */
    @Version
    private long version;

    protected Booking() {
        // for JPA
    }

    public static Booking confirmed(Shop shop, User customer, Instant startAt, Instant endAt, String note) {
        Booking b = new Booking();
        b.shop = shop;
        b.customer = customer;
        b.startAt = startAt;
        b.endAt = endAt;
        b.status = BookingStatus.CONFIRMED;
        b.note = note == null ? "" : note.trim();
        return b;
    }

    /** Only a confirmed booking that hasn't started yet can be cancelled or moved. */
    public boolean isModifiable(Instant now) {
        return status == BookingStatus.CONFIRMED && startAt.isAfter(now);
    }

    public void reschedule(Instant newStartAt, Instant newEndAt) {
        this.startAt = newStartAt;
        this.endAt = newEndAt;
    }

    public void cancel(CancelledBy by, Instant now) {
        this.status = BookingStatus.CANCELLED;
        this.cancelledBy = by;
        this.cancelledAt = now;
    }

    public Long getId() { return id; }
    public Shop getShop() { return shop; }
    public User getCustomer() { return customer; }
    public Instant getStartAt() { return startAt; }
    public Instant getEndAt() { return endAt; }
    public BookingStatus getStatus() { return status; }
    public String getNote() { return note; }
    public CancelledBy getCancelledBy() { return cancelledBy; }
    public Instant getCreatedAt() { return createdAt; }
}
