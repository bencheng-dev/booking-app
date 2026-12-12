package com.portfolio.booking.support;

import com.portfolio.booking.auth.Role;
import com.portfolio.booking.auth.User;
import com.portfolio.booking.auth.UserRepository;
import com.portfolio.booking.shop.BusinessHour;
import com.portfolio.booking.shop.BusinessHourRepository;
import com.portfolio.booking.shop.ClosedDate;
import com.portfolio.booking.shop.ClosedDateRepository;
import com.portfolio.booking.shop.Shop;
import com.portfolio.booking.shop.ShopRepository;
import java.time.DayOfWeek;
import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.OffsetDateTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.util.concurrent.atomic.AtomicInteger;
import org.springframework.boot.test.context.TestComponent;
import org.springframework.security.crypto.password.PasswordEncoder;

/** Helpers that create test data directly through the repositories. */
@TestComponent
public class TestFixtures {

    public static final String PASSWORD = "password123";
    public static final ZoneId TAIPEI = ZoneId.of("Asia/Taipei");
    /** A Tuesday. The test clock starts on Monday 2026-12-14 08:00 Taipei time, so this is "tomorrow". */
    public static final LocalDate TUESDAY = LocalDate.of(2026, 12, 15);

    private static final AtomicInteger SEQ = new AtomicInteger();

    private final UserRepository users;
    private final ShopRepository shops;
    private final BusinessHourRepository businessHours;
    private final ClosedDateRepository closedDates;
    private final String passwordHash;

    public TestFixtures(UserRepository users, ShopRepository shops, BusinessHourRepository businessHours,
            ClosedDateRepository closedDates, PasswordEncoder passwordEncoder) {
        this.users = users;
        this.shops = shops;
        this.businessHours = businessHours;
        this.closedDates = closedDates;
        // BCrypt is slow on purpose; hash once and reuse it for every test user.
        this.passwordHash = passwordEncoder.encode(PASSWORD);
    }

    public User customer() {
        int n = SEQ.incrementAndGet();
        return users.save(new User("customer" + n + "@example.com", passwordHash, "Customer " + n, Role.CUSTOMER,
                "zh-TW"));
    }

    public User owner() {
        int n = SEQ.incrementAndGet();
        return users.save(new User("owner" + n + "@example.com", passwordHash, "Owner " + n, Role.OWNER, "zh-TW"));
    }

    /** Taipei shop, 60-minute slots, open 09:00-21:00 every day: 12 slots a day, last one at 20:00. */
    public Shop openEveryDay(User owner) {
        return shop(owner, 60, LocalTime.of(9, 0), LocalTime.of(21, 0), DayOfWeek.values());
    }

    public Shop shop(User owner, int slotMinutes, LocalTime open, LocalTime close, DayOfWeek... days) {
        Shop shop = shops.save(new Shop(owner.getId(), "Test Shop " + owner.getId(), "", "Test address",
                "02-0000-0000", TAIPEI.getId(), slotMinutes));
        for (DayOfWeek day : days) {
            businessHours.save(new BusinessHour(shop.getId(), day, open, close));
        }
        return shop;
    }

    public void closeOn(Shop shop, LocalDate date) {
        closedDates.save(new ClosedDate(shop.getId(), date, "test"));
    }

    public static Instant taipei(LocalDate date, int hour) {
        return ZonedDateTime.of(date, LocalTime.of(hour, 0), TAIPEI).toInstant();
    }

    public static OffsetDateTime taipeiOffset(LocalDate date, int hour) {
        return ZonedDateTime.of(date, LocalTime.of(hour, 0), TAIPEI).toOffsetDateTime();
    }
}
