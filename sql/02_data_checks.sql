-- 1. Record counts
SELECT 'deliveries' AS table_name, COUNT(*) AS total_records FROM deliveries
UNION ALL
SELECT 'dark_stores', COUNT(*) FROM dark_stores;

-- 2. Delivery rows without a matching dark store
SELECT
    COUNT(*) AS total_delivery_rows,
    COUNT(ds.dark_store_id) AS matched_rows,
    COUNT(*) - COUNT(ds.dark_store_id) AS unmatched_rows
FROM deliveries d
LEFT JOIN dark_stores ds
    ON d.dark_store_id = ds.dark_store_id;

-- 3. City mismatches between the two tables
SELECT COUNT(*) AS city_mismatches
FROM deliveries d
JOIN dark_stores ds
    ON d.dark_store_id = ds.dark_store_id
WHERE LOWER(TRIM(d.city)) <> LOWER(TRIM(ds.city));

-- 4. Delay should equal actual time minus promised time
SELECT COUNT(*) AS wrong_delays
FROM deliveries
WHERE ABS(delivery_delay_mins
      - (actual_delivery_time_mins - promised_eta_mins)) > 0.01;

-- 5. Minute range of each delay category
SELECT
    delay_category,
    COUNT(*) AS orders,
    MIN(delivery_delay_mins) AS min_delay,
    MAX(delivery_delay_mins) AS max_delay
FROM deliveries
GROUP BY delay_category
ORDER BY min_delay;
