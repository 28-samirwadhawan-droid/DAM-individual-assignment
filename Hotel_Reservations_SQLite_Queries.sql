-- Open Hotel_Reservations_SQLite.db before running. Read-only queries.
-- Q01: Booking overview
-- Inspect booking fields and confirm the join combines reservation and stay information.
SELECT * FROM hotel_analysis ORDER BY Booking_ID LIMIT 10;

-- Q02: Overall KPIs
-- Use these as overall benchmarks; zero-price records remain in descriptive analysis. There are 36,238 bookings, 11,878 cancellations (32.78%), and average price 103.44 dataset units.
SELECT COUNT(*) AS bookings, SUM(is_canceled) AS canceled, ROUND(100.0*AVG(is_canceled),2) AS cancellation_pct, ROUND(AVG(avg_price_per_room),2) AS avg_price, ROUND(AVG(lead_time),2) AS avg_lead_days, SUM(CASE WHEN avg_price_per_room=0 THEN 1 ELSE 0 END) AS zero_price FROM hotel_analysis;

-- Q03: Filter high-risk reservations
-- Review examples of long-lead canceled bookings; these are historical records, not future predictions.
SELECT Booking_ID, market_segment_type, lead_time, avg_price_per_room FROM hotel_analysis WHERE booking_status='Canceled' AND lead_time>90 ORDER BY lead_time DESC, Booking_ID LIMIT 10;

-- Q04: Market segment performance
-- Compare channel volume, price and cancellation exposure before changing channel policies. Online has the highest observed cancellation rate (36.51%).
SELECT market_segment_type, COUNT(*) AS bookings, SUM(is_canceled) AS canceled, ROUND(100.0*AVG(is_canceled),2) AS cancellation_pct, ROUND(AVG(avg_price_per_room),2) AS avg_price FROM hotel_analysis GROUP BY market_segment_type ORDER BY bookings DESC;

-- Q05: Lead-time cancellation risk
-- Use the same bands as Python to identify groups for reminder or deposit-policy pilots. 181+ days has the highest rate (73.89%).
WITH bands AS (SELECT *, CASE WHEN lead_time<=7 THEN '0–7 days' WHEN lead_time<=30 THEN '8–30 days' WHEN lead_time<=90 THEN '31–90 days' WHEN lead_time<=180 THEN '91–180 days' ELSE '181+ days' END AS band, CASE WHEN lead_time<=7 THEN 1 WHEN lead_time<=30 THEN 2 WHEN lead_time<=90 THEN 3 WHEN lead_time<=180 THEN 4 ELSE 5 END AS band_order FROM hotel_analysis) SELECT band, COUNT(*) AS bookings, SUM(is_canceled) AS canceled, ROUND(100.0*AVG(is_canceled),2) AS cancellation_pct, ROUND(AVG(avg_price_per_room),2) AS avg_price FROM bands GROUP BY band, band_order ORDER BY band_order;

-- Q06: Monthly arrival trends
-- Plan staffing and pricing around scheduled arrival patterns; counts are not occupancy. 2018-09 has the highest average price (122.91).
SELECT arrival_period, COUNT(*) AS bookings, SUM(is_canceled) AS canceled, ROUND(100.0*AVG(is_canceled),2) AS cancellation_pct, ROUND(AVG(avg_price_per_room),2) AS avg_price FROM hotel_analysis GROUP BY arrival_period ORDER BY arrival_period;

-- Q07: Room type pricing — INNER JOIN
-- Benchmark room categories, distinguishing all-booking averages from positive prices. Room_Type 6 has the highest all-booking average price (182.20).
SELECT s.room_type_reserved, COUNT(*) AS bookings, ROUND(AVG(s.avg_price_per_room),2) AS avg_price, ROUND(AVG(CASE WHEN s.avg_price_per_room>0 THEN s.avg_price_per_room END),2) AS positive_avg_price, ROUND(100.0*AVG(CASE WHEN b.booking_status='Canceled' THEN 1.0 ELSE 0.0 END),2) AS cancellation_pct FROM bookings b INNER JOIN stay_details s ON b.Booking_ID=s.Booking_ID GROUP BY s.room_type_reserved ORDER BY avg_price DESC;

-- Q08: Room and segment pricing — HAVING
-- Compare sufficiently populated room-channel combinations; 100 is an illustrative reporting threshold.
SELECT room_type_reserved, market_segment_type, COUNT(*) AS bookings, ROUND(AVG(avg_price_per_room),2) AS avg_price FROM hotel_analysis GROUP BY room_type_reserved, market_segment_type HAVING COUNT(*)>=100 ORDER BY avg_price DESC;

-- Q09: Repeat guests and special requests
-- Review loyalty and request-handling patterns; associations do not prove causation.
SELECT CASE WHEN repeated_guest=1 THEN 'Repeat guest' ELSE 'New guest' END AS guest_type, CASE WHEN no_of_special_requests=0 THEN 'No special requests' ELSE 'One or more requests' END AS request_group, COUNT(*) AS bookings, ROUND(100.0*AVG(is_canceled),2) AS cancellation_pct FROM hotel_analysis GROUP BY guest_type, request_group ORDER BY guest_type, request_group;

-- Q10: Above-average paid prices — subquery
-- Investigate premium-priced reservations relative to the positive-price benchmark.
SELECT Booking_ID, room_type_reserved, market_segment_type, avg_price_per_room FROM hotel_analysis WHERE avg_price_per_room>(SELECT AVG(avg_price_per_room) FROM hotel_analysis WHERE avg_price_per_room>0) ORDER BY avg_price_per_room DESC, Booking_ID LIMIT 10;

-- Q11: Lead time and segment — pricing evidence
-- Compare descriptive price patterns across channels and lead groups; Python regression controls for other variables.
SELECT market_segment_type, CASE WHEN lead_time<=30 THEN '0–30 days' ELSE '31+ days' END AS lead_group, COUNT(*) AS paid_bookings, ROUND(AVG(avg_price_per_room),2) AS avg_paid_price FROM hotel_analysis WHERE avg_price_per_room>0 GROUP BY market_segment_type, lead_group ORDER BY market_segment_type, lead_group;

-- Q12: Join integrity — LEFT JOIN
-- Zero unmatched rows confirms that booking records have corresponding stay details. Actual unmatched bookings: 0.
SELECT COUNT(*) AS booking_rows, SUM(CASE WHEN s.Booking_ID IS NULL THEN 1 ELSE 0 END) AS unmatched_bookings FROM bookings b LEFT JOIN stay_details s ON b.Booking_ID=s.Booking_ID;