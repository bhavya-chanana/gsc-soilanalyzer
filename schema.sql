-- The two tables knowURsoil uses. Safe to run more than once.
CREATE TABLE IF NOT EXISTS auth (
    usern TEXT PRIMARY KEY,
    passw TEXT NOT NULL
);

-- One row per soil reading, written by the Raspberry Pi app
CREATE TABLE IF NOT EXISTS npk (
    id    BIGSERIAL PRIMARY KEY,
    usern TEXT NOT NULL REFERENCES auth (usern),
    nrat  DOUBLE PRECISION NOT NULL,  -- N, P and K as a ratio that adds up to 6
    prat  DOUBLE PRECISION NOT NULL,
    krat  DOUBLE PRECISION NOT NULL,
    tem   DOUBLE PRECISION,           -- temperature in Celsius
    mois  DOUBLE PRECISION,           -- humidity in percent
    timel TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS npk_latest ON npk (usern, timel DESC);
