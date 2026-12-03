# SQLite query output summary

All queries executed on 36,238 supplied cleaned bookings. Prices in unspecified dataset units.

## Q01 — Booking overview

| Booking_ID   |   lead_time |   arrival_year |   arrival_month |   arrival_date | market_segment_type   | booking_status   |   repeated_guest |   no_of_previous_bookings_not_canceled |   no_of_previous_cancellations |   no_of_adults |   no_of_children |   no_of_weekend_nights |   no_of_week_nights | type_of_meal_plan   |   required_car_parking_space | room_type_reserved   |   avg_price_per_room |   no_of_special_requests |   total_nights |   guest_count |   is_canceled | arrival_period   |
|:-------------|------------:|---------------:|----------------:|---------------:|:----------------------|:-----------------|-----------------:|---------------------------------------:|-------------------------------:|---------------:|-----------------:|-----------------------:|--------------------:|:--------------------|-----------------------------:|:---------------------|---------------------:|-------------------------:|---------------:|--------------:|--------------:|:-----------------|
| INN00001     |         224 |           2017 |              10 |              2 | Offline               | Not_Canceled     |                0 |                                      0 |                              0 |              2 |                0 |                      1 |                   2 | Meal Plan 1         |                            0 | Room_Type 1          |                65    |                        0 |              3 |             2 |             0 | 2017-10          |
| INN00002     |           5 |           2018 |              11 |              6 | Online                | Not_Canceled     |                0 |                                      0 |                              0 |              2 |                0 |                      2 |                   3 | Not Selected        |                            0 | Room_Type 1          |               106.68 |                        1 |              5 |             2 |             0 | 2018-11          |
| INN00003     |           1 |           2018 |               2 |             28 | Online                | Canceled         |                0 |                                      0 |                              0 |              1 |                0 |                      2 |                   1 | Meal Plan 1         |                            0 | Room_Type 1          |                60    |                        0 |              3 |             1 |             1 | 2018-02          |
| INN00004     |         211 |           2018 |               5 |             20 | Online                | Canceled         |                0 |                                      0 |                              0 |              2 |                0 |                      0 |                   2 | Meal Plan 1         |                            0 | Room_Type 1          |               100    |                        0 |              2 |             2 |             1 | 2018-05          |
| INN00005     |          48 |           2018 |               4 |             11 | Online                | Canceled         |                0 |                                      0 |                              0 |              2 |                0 |                      1 |                   1 | Not Selected        |                            0 | Room_Type 1          |                94.5  |                        0 |              2 |             2 |             1 | 2018-04          |
| INN00006     |         346 |           2018 |               9 |             13 | Online                | Canceled         |                0 |                                      0 |                              0 |              2 |                0 |                      0 |                   2 | Meal Plan 2         |                            0 | Room_Type 1          |               115    |                        1 |              2 |             2 |             1 | 2018-09          |
| INN00007     |          34 |           2017 |              10 |             15 | Online                | Not_Canceled     |                0 |                                      0 |                              0 |              2 |                0 |                      1 |                   3 | Meal Plan 1         |                            0 | Room_Type 1          |               107.55 |                        1 |              4 |             2 |             0 | 2017-10          |
| INN00008     |          83 |           2018 |              12 |             26 | Online                | Not_Canceled     |                0 |                                      0 |                              0 |              2 |                0 |                      1 |                   3 | Meal Plan 1         |                            0 | Room_Type 4          |               105.61 |                        1 |              4 |             2 |             0 | 2018-12          |
| INN00009     |         121 |           2018 |               7 |              6 | Offline               | Not_Canceled     |                0 |                                      0 |                              0 |              3 |                0 |                      0 |                   4 | Meal Plan 1         |                            0 | Room_Type 1          |                96.9  |                        1 |              4 |             3 |             0 | 2018-07          |
| INN00010     |          44 |           2018 |              10 |             18 | Online                | Not_Canceled     |                0 |                                      0 |                              0 |              2 |                0 |                      0 |                   5 | Meal Plan 1         |                            0 | Room_Type 4          |               133.44 |                        3 |              5 |             2 |             0 | 2018-10          |

**Business interpretation:** Inspect booking fields and confirm the join combines reservation and stay information.

## Q02 — Overall KPIs

