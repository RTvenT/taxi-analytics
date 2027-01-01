CREATE DATABASE IF NOT EXISTS taxi;

CREATE TABLE IF NOT EXISTS taxi.drivers (
    id UInt64,
    first_name String,
    last_name String,
    register_date Date
) ENGINE = MergeTree ORDER BY id;

CREATE TABLE IF NOT EXISTS taxi.zones (
    id UInt64,
    title String,
    city String
) ENGINE = MergeTree ORDER BY id;

CREATE TABLE IF NOT EXISTS taxi.end_reasons (
    id UInt64,
    title String
) ENGINE = MergeTree ORDER BY id;

CREATE TABLE IF NOT EXISTS taxi.trips (
    id UInt64,
    pickup_zone_id UInt64,
    dropoff_zone_id UInt64,
    driver_id UInt64,
    distance_m UInt64,
    end_reason_id UInt64,
    fare_rub Decimal(10, 2),
    rating Nullable(UInt8),
    class LowCardinality(String),
    start_time Nullable(DateTime('UTC')),
    end_time Nullable(DateTime('UTC')),
    CONSTRAINT rating_range CHECK rating IS NULL OR rating BETWEEN 1 AND 5
) ENGINE = MergeTree
PARTITION BY toYYYYMM(ifNull(start_time, toDateTime(0, 'UTC')))
ORDER BY (pickup_zone_id, id);