-- Hotel Booking Cancellations: SQL analysis
-- Database: hotel_project | Table: bookings (119,189 rows)

USE hotel_project;

-- Q1a: Overall cancellation rate
SELECT COUNT(*)                         AS bookings,
       SUM(is_canceled)                 AS cancelled,
       ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct
FROM bookings;


-- Q2: Cancellation rate by lead time
SELECT lead_time_group,
       COUNT(*)                         AS bookings,
       ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct
FROM bookings
GROUP BY lead_time_group
ORDER BY MIN(lead_time);

-- Q1b: Cancellation rate by hotel
SELECT hotel,
       COUNT(*)                         AS bookings,
       SUM(is_canceled)                 AS cancelled,
       ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct
FROM bookings
GROUP BY hotel
ORDER BY cancel_rate_pct DESC;


-- Q3: Cancellation rate by arrival month
SELECT arrival_date_month,
       COUNT(*)                         AS bookings,
       SUM(is_canceled)                 AS cancelled,
       ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct
FROM bookings
GROUP BY arrival_date_month, arrival_month_num
ORDER BY arrival_month_num;

-- Q4a: Cancellation rate by market segment
SELECT market_segment,
       COUNT(*)                         AS bookings,
       SUM(is_canceled)                 AS cancelled,
       ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct
FROM bookings
GROUP BY market_segment
ORDER BY cancel_rate_pct DESC;

-- Q4b: Cancellation rate by distribution channel
SELECT distribution_channel,
       COUNT(*)                         AS bookings,
       SUM(is_canceled)                 AS cancelled,
       ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct
FROM bookings
GROUP BY distribution_channel
ORDER BY cancel_rate_pct DESC;

-- Q5: Cancellation rate by deposit type
SELECT deposit_type,
       COUNT(*)                         AS bookings,
       SUM(is_canceled)                 AS cancelled,
       ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct
FROM bookings
GROUP BY deposit_type
ORDER BY cancel_rate_pct DESC;

-- Q5b: Non Refund bookings by market segment
SELECT market_segment,
       COUNT(*)                         AS bookings,
       ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct
FROM bookings
WHERE deposit_type = 'Non Refund'
GROUP BY market_segment
ORDER BY bookings DESC;

-- Q5c: Non Refund bookings by hotel, with average lead time
SELECT hotel,
       COUNT(*)                         AS bookings,
       ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct,
       ROUND(AVG(lead_time), 0)         AS avg_lead_time_days
FROM bookings
WHERE deposit_type = 'Non Refund'
GROUP BY hotel;


-- Q6a: Repeat guests vs first-time guests
SELECT CASE WHEN is_repeated_guest = 1 THEN 'Repeat guest' ELSE 'First-time guest' END AS guest_type,
       COUNT(*)                         AS bookings,
       ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct
FROM bookings
GROUP BY guest_type;


-- Q6b: By number of special requests
SELECT total_of_special_requests,
       COUNT(*)                         AS bookings,
       ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct
FROM bookings
GROUP BY total_of_special_requests
ORDER BY total_of_special_requests;


-- Q7a: Total revenue lost vs kept
SELECT CASE WHEN is_canceled = 1 THEN 'Cancelled' ELSE 'Not cancelled' END AS status,
       COUNT(*)                AS bookings,
       ROUND(SUM(revenue), 0)  AS total_revenue_eur
FROM bookings
GROUP BY status;

-- Q7b: Revenue lost by hotel
SELECT hotel,
       ROUND(SUM(CASE WHEN is_canceled = 1 THEN revenue ELSE 0 END), 0) AS revenue_lost_eur,
       ROUND(SUM(revenue), 0)                                            AS total_booked_revenue_eur,
       ROUND(SUM(CASE WHEN is_canceled = 1 THEN revenue ELSE 0 END)
             / SUM(revenue) * 100, 1)                                    AS revenue_lost_pct
FROM bookings
GROUP BY hotel;