|   bookings |   canceled |   cancellation_pct |   avg_price |   avg_lead_days |   zero_price |
|-----------:|-----------:|-------------------:|------------:|----------------:|-------------:|
|      36238 |      11878 |              32.78 |      103.44 |           85.28 |          545 |

**Business interpretation:** Use these as overall benchmarks; zero-price records remain in descriptive analysis. There are 36,238 bookings, 11,878 cancellations (32.78%), and average price 103.44 dataset units.

## Q03 — Filter high-risk reservations

| Booking_ID   | market_segment_type   |   lead_time |   avg_price_per_room |
|:-------------|:----------------------|------------:|---------------------:|
| INN00119     | Online                |         443 |                   65 |
| INN01944     | Online                |         443 |                   65 |
| INN02280     | Online                |         443 |                   65 |
| INN03147     | Online                |         443 |                   65 |
| INN03374     | Online                |         443 |                   65 |
| INN03747     | Online                |         443 |                   65 |
| INN05212     | Online                |         443 |                   65 |
| INN11148     | Offline               |         443 |                   65 |
| INN12626     | Offline               |         443 |                   65 |
| INN19142     | Offline               |         443 |                   60 |

**Business interpretation:** Review examples of long-lead canceled bookings; these are historical records, not future predictions.

## Q04 — Market segment performance

| market_segment_type   |   bookings |   canceled |   cancellation_pct |   avg_price |
|:----------------------|-----------:|-----------:|-------------------:|------------:|
| Online                |      23194 |       8469 |              36.51 |      112.26 |
| Offline               |      10518 |       3152 |              29.97 |       91.64 |
| Corporate             |       2011 |        220 |              10.94 |       82.94 |
| Complementary         |        390 |          0 |               0    |        3.14 |
| Aviation              |        125 |         37 |              29.6  |      100.7  |

**Business interpretation:** Compare channel volume, price and cancellation exposure before changing channel policies. Online has the highest observed cancellation rate (36.51%).

## Q05 — Lead-time cancellation risk

| band        |   bookings |   canceled |   cancellation_pct |   avg_price |
|:------------|-----------:|-----------:|-------------------:|------------:|
| 0–7 days    |       5790 |        514 |               8.88 |       99.56 |
| 8–30 days   |       6602 |       1247 |              18.89 |      108.87 |
| 31–90 days  |      10805 |       2729 |              25.26 |      104.86 |
| 91–180 days |       7764 |       3489 |              44.94 |      103.58 |
| 181+ days   |       5277 |       3899 |              73.89 |       97.77 |

**Business interpretation:** Use the same bands as Python to identify groups for reminder or deposit-policy pilots. 181+ days has the highest rate (73.89%).

## Q06 — Monthly arrival trends

| arrival_period   |   bookings |   canceled |   cancellation_pct |   avg_price |
|:-----------------|-----------:|-----------:|-------------------:|------------:|
| 2017-07          |        363 |        243 |              66.94 |       84.89 |
| 2017-08          |       1014 |        185 |              18.24 |       91.09 |
| 2017-09          |       1649 |        182 |              11.04 |      103.34 |
| 2017-10          |       1913 |        302 |              15.79 |       92.03 |
| 2017-11          |        647 |         27 |               4.17 |       72.34 |
| 2017-12          |        928 |         22 |               2.37 |       75.43 |
| 2018-01          |       1014 |         24 |               2.37 |       74.75 |
| 2018-02          |       1667 |        423 |              25.37 |       80.53 |
| 2018-03          |       2358 |        700 |              29.69 |       91.88 |
| 2018-04          |       2736 |        995 |              36.37 |      102    |
| 2018-05          |       2598 |        948 |              36.49 |      113.81 |
| 2018-06          |       3203 |       1291 |              40.31 |      111.97 |
| 2018-07          |       2557 |       1071 |              41.89 |      115.45 |
| 2018-08          |       2799 |       1303 |              46.55 |      121.21 |
| 2018-09          |       2962 |       1356 |              45.78 |      122.91 |
| 2018-10          |       3404 |       1578 |              46.36 |      111.45 |
| 2018-11          |       2333 |        848 |              36.35 |       96.54 |
| 2018-12          |       2093 |        380 |              18.16 |       94.95 |

**Business interpretation:** Plan staffing and pricing around scheduled arrival patterns; counts are not occupancy. 2018-09 has the highest average price (122.91).

## Q07 — Room type pricing — INNER JOIN

