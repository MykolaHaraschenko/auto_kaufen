-- +goose Up
CREATE TABLE IF NOT EXISTS cars (
    id                      TEXT PRIMARY KEY,
    make                    TEXT        NOT NULL,
    model                   TEXT        NOT NULL,
    variant                 TEXT        NOT NULL DEFAULT '',
    price_eur               INTEGER     NOT NULL CHECK (price_eur >= 0),
    first_registration_year INTEGER     NOT NULL,
    mileage_km              INTEGER     NOT NULL CHECK (mileage_km >= 0),
    fuel                    TEXT        NOT NULL
        CHECK (fuel IN ('petrol', 'diesel', 'electric', 'hybrid')),
    transmission            TEXT        NOT NULL
        CHECK (transmission IN ('manual', 'automatic')),
    power_ps                INTEGER     NOT NULL,
    color                   TEXT        NOT NULL DEFAULT '',
    city                    TEXT        NOT NULL DEFAULT '',
    image_urls              TEXT[]      NOT NULL DEFAULT '{}',
    description             TEXT        NOT NULL DEFAULT '',
    is_sold                 BOOLEAN     NOT NULL DEFAULT FALSE,
    listed_at               TIMESTAMPTZ NOT NULL DEFAULT now(),
    consumption_l100km      NUMERIC(4, 1),
    distance_km             INTEGER
);

CREATE INDEX IF NOT EXISTS cars_make_model_idx ON cars (make, model);
CREATE INDEX IF NOT EXISTS cars_price_idx ON cars (price_eur);
CREATE INDEX IF NOT EXISTS cars_listed_at_idx ON cars (listed_at DESC);

CREATE TABLE IF NOT EXISTS price_history (
    car_id    TEXT    NOT NULL REFERENCES cars (id) ON DELETE CASCADE,
    date      DATE    NOT NULL,
    price_eur INTEGER NOT NULL CHECK (price_eur >= 0),
    PRIMARY KEY (car_id, date)
);

-- +goose Down
DROP TABLE IF EXISTS price_history;
DROP TABLE IF EXISTS cars;
