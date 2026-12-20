-- Create the two tables, then import the CSV files with pgAdmin (Import/Export Data).

CREATE TABLE deliveries (
    order_id TEXT,
    customer_zone_id TEXT,
    dark_store_id TEXT,
    city TEXT,
    distance_km NUMERIC,
    order_timestamp TIMESTAMP,
    promised_eta_mins NUMERIC,
    actual_delivery_time_mins NUMERIC,
    delivery_delay_mins NUMERIC,
    order_surge_multiplier NUMERIC,
    weather_condition TEXT,
    traffic_congestion_index NUMERIC,
    vehicle_type TEXT,
    delivery_partner_experience_months INTEGER,
    customer_rating NUMERIC,
    order_hour INTEGER,
    order_dayofweek INTEGER,
    is_weekend INTEGER,
    is_peak_hour INTEGER,
    implied_speed_kmh NUMERIC,
    delay_category TEXT
);

CREATE TABLE dark_stores (
    dark_store_id TEXT,
    city TEXT,
    locality TEXT,
    latitude NUMERIC,
    longitude NUMERIC,
    storage_capacity_sqft NUMERIC,
    active_rider_count INTEGER,
    ev_charging_dock_count INTEGER,
    avg_order_packing_time_mins NUMERIC,
    service_radius_km NUMERIC
);