| room_type_reserved   |   bookings |   avg_price |   positive_avg_price |   cancellation_pct |
|:---------------------|-----------:|------------:|---------------------:|-------------------:|
| Room_Type 6          |        964 |      182.2  |               185.28 |              42.12 |
| Room_Type 7          |        158 |      155.2  |               207.81 |              22.78 |
| Room_Type 4          |       6049 |      125.31 |               126.5  |              34.19 |
| Room_Type 5          |        263 |      123.73 |               132.28 |              27.38 |
| Room_Type 1          |      28105 |       95.94 |                97.28 |              32.26 |
| Room_Type 2          |        692 |       87.85 |                91.14 |              32.95 |
| Room_Type 3          |          7 |       73.68 |               103.15 |              28.57 |

**Business interpretation:** Benchmark room categories, distinguishing all-booking averages from positive prices. Room_Type 6 has the highest all-booking average price (182.20).

## Q08 — Room and segment pricing — HAVING

| room_type_reserved   | market_segment_type   |   bookings |   avg_price |
|:---------------------|:----------------------|-----------:|------------:|
| Room_Type 7          | Online                |        109 |      212.81 |
| Room_Type 6          | Online                |        924 |      186.29 |
| Room_Type 4          | Online                |       5221 |      131.96 |
| Room_Type 1          | Online                |      16232 |      101.71 |
| Room_Type 1          | Offline               |       9739 |       91.55 |
| Room_Type 2          | Online                |        613 |       90.92 |
| Room_Type 4          | Offline               |        612 |       85.46 |
| Room_Type 1          | Corporate             |       1828 |       80.5  |
| Room_Type 1          | Complementary         |        246 |        4.07 |

**Business interpretation:** Compare sufficiently populated room-channel combinations; 100 is an illustrative reporting threshold.

## Q09 — Repeat guests and special requests

| guest_type   | request_group        |   bookings |   cancellation_pct |
|:-------------|:---------------------|-----------:|-------------------:|
| New guest    | No special requests  |      19221 |              44.35 |
| New guest    | One or more requests |      16091 |              20.74 |
| Repeat guest | No special requests  |        530 |               2.83 |
| Repeat guest | One or more requests |        396 |               0    |

**Business interpretation:** Review loyalty and request-handling patterns; associations do not prove causation.

## Q10 — Above-average paid prices — subquery

| Booking_ID   | room_type_reserved   | market_segment_type   |   avg_price_per_room |
|:-------------|:---------------------|:----------------------|---------------------:|
| INN33115     | Room_Type 1          | Offline               |               540    |
| INN09462     | Room_Type 4          | Online                |               375.5  |
| INN20901     | Room_Type 1          | Offline               |               365    |
| INN34307     | Room_Type 6          | Online                |               349.63 |
| INN14774     | Room_Type 6          | Online                |               332.57 |
| INN13945     | Room_Type 6          | Online                |               316    |
| INN33956     | Room_Type 4          | Online                |               314.1  |
| INN04151     | Room_Type 7          | Online                |               306    |
| INN25671     | Room_Type 6          | Online                |               306    |
| INN05164     | Room_Type 7          | Online                |               300    |

**Business interpretation:** Investigate premium-priced reservations relative to the positive-price benchmark.

## Q11 — Lead time and segment — pricing evidence

| market_segment_type   | lead_group   |   paid_bookings |   avg_paid_price |
|:----------------------|:-------------|----------------:|-----------------:|
| Aviation              | 0–30 days    |             125 |           100.7  |
| Complementary         | 0–30 days    |              21 |            35.36 |
| Complementary         | 31+ days     |              15 |            32.19 |
| Corporate             | 0–30 days    |            1606 |            81.58 |
| Corporate             | 31+ days     |             405 |            88.33 |
| Offline               | 0–30 days    |            2007 |            88.46 |
| Offline               | 31+ days     |            8511 |            92.39 |
| Online                | 0–30 days    |            8182 |           118.96 |
| Online                | 31+ days     |           14821 |           110.01 |

**Business interpretation:** Compare descriptive price patterns across channels and lead groups; Python regression controls for other variables.

## Q12 — Join integrity — LEFT JOIN

|   booking_rows |   unmatched_bookings |
|---------------:|---------------------:|
|          36238 |                    0 |

**Business interpretation:** Zero unmatched rows confirms that booking records have corresponding stay details. Actual unmatched bookings: 0.