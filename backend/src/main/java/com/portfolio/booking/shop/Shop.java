package com.portfolio.booking.shop;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.Instant;
import java.time.ZoneId;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

@Entity
@Table(name = "shops")
public class Shop {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** Kept as a plain id (no JPA relation): we only ever compare it with the logged-in user's id. */
    @Column(nullable = false, updatable = false)
    private Long ownerId;

    @Column(nullable = false)
    private String name;

    @Column(nullable = false)
    private String description;

    @Column(nullable = false)
    private String address;

    @Column(nullable = false)
    private String phone;

    /** IANA time zone, e.g. "Asia/Taipei" or "Asia/Tokyo". */
    @Column(nullable = false)
    private String timezone;

    @Column(nullable = false)
    private int slotMinutes;

    @CreationTimestamp
    @Column(nullable = false, updatable = false)
    private Instant createdAt;

    @UpdateTimestamp
    @Column(nullable = false)
    private Instant updatedAt;

    protected Shop() {
        // for JPA
    }

    public Shop(Long ownerId, String name, String description, String address, String phone, String timezone,
            int slotMinutes) {
        this.ownerId = ownerId;
        update(name, description, address, phone, timezone, slotMinutes);
    }

    public void update(String name, String description, String address, String phone, String timezone,
            int slotMinutes) {
        this.name = name;
        this.description = description;
        this.address = address;
        this.phone = phone;
        this.timezone = timezone;
        this.slotMinutes = slotMinutes;
    }

    public ZoneId zoneId() {
        return ZoneId.of(timezone);
    }

    public Long getId() { return id; }
    public Long getOwnerId() { return ownerId; }
    public String getName() { return name; }
    public String getDescription() { return description; }
    public String getAddress() { return address; }
    public String getPhone() { return phone; }
    public String getTimezone() { return timezone; }
    public int getSlotMinutes() { return slotMinutes; }
}
