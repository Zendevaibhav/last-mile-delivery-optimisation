-- ===== 1. How big is the problem? =====

-- Headline KPIs
SELECT
    COUNT(*) AS total_orders,
    ROUND(AVG(actual_delivery_time_mins), 2) AS avg_delivery_time,
    ROUND(AVG(delivery_delay_mins), 2) AS avg_delivery_delay
FROM deliveries;

-- Orders by delay category
SELECT
    delay_category,
    COUNT(*) AS total_orders,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM deliveries
GROUP BY delay_category
ORDER BY total_orders DESC;

-- Weekly on-time trend (first and last weeks may be partial)
WITH weekly AS (
    SELECT
        CAST(date_trunc('week', order_timestamp) AS date) AS week_start,
        COUNT(*) AS orders,
        ROUND(AVG(CASE WHEN delivery_delay_mins <= 0 THEN 1.0 ELSE 0 END) * 100, 2) AS on_time_pct
    FROM deliveries
    GROUP BY 1
)
SELECT
    week_start,
    orders,
    on_time_pct,
    on_time_pct - LAG(on_time_pct) OVER (ORDER BY week_start) AS change_pts
FROM weekly
ORDER BY week_start;


-- ===== 2. When do severe delays happen? =====

-- By hour
SELECT
    order_hour,
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_delay_mins), 2) AS avg_delay,
    ROUND(COUNT(*) FILTER (WHERE delay_category = 'Severe Delay') * 100.0 / COUNT(*), 2) AS severe_delay_rate
FROM deliveries
GROUP BY order_hour
ORDER BY order_hour;

-- Peak (8:00-10:59 and 18:00-21:59) against other hours
SELECT
    CASE
        WHEN order_hour BETWEEN 8 AND 10 THEN 'Morning Peak'
        WHEN order_hour BETWEEN 18 AND 21 THEN 'Evening Peak'
        ELSE 'Other Hours'
    END AS time_period,
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_delay_mins), 2) AS avg_delay,
    ROUND(COUNT(*) FILTER (WHERE delay_category = 'Severe Delay') * 100.0 / COUNT(*), 2) AS severe_delay_rate
FROM deliveries
GROUP BY 1
ORDER BY 1;

-- By distance
SELECT
    CASE
        WHEN distance_km <= 1.5 THEN 'Short'
        WHEN distance_km <= 3.5 THEN 'Medium'
        ELSE 'Long'
    END AS distance_category,
    COUNT(*) AS total_orders,
    ROUND(AVG(distance_km), 2) AS avg_distance,
    ROUND(AVG(delivery_delay_mins), 2) AS avg_delay,
    ROUND(COUNT(*) FILTER (WHERE delay_category = 'Severe Delay') * 100.0 / COUNT(*), 2) AS severe_delay_rate
FROM deliveries
GROUP BY 1
ORDER BY MIN(distance_km);

-- By traffic
SELECT
    CASE
        WHEN traffic_congestion_index <= 3 THEN 'Low'
        WHEN traffic_congestion_index <= 7 THEN 'Medium'
        ELSE 'High'
    END AS traffic_level,
    COUNT(*) AS total_orders,
    ROUND(AVG(traffic_congestion_index), 2) AS avg_traffic_index,
    ROUND(AVG(delivery_delay_mins), 2) AS avg_delay,
    ROUND(COUNT(*) FILTER (WHERE delay_category = 'Severe Delay') * 100.0 / COUNT(*), 2) AS severe_delay_rate
FROM deliveries
GROUP BY 1
ORDER BY MIN(traffic_congestion_index);

-- Distance and traffic together
WITH classified AS (
    SELECT
        CASE
            WHEN distance_km <= 1.5 THEN 'Short'
            WHEN distance_km <= 3.5 THEN 'Medium'
            ELSE 'Long'
        END AS distance_category,
        CASE
            WHEN traffic_congestion_index <= 3 THEN 'Low'
            WHEN traffic_congestion_index <= 7 THEN 'Medium'
            ELSE 'High'
        END AS traffic_level,
        distance_km,
        traffic_congestion_index,
        delivery_delay_mins,
        delay_category
    FROM deliveries
)
SELECT
    distance_category,
    traffic_level,
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_delay_mins), 2) AS avg_delay,
    ROUND(COUNT(*) FILTER (WHERE delay_category = 'Severe Delay') * 100.0 / COUNT(*), 2) AS severe_delay_rate
FROM classified
GROUP BY distance_category, traffic_level
ORDER BY MIN(distance_km), MIN(traffic_congestion_index);

-- By weather
SELECT
    weather_condition,
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_delay_mins), 2) AS avg_delay,
    ROUND(COUNT(*) FILTER (WHERE delay_category = 'Severe Delay') * 100.0 / COUNT(*), 2) AS severe_delay_rate
FROM deliveries
GROUP BY weather_condition
ORDER BY severe_delay_rate DESC;

-- ===== 3. Where do severe delays happen? =====

-- By city
SELECT
    city,
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_delay_mins), 2) AS avg_delay,
    ROUND(COUNT(*) FILTER (WHERE delay_category = 'Severe Delay') * 100.0 / COUNT(*), 2) AS severe_delay_rate
FROM deliveries
GROUP BY city
ORDER BY severe_delay_rate DESC;

-- ===== 4. Are store differences linked to operations? =====

-- Store performance, workload and capacity
SELECT
    d.dark_store_id,
    ds.city,
    ds.locality,
    COUNT(*) AS total_orders,
    ROUND(AVG(d.delivery_delay_mins), 2) AS avg_delay,
    ROUND(COUNT(*) FILTER (WHERE d.delay_category = 'Severe Delay') * 100.0 / COUNT(*), 2) AS severe_delay_rate,
    ds.active_rider_count,
    ROUND(COUNT(*)::NUMERIC / NULLIF(ds.active_rider_count, 0), 2) AS orders_per_listed_rider,
    ds.storage_capacity_sqft,
    ds.service_radius_km,
    ds.avg_order_packing_time_mins
FROM deliveries d
JOIN dark_stores ds
    ON d.dark_store_id = ds.dark_store_id
GROUP BY
    d.dark_store_id,
    ds.city,
    ds.locality,
    ds.active_rider_count,
    ds.storage_capacity_sqft,
    ds.service_radius_km,
    ds.avg_order_packing_time_mins
ORDER BY severe_delay_rate DESC;
