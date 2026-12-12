package com.portfolio.booking.shop;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDate;

@Entity
@Table(name = "closed_dates")
public class ClosedDate {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private Long shopId;

    @Column(nullable = false)
    private LocalDate closedOn;

    @Column(nullable = false)
    private String reason;

    protected ClosedDate() {
        // for JPA
    }

    public ClosedDate(Long shopId, LocalDate closedOn, String reason) {
        this.shopId = shopId;
        this.closedOn = closedOn;
        this.reason = reason;
    }

    public LocalDate getClosedOn() { return closedOn; }
    public String getReason() { return reason; }
}
