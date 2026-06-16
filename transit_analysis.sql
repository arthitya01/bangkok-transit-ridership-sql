-- Bangkok Rail Transit Ridership Analysis
-- Run project2_transit_setup.sql first to create the data.

-- 1. Average ridership by day of week
SELECT strftime('%w', ride_date) AS weekday_num,
       ROUND(AVG(riders)) AS avg_riders
FROM ridership
GROUP BY weekday_num
ORDER BY avg_riders DESC;

-- 2. Before vs after the 20-baht fare policy (% change)
SELECT line,
       ROUND(AVG(CASE WHEN ride_date <  '2025-09-08' THEN riders END)) AS before_avg,
       ROUND(AVG(CASE WHEN ride_date >= '2025-09-08' THEN riders END)) AS after_avg,
       ROUND(100.0 * (AVG(CASE WHEN ride_date >= '2025-09-08' THEN riders END)
                    - AVG(CASE WHEN ride_date <  '2025-09-08' THEN riders END))
                    / AVG(CASE WHEN ride_date <  '2025-09-08' THEN riders END), 1) AS pct_change
FROM ridership
GROUP BY line;

-- 3. 7-day moving average per line
SELECT ride_date, line, riders,
       ROUND(AVG(riders) OVER (
           PARTITION BY line ORDER BY ride_date
           ROWS BETWEEN 6 PRECEDING AND CURRENT ROW)) AS moving_avg_7d
FROM ridership
ORDER BY line, ride_date;