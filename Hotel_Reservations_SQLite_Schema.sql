-- Run on an empty database; import CSV data using the notebook.
PRAGMA foreign_keys = ON;
CREATE TABLE bookings (
  Booking_ID TEXT PRIMARY KEY,
  lead_time INTEGER NOT NULL,
  arrival_year INTEGER NOT NULL,
  arrival_month INTEGER NOT NULL,
  arrival_date INTEGER NOT NULL,
  market_segment_type TEXT NOT NULL,
  booking_status TEXT NOT NULL,
  repeated_guest INTEGER NOT NULL,
  no_of_previous_bookings_not_canceled INTEGER NOT NULL,
  no_of_previous_cancellations INTEGER NOT NULL
);
CREATE TABLE stay_details (
  Booking_ID TEXT PRIMARY KEY REFERENCES bookings(Booking_ID),
  no_of_adults INTEGER NOT NULL,
  no_of_children INTEGER NOT NULL,
  no_of_weekend_nights INTEGER NOT NULL,
  no_of_week_nights INTEGER NOT NULL,
  type_of_meal_plan TEXT NOT NULL,
  required_car_parking_space INTEGER NOT NULL,
  room_type_reserved TEXT NOT NULL,
  avg_price_per_room REAL NOT NULL,
  no_of_special_requests INTEGER NOT NULL
);
CREATE VIEW hotel_analysis AS SELECT b.*, s.no_of_adults, s.no_of_children, s.no_of_weekend_nights, s.no_of_week_nights, s.type_of_meal_plan, s.required_car_parking_space, s.room_type_reserved, s.avg_price_per_room, s.no_of_special_requests, s.no_of_weekend_nights+s.no_of_week_nights AS total_nights, s.no_of_adults+s.no_of_children AS guest_count, CASE WHEN b.booking_status='Canceled' THEN 1 ELSE 0 END AS is_canceled, printf('%04d-%02d',b.arrival_year,b.arrival_month) AS arrival_period FROM bookings b INNER JOIN stay_details s ON b.Booking_ID=s.Booking_ID;