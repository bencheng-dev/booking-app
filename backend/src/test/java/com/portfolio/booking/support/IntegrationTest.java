package com.portfolio.booking.support;

import java.time.Instant;
import org.junit.jupiter.api.BeforeEach;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;
import org.springframework.jdbc.core.JdbcTemplate;

/**
 * Base class for tests that run the whole app against a real PostgreSQL.
 * <p>
 * All subclasses share one Spring context and one database container (Spring caches the context), so the
 * container starts only once per test run.
 * <p>
 * Tests are NOT wrapped in a rolled-back transaction. The concurrency tests need each thread's transaction to
 * really commit, exactly like production. Instead, every table is emptied before each test.
 */
@SpringBootTest(properties = {
        // More connections than concurrent test threads, so all threads really hit the database at once.
        "spring.datasource.hikari.maximum-pool-size=30"
})
@Import({TestcontainersConfiguration.class, TestClockConfiguration.class, TestFixtures.class})
public abstract class IntegrationTest {

    /** Monday 2026-12-14 08:00 in Taipei. */
    public static final Instant NOW = Instant.parse("2026-12-14T00:00:00Z");

    @Autowired
    protected JdbcTemplate jdbc;

    @Autowired
    protected MutableClock clock;

    @Autowired
    protected TestFixtures fixtures;

    @BeforeEach
    void resetDatabaseAndClock() {
        jdbc.execute("TRUNCATE TABLE bookings, closed_dates, business_hours, shops, refresh_tokens, users "
                + "RESTART IDENTITY CASCADE");
        clock.setInstant(NOW);
    }
}
