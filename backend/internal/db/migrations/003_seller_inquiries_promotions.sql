-- +goose Up
ALTER TABLE cars
    ADD COLUMN seller_type  TEXT NOT NULL DEFAULT 'dealer'
        CHECK (seller_type IN ('private', 'dealer')),
    ADD COLUMN seller_phone TEXT NOT NULL DEFAULT '';

-- Messages sent with «Auto anfragen».
CREATE TABLE inquiries (
    id         BIGINT      GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    car_id     TEXT        NOT NULL REFERENCES cars (id) ON DELETE CASCADE,
    message    TEXT        NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX inquiries_car_idx ON inquiries (car_id, created_at DESC);

-- Circles above the search results; each one opens as a story page.
CREATE TABLE promotions (
    id           TEXT    PRIMARY KEY,
    title        TEXT    NOT NULL,             -- «Deals des Tages»
    subtitle     TEXT    NOT NULL DEFAULT '',  -- «Geprüfte Angebote · Bis 31.12.»
    badge        TEXT    NOT NULL DEFAULT '',  -- «Top-Aktion»
    headline     TEXT    NOT NULL,
    circle_badge TEXT    NOT NULL DEFAULT '',  -- «Top», «−15 %»
    icon         TEXT    NOT NULL DEFAULT '',  -- empty: the car photo
    accent       TEXT    NOT NULL DEFAULT 'red'
        CHECK (accent IN ('red', 'green', 'neutral')),
    car_label    TEXT    NOT NULL DEFAULT '',  -- «−15 % Deal» on the photo
    benefits     JSONB   NOT NULL DEFAULT '[]', -- [{icon, text, highlight}]
    car_id       TEXT    REFERENCES cars (id) ON DELETE SET NULL,
    position     INTEGER NOT NULL DEFAULT 0,
    is_active    BOOLEAN NOT NULL DEFAULT TRUE
);

-- +goose Down
DROP TABLE promotions;
DROP TABLE inquiries;
ALTER TABLE cars DROP COLUMN seller_phone, DROP COLUMN seller_type;
