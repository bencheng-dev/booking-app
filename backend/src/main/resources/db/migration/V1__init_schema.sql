-- All timestamps are TIMESTAMPTZ and stored in UTC.
-- Each shop has its own time zone, used to work out its local business hours.

CREATE TABLE users (
    id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email         VARCHAR(254) NOT NULL,
    password_hash VARCHAR(100) NOT NULL,
    display_name  VARCHAR(50)  NOT NULL,
    role          VARCHAR(20)  NOT NULL,
    locale        VARCHAR(10)  NOT NULL DEFAULT 'zh-TW',
    created_at    TIMESTAMPTZ  NOT NULL DEFAULT now(),
    CONSTRAINT uq_users_email UNIQUE (email),
    CONSTRAINT ck_users_role CHECK (role IN ('CUSTOMER', 'OWNER'))
);

-- Only a SHA-256 hash of each refresh token is stored, so a leaked table cannot be used to log in.
CREATE TABLE refresh_tokens (
    id         BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id    BIGINT      NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    token_hash VARCHAR(64) NOT NULL,
    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_refresh_tokens_hash UNIQUE (token_hash)
);
CREATE INDEX idx_refresh_tokens_user ON refresh_tokens (user_id);

-- One owner account runs exactly one shop (owner_id is UNIQUE).
CREATE TABLE shops (
    id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    owner_id     BIGINT        NOT NULL REFERENCES users (id),
    name         VARCHAR(100)  NOT NULL,
    description  VARCHAR(1000) NOT NULL DEFAULT '',
    address      VARCHAR(200)  NOT NULL,
    phone        VARCHAR(30)   NOT NULL,
    timezone     VARCHAR(50)   NOT NULL,
    slot_minutes INTEGER       NOT NULL,
    created_at   TIMESTAMPTZ   NOT NULL DEFAULT now(),
    updated_at   TIMESTAMPTZ   NOT NULL DEFAULT now(),
    CONSTRAINT uq_shops_owner UNIQUE (owner_id),
    CONSTRAINT ck_shops_slot_minutes CHECK (slot_minutes IN (15, 30, 45, 60, 90, 120))
);

-- Weekly opening hours: one period per weekday. day_of_week follows ISO: 1 = Monday ... 7 = Sunday.
-- A weekday with no row means the shop is closed that day.
CREATE TABLE business_hours (
    id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shop_id     BIGINT  NOT NULL REFERENCES shops (id) ON DELETE CASCADE,
    day_of_week INTEGER NOT NULL,
    open_time   TIME    NOT NULL,
    close_time  TIME    NOT NULL,
    CONSTRAINT uq_business_hours_day UNIQUE (shop_id, day_of_week),
    CONSTRAINT ck_business_hours_day CHECK (day_of_week BETWEEN 1 AND 7),
    CONSTRAINT ck_business_hours_range CHECK (open_time < close_time)
);

-- One-off closed days (holidays, private events).
CREATE TABLE closed_dates (
    id        BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shop_id   BIGINT       NOT NULL REFERENCES shops (id) ON DELETE CASCADE,
    closed_on DATE         NOT NULL,
    reason    VARCHAR(100) NOT NULL DEFAULT '',
    CONSTRAINT uq_closed_dates_day UNIQUE (shop_id, closed_on)
);

CREATE TABLE bookings (
    id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shop_id      BIGINT       NOT NULL REFERENCES shops (id),
    customer_id  BIGINT       NOT NULL REFERENCES users (id),
    start_at     TIMESTAMPTZ  NOT NULL,
    end_at       TIMESTAMPTZ  NOT NULL,
    status       VARCHAR(20)  NOT NULL,
    note         VARCHAR(200) NOT NULL DEFAULT '',
    cancelled_by VARCHAR(20),
    cancelled_at TIMESTAMPTZ,
    created_at   TIMESTAMPTZ  NOT NULL DEFAULT now(),
    updated_at   TIMESTAMPTZ  NOT NULL DEFAULT now(),
    -- Optimistic lock: stops two people changing the same booking at once (e.g. reschedule vs. cancel).
    version      BIGINT       NOT NULL DEFAULT 0,
    CONSTRAINT ck_bookings_status CHECK (status IN ('CONFIRMED', 'CANCELLED')),
    CONSTRAINT ck_bookings_cancelled_by CHECK (cancelled_by IN ('CUSTOMER', 'OWNER')),
    CONSTRAINT ck_bookings_range CHECK (start_at < end_at)
);

-- THE double-booking guard.
-- A shop can have at most one CONFIRMED booking per start time.
-- Cancelled bookings are ignored, so a cancelled slot can be booked again.
-- Because the database enforces this, two requests arriving at the same moment cannot both succeed.
CREATE UNIQUE INDEX uq_bookings_active_slot
    ON bookings (shop_id, start_at)
    WHERE status = 'CONFIRMED';

CREATE INDEX idx_bookings_customer ON bookings (customer_id, start_at);
CREATE INDEX idx_bookings_shop_time ON bookings (shop_id, start_at);
