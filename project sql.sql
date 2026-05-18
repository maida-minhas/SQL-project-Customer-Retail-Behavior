SET SQL_SAFE_UPDATES = 0;
-- Four separate databases, one per stage:
--   retail_raw  : un-normalised flat table
--   retail_1nf  : first normal form
--   retail_2nf  : second normal form
--   retail_3nf  : third normal form

-- ===========================================================
-- DATABASE 1 : retail_raw  (Un-normalised)
-- Problems: no primary key, data repeated for every transaction,
--           partial and transitive dependencies everywhere.
-- ===========================================================

CREATE DATABASE retail_raw;
USE retail_raw;

CREATE TABLE retail_data (
    customer_id               INT,
    age                       INT,
    gender                    VARCHAR(20),
    income_bracket            ENUM('High','Medium','Low'),
    loyalty_program           ENUM('Yes','No'),
    membership_years          INT,
    churned                   ENUM('Yes','No'),
    marital_status            VARCHAR(20),
    number_of_children        INT,
    education_level           VARCHAR(30),
    occupation                VARCHAR(30),
    transaction_id            INT,
    transaction_date          DATETIME,
    product_id                INT,
    product_category          VARCHAR(30),
    quantity                  INT,
    unit_price                DECIMAL(10,2),
    discount_applied          DECIMAL(5,2),
    payment_method            VARCHAR(30),
    store_location            VARCHAR(30),
    transaction_hour          INT,
    day_of_week               VARCHAR(15),
    week_of_year              INT,
    month_of_year             INT,
    avg_purchase_value        DECIMAL(10,2),
    purchase_frequency        VARCHAR(20),
    last_purchase_date        DATETIME,
    avg_discount_used         DECIMAL(5,2),
    preferred_store           VARCHAR(30),
    online_purchases          INT,
    in_store_purchases        INT,
    avg_items_per_transaction DECIMAL(10,2),
    avg_transaction_value     DECIMAL(10,2),
    total_returned_items      INT,
    total_returned_value      DECIMAL(10,2),
    total_sales               DECIMAL(10,2),
    total_transactions        INT,
    total_items_purchased     INT,
    total_discounts_received  DECIMAL(10,2),
    avg_spent_per_category    DECIMAL(10,2),
    max_single_purchase_value DECIMAL(10,2),
    min_single_purchase_value DECIMAL(10,2),
    product_name              VARCHAR(30),
    product_brand             VARCHAR(30),
    product_rating            DECIMAL(3,1),
    product_review_count      INT,
    product_stock             INT,
    product_return_rate       DECIMAL(5,2),
    product_size              VARCHAR(20),
    product_weight            DECIMAL(10,2),
    product_color             VARCHAR(30),
    product_material          VARCHAR(30),
    product_manufacture_date  DATETIME,
    product_expiry_date       DATETIME,
    product_shelf_life        INT,
    promotion_id              INT,
    promotion_type            VARCHAR(30),
    promotion_start_date      DATETIME,
    promotion_end_date        DATETIME,
    promotion_effectiveness   ENUM('High','Medium','Low'),
    promotion_channel         VARCHAR(30),
    promotion_target_audience VARCHAR(30),
    customer_zip_code         VARCHAR(20),
    customer_city             VARCHAR(50),
    customer_state            VARCHAR(50),
    store_zip_code            VARCHAR(20),
    store_city                VARCHAR(50),
    store_state               VARCHAR(50),
    distance_to_store         DECIMAL(10,2),
    holiday_season            ENUM('Yes','No'),
    season                    VARCHAR(20),
    weekend                   ENUM('Yes','No'),
    customer_support_calls    INT,
    email_subscriptions       ENUM('Yes','No'),
    app_usage                 VARCHAR(20),
    website_visits            INT,
    social_media_engagement   VARCHAR(20),
    days_since_last_purchase  INT
);

INSERT INTO retail_data (customer_id, age, gender, income_bracket, loyalty_program, membership_years, churned, marital_status, number_of_children, education_level, occupation, transaction_id, transaction_date, product_id, product_category, quantity, unit_price, discount_applied, payment_method, store_location, transaction_hour, day_of_week, week_of_year, month_of_year, avg_purchase_value, purchase_frequency, last_purchase_date, avg_discount_used, preferred_store, online_purchases, in_store_purchases, avg_items_per_transaction, avg_transaction_value, total_returned_items, total_returned_value, total_sales, total_transactions, total_items_purchased, total_discounts_received, avg_spent_per_category, max_single_purchase_value, min_single_purchase_value, product_name, product_brand, product_rating, product_review_count, product_stock, product_return_rate, product_size, product_weight, product_color, product_material, product_manufacture_date, product_expiry_date, product_shelf_life, promotion_id, promotion_type, promotion_start_date, promotion_end_date, promotion_effectiveness, promotion_channel, promotion_target_audience, customer_zip_code, customer_city, customer_state, store_zip_code, store_city, store_state, distance_to_store, holiday_season, season, weekend, customer_support_calls, email_subscriptions, app_usage, website_visits, social_media_engagement, days_since_last_purchase) VALUES
(1, 56, 'Other', 'High', 'No', 0, 'No', 'Divorced', 3, 'Bachelor''s', 'Self-Employed', 503290, '2020-10-11 10:08:52', 1480, 'Electronics', 8, 49.72, 0.5, 'Credit Card', 'Location A', 18, 'Wednesday', 27, 7, 411.13, 'Weekly', '2021-09-11 04:22:38', 0.02, 'Location A', 55, 86, 8.64, 171.83, 0, 750.4, 563.16, 69, 367, 415.01, 114.28, 679.25, 0.28, 'Product D', 'Brand Y', 2.5, 560, 48, 0.4, 'Small', 4.61, 'Red', 'Metal', '2019-08-04 01:47:01', '2022-05-28 14:54:02', 250, 271, '20% Off', '2021-07-14 14:28:42', '2022-12-30 13:04:13', 'High', 'Online', 'New Customers', 37848, 'City D', 'State Y', 88500, 'City D', 'State Y', 33.21, 'No', 'Spring', 'Yes', 5, 'No', 'High', 30, 'High', 40),
(2, 69, 'Female', 'Medium', 'No', 2, 'No', 'Married', 2, 'PhD', 'Unemployed', 347796, '2021-12-08 01:07:40', 1597, 'Groceries', 7, 817.76, 0.32, 'Credit Card', 'Location C', 15, 'Friday', 20, 2, 268.71, 'Daily', '2021-05-16 12:01:16', 0.33, 'Location C', 48, 2, 9.6, 20.18, 4, 551.6, 7554.57, 8, 475, 801.79, 305.95, 491.56, 4.65, 'Product C', 'Brand X', 4.7, 413, 80, 0.3, 'Medium', 0.84, 'Blue', 'Metal', '2019-10-23 19:59:17', '2022-12-19 08:04:41', 180, 631, 'Flash Sale', '2021-09-23 04:26:09', '2022-09-13 03:16:26', 'Low', 'Social Media', 'New Customers', 44896, 'City A', 'State X', 30046, 'City C', 'State X', 62.56, 'No', 'Summer', 'Yes', 6, 'No', 'High', 40, 'Medium', 338),
(3, 46, 'Female', 'Low', 'No', 5, 'No', 'Married', 3, 'Bachelor''s', 'Self-Employed', 493688, '2020-02-17 09:40:48', 5142, 'Toys', 8, 270.3, 0.35, 'Debit Card', 'Location A', 9, 'Saturday', 35, 6, 246.79, 'Weekly', '2021-02-07 16:47:48', 0.47, 'Location B', 16, 45, 1.55, 55.17, 0, 629.19, 7564.14, 73, 138, 264.31, 426.7, 938.26, 7.3, 'Product B', 'Brand X', 4.6, 312, 14, 0.08, 'Medium', 0.23, 'Green', 'Plastic', '2018-05-12 08:00:29', '2023-02-01 12:15:07', 131, 879, 'Flash Sale', '2021-06-13 12:31:15', '2022-03-13 00:53:35', 'Low', 'Online', 'New Customers', 11816, 'City B', 'State X', 26169, 'City A', 'State Y', 83.04, 'Yes', 'Winter', 'Yes', 2, 'Yes', 'Low', 89, 'Medium', 61),
(4, 32, 'Female', 'Low', 'No', 0, 'No', 'Divorced', 2, 'Master''s', 'Employed', 861348, '2020-08-13 00:43:14', 8447, 'Toys', 2, 547.84, 0.1, 'Credit Card', 'Location A', 13, 'Friday', 42, 8, 178.92, 'Weekly', '2021-12-30 23:48:26', 0.41, 'Location B', 50, 47, 1.78, 15.79, 3, 346.67, 8125.92, 20, 158, 192.93, 689.58, 644.31, 7.31, 'Product A', 'Brand Z', 1.1, 110, 69, 0.09, 'Large', 4.37, 'Blue', 'Wood', '2019-11-15 16:17:29', '2023-02-05 11:46:57', 16, 211, 'Buy One Get One Free', '2021-05-23 05:42:48', '2022-02-06 00:42:30', 'High', 'Social Media', 'Returning Customers', 78604, 'City A', 'State Y', 22667, 'City B', 'State Z', 50.43, 'Yes', 'Winter', 'No', 12, 'No', 'Low', 12, 'Low', 42),
(5, 60, 'Female', 'Low', 'Yes', 7, 'Yes', 'Divorced', 2, 'Bachelor''s', 'Employed', 535835, '2021-07-02 11:59:03', 6025, 'Clothing', 4, 785.29, 0.17, 'Mobile Payment', 'Location C', 17, 'Monday', 37, 3, 214.06, 'Yearly', '2021-11-02 11:48:25', 0.22, 'Location B', 48, 42, 9.38, 240.03, 2, 979.91, 114.32, 83, 263, 497.26, 715.86, 162.86, 1.92, 'Product C', 'Brand X', 3.8, 172, 25, 0.39, 'Small', 1.68, 'Red', 'Metal', '2019-08-27 02:58:19', '2023-10-05 08:13:07', 57, 862, 'Flash Sale', '2021-04-19 04:55:32', '2022-12-04 13:07:09', 'Medium', 'Online', 'New Customers', 17760, 'City B', 'State Z', 87843, 'City C', 'State X', 36.55, 'Yes', 'Summer', 'Yes', 3, 'No', 'Medium', 31, 'Low', 242),
(6, 25, 'Other', 'Medium', 'Yes', 4, 'Yes', 'Divorced', 0, 'Bachelor''s', 'Unemployed', 978720, '2020-12-01 16:31:54', 1883, 'Clothing', 2, 751.17, 0.32, 'Credit Card', 'Location B', 19, 'Saturday', 50, 2, 498.08, 'Weekly', '2021-09-22 18:23:28', 0.09, 'Location C', 3, 6, 5.36, 52.14, 9, 654.76, 3372.17, 52, 324, 903.91, 34.78, 304.16, 4.52, 'Product A', 'Brand Y', 3.3, 678, 74, 0.38, 'Large', 0.26, 'Green', 'Glass', '2019-02-09 22:23:36', '2022-10-31 01:48:25', 89, 171, 'Buy One Get One Free', '2021-06-22 22:55:54', '2022-05-11 04:36:17', 'High', 'Social Media', 'Returning Customers', 54549, 'City D', 'State Z', 72623, 'City D', 'State X', 66.71, 'Yes', 'Summer', 'No', 4, 'Yes', 'Medium', 80, 'High', 147),
(7, 78, 'Male', 'High', 'No', 0, 'No', 'Single', 2, 'Master''s', 'Retired', 24070, '2020-03-14 22:58:48', 7781, 'Toys', 5, 340.07, 0.41, 'Debit Card', 'Location A', 15, 'Thursday', 12, 10, 486.99, 'Monthly', '2021-08-08 21:30:47', 0.0, 'Location B', 40, 84, 3.24, 49.28, 7, 874.15, 1322.64, 58, 76, 911.93, 186.46, 132.03, 4.87, 'Product D', 'Brand Y', 2.4, 434, 20, 0.09, 'Medium', 9.12, 'White', 'Plastic', '2018-12-14 12:35:24', '2023-11-04 17:03:25', 316, 664, 'Buy One Get One Free', '2021-06-07 16:39:20', '2022-11-04 11:10:31', 'High', 'Social Media', 'Returning Customers', 76235, 'City D', 'State X', 87220, 'City B', 'State Z', 65.35, 'No', 'Spring', 'No', 16, 'No', 'Medium', 9, 'High', 191),
(8, 38, 'Other', 'Low', 'Yes', 2, 'No', 'Married', 1, 'Master''s', 'Employed', 752282, '2021-11-17 15:56:04', 8642, 'Groceries', 7, 17.7, 0.42, 'Debit Card', 'Location D', 22, 'Saturday', 3, 9, 188.97, 'Monthly', '2021-12-31 23:40:55', 0.15, 'Location D', 57, 4, 5.48, 11.62, 3, 761.87, 1716.65, 86, 129, 171.27, 805.17, 836.72, 2.76, 'Product B', 'Brand Y', 2.4, 868, 60, 0.26, 'Medium', 0.58, 'Blue', 'Wood', '2018-01-06 22:13:14', '2022-01-24 05:50:56', 360, 733, 'Buy One Get One Free', '2021-01-22 12:56:56', '2022-03-02 03:29:31', 'Low', 'In-store', 'New Customers', 52863, 'City B', 'State Y', 72175, 'City A', 'State Z', 75.0, 'Yes', 'Summer', 'Yes', 1, 'No', 'Medium', 23, 'Medium', 127),
(9, 56, 'Female', 'Low', 'No', 0, 'No', 'Single', 4, 'PhD', 'Self-Employed', 11898, '2020-05-18 08:48:18', 7193, 'Groceries', 7, 458.85, 0.2, 'Mobile Payment', 'Location B', 19, 'Sunday', 6, 10, 95.89, 'Daily', '2021-04-16 23:26:21', 0.38, 'Location D', 61, 88, 2.3, 383.94, 3, 717.51, 1358.62, 88, 270, 827.61, 360.27, 888.73, 4.79, 'Product B', 'Brand Z', 4.4, 392, 45, 0.28, 'Medium', 6.52, 'Blue', 'Wood', '2018-12-25 09:49:50', '2022-10-04 03:00:26', 77, 429, 'Flash Sale', '2021-05-30 14:38:58', '2022-07-12 07:53:21', 'Medium', 'In-store', 'New Customers', 65537, 'City C', 'State Y', 58487, 'City A', 'State X', 88.15, 'Yes', 'Winter', 'No', 0, 'No', 'Medium', 43, 'Medium', 68),
(10, 75, 'Male', 'Medium', 'No', 3, 'No', 'Married', 2, 'High School', 'Self-Employed', 321956, '2020-03-10 18:03:08', 7739, 'Clothing', 4, 612.28, 0.1, 'Credit Card', 'Location C', 19, 'Saturday', 33, 8, 428.36, 'Yearly', '2021-08-17 06:19:23', 0.49, 'Location A', 25, 6, 8.82, 134.85, 3, 642.23, 6757.7, 74, 70, 74.83, 908.07, 547.2, 7.7, 'Product A', 'Brand X', 3.6, 356, 61, 0.03, 'Large', 8.38, 'Red', 'Plastic', '2018-02-27 19:00:28', '2022-02-20 12:19:26', 10, 516, '20% Off', '2021-03-29 15:56:01', '2022-12-31 14:47:35', 'Low', 'In-store', 'Returning Customers', 43331, 'City C', 'State X', 17320, 'City C', 'State Z', 59.66, 'Yes', 'Spring', 'Yes', 0, 'No', 'Medium', 57, 'High', 309),
(11, 36, 'Female', 'Low', 'No', 1, 'No', 'Divorced', 1, 'Bachelor''s', 'Retired', 927692, '2021-10-13 08:07:17', 1804, 'Furniture', 4, 192.98, 0.41, 'Mobile Payment', 'Location D', 15, 'Sunday', 43, 11, 85.82, 'Yearly', '2021-11-13 12:11:26', 0.18, 'Location D', 13, 2, 4.2, 414.24, 1, 490.88, 8484.33, 71, 127, 866.01, 353.94, 131.98, 2.21, 'Product B', 'Brand Y', 3.8, 303, 22, 0.44, 'Small', 8.99, 'Green', 'Plastic', '2018-08-09 08:43:14', '2022-03-12 11:30:26', 359, 257, 'Buy One Get One Free', '2021-06-09 08:29:58', '2022-12-23 10:22:14', 'Low', 'Online', 'New Customers', 11562, 'City C', 'State Z', 44818, 'City D', 'State X', 52.16, 'No', 'Winter', 'Yes', 9, 'No', 'High', 98, 'Medium', 328),
(12, 40, 'Female', 'High', 'No', 2, 'No', 'Single', 0, 'High School', 'Employed', 276103, '2021-01-26 14:31:38', 6986, 'Electronics', 3, 875.65, 0.39, 'Mobile Payment', 'Location A', 19, 'Wednesday', 26, 9, 89.15, 'Daily', '2021-09-11 12:30:17', 0.32, 'Location A', 69, 50, 6.32, 445.87, 4, 10.79, 999.17, 29, 274, 590.86, 66.03, 561.37, 5.25, 'Product B', 'Brand X', 1.4, 88, 15, 0.3, 'Medium', 3.07, 'Blue', 'Glass', '2019-12-02 11:35:43', '2022-12-11 20:03:58', 70, 603, '20% Off', '2021-07-10 06:45:07', '2022-12-02 08:27:29', 'Low', 'Online', 'Returning Customers', 93685, 'City A', 'State X', 94638, 'City B', 'State X', 89.78, 'Yes', 'Fall', 'Yes', 3, 'No', 'High', 62, 'Medium', 230),
(13, 28, 'Other', 'Medium', 'Yes', 7, 'No', 'Single', 2, 'Master''s', 'Unemployed', 643957, '2021-04-01 14:27:15', 568, 'Clothing', 2, 671.26, 0.34, 'Debit Card', 'Location D', 0, 'Tuesday', 33, 6, 45.89, 'Weekly', '2021-05-03 01:51:33', 0.14, 'Location C', 26, 55, 9.58, 141.05, 7, 167.54, 923.13, 65, 390, 661.85, 476.26, 174.23, 7.55, 'Product C', 'Brand Y', 4.2, 141, 47, 0.36, 'Large', 7.57, 'Black', 'Plastic', '2019-07-24 18:30:24', '2023-10-31 08:14:56', 319, 586, 'Flash Sale', '2021-11-11 02:23:25', '2022-08-27 09:11:03', 'Low', 'In-store', 'Returning Customers', 32141, 'City D', 'State Y', 20909, 'City A', 'State Y', 64.35, 'Yes', 'Summer', 'No', 9, 'No', 'Medium', 22, 'High', 242),
(14, 28, 'Male', 'Low', 'No', 6, 'Yes', 'Single', 3, 'Master''s', 'Employed', 207348, '2020-12-08 12:50:49', 1376, 'Clothing', 4, 81.02, 0.5, 'Credit Card', 'Location C', 11, 'Sunday', 36, 6, 286.02, 'Yearly', '2021-01-04 14:49:44', 0.3, 'Location C', 95, 81, 8.49, 235.89, 2, 6.54, 4678.45, 11, 52, 240.58, 908.69, 144.89, 6.25, 'Product B', 'Brand X', 3.8, 501, 40, 0.11, 'Medium', 0.91, 'Black', 'Glass', '2018-06-02 00:12:15', '2022-10-24 23:49:44', 234, 85, '20% Off', '2021-06-07 07:51:49', '2022-12-15 22:22:09', 'High', 'Online', 'New Customers', 80781, 'City C', 'State Y', 32981, 'City C', 'State Y', 37.79, 'Yes', 'Winter', 'No', 16, 'No', 'High', 54, 'Low', 86),
(15, 41, 'Male', 'Medium', 'No', 7, 'No', 'Divorced', 3, 'PhD', 'Employed', 887953, '2021-06-17 09:35:20', 7339, 'Groceries', 3, 815.2, 0.0, 'Credit Card', 'Location D', 1, 'Wednesday', 6, 3, 483.34, 'Daily', '2021-01-11 23:09:33', 0.4, 'Location B', 51, 26, 8.04, 474.91, 1, 670.06, 2768.37, 3, 18, 726.34, 46.8, 869.97, 6.22, 'Product A', 'Brand Z', 2.8, 981, 49, 0.18, 'Large', 0.88, 'Green', 'Plastic', '2018-03-31 01:41:59', '2022-05-10 12:47:26', 307, 215, 'Buy One Get One Free', '2021-07-16 13:25:38', '2022-04-10 15:28:39', 'Medium', 'In-store', 'New Customers', 70478, 'City D', 'State Z', 44274, 'City C', 'State Z', 72.3, 'No', 'Fall', 'Yes', 4, 'Yes', 'High', 35, 'Low', 303),
(16, 70, 'Male', 'Medium', 'No', 9, 'Yes', 'Divorced', 4, 'High School', 'Retired', 950662, '2021-06-08 17:28:08', 1149, 'Clothing', 2, 87.71, 0.27, 'Cash', 'Location D', 7, 'Sunday', 46, 11, 438.19, 'Yearly', '2021-03-15 22:02:13', 0.2, 'Location C', 93, 7, 2.37, 375.92, 6, 46.09, 3992.83, 79, 69, 914.16, 878.53, 310.36, 1.85, 'Product D', 'Brand Y', 1.6, 704, 43, 0.05, 'Medium', 1.49, 'Red', 'Glass', '2018-06-19 14:24:53', '2022-02-12 12:43:22', 133, 661, 'Buy One Get One Free', '2021-07-23 04:19:26', '2022-07-22 14:47:39', 'Low', 'In-store', 'Returning Customers', 46924, 'City A', 'State Z', 77423, 'City C', 'State Y', 33.18, 'Yes', 'Summer', 'Yes', 6, 'No', 'Low', 63, 'High', 257),
(17, 53, 'Female', 'Medium', 'Yes', 9, 'Yes', 'Divorced', 1, 'Bachelor''s', 'Retired', 736294, '2021-06-11 03:32:41', 3009, 'Groceries', 5, 390.82, 0.0, 'Mobile Payment', 'Location A', 12, 'Sunday', 22, 2, 41.16, 'Weekly', '2021-11-09 03:08:19', 0.14, 'Location B', 78, 79, 5.06, 344.59, 0, 972.17, 6936.3, 38, 17, 752.52, 509.73, 533.66, 2.74, 'Product C', 'Brand Z', 1.6, 939, 28, 0.23, 'Small', 0.76, 'Blue', 'Wood', '2019-12-20 23:34:21', '2023-03-19 12:07:32', 120, 769, '20% Off', '2021-05-15 12:02:53', '2022-07-17 00:27:04', 'Medium', 'Online', 'Returning Customers', 40401, 'City D', 'State Z', 10769, 'City B', 'State Z', 25.09, 'Yes', 'Spring', 'Yes', 15, 'No', 'Low', 10, 'Medium', 69),
(18, 57, 'Male', 'Low', 'No', 6, 'No', 'Divorced', 0, 'High School', 'Employed', 619151, '2020-05-28 00:36:24', 7414, 'Groceries', 6, 241.98, 0.18, 'Mobile Payment', 'Location B', 9, 'Monday', 12, 5, 346.51, 'Yearly', '2021-06-16 18:54:43', 0.07, 'Location C', 49, 17, 7.71, 49.8, 3, 991.62, 5689.28, 13, 63, 729.5, 456.12, 317.32, 9.2, 'Product C', 'Brand Y', 3.5, 327, 6, 0.11, 'Small', 4.4, 'Blue', 'Wood', '2019-09-07 19:12:06', '2023-12-08 00:14:04', 330, 179, '20% Off', '2021-07-03 12:24:41', '2022-08-15 19:11:12', 'Medium', 'Online', 'New Customers', 52762, 'City D', 'State X', 17676, 'City C', 'State Z', 76.5, 'Yes', 'Summer', 'No', 0, 'Yes', 'High', 21, 'Medium', 93),
(19, 41, 'Other', 'Medium', 'No', 9, 'Yes', 'Divorced', 0, 'Bachelor''s', 'Employed', 469647, '2021-09-05 05:21:54', 5266, 'Toys', 2, 182.88, 0.04, 'Cash', 'Location D', 13, 'Thursday', 23, 12, 49.85, 'Weekly', '2021-12-05 12:42:18', 0.03, 'Location D', 53, 96, 4.31, 280.97, 0, 60.55, 3654.8, 66, 258, 976.45, 295.19, 413.9, 8.28, 'Product B', 'Brand Y', 3.1, 705, 79, 0.03, 'Large', 2.22, 'Blue', 'Plastic', '2018-08-12 00:04:32', '2023-10-31 23:17:59', 350, 497, 'Buy One Get One Free', '2021-11-19 05:11:51', '2022-11-11 20:29:47', 'High', 'In-store', 'New Customers', 38197, 'City A', 'State X', 94703, 'City B', 'State X', 20.18, 'No', 'Summer', 'No', 3, 'Yes', 'High', 45, 'Medium', 341),
(20, 20, 'Male', 'Low', 'No', 7, 'No', 'Single', 3, 'PhD', 'Unemployed', 104093, '2021-08-11 22:50:13', 3281, 'Furniture', 9, 417.57, 0.14, 'Debit Card', 'Location A', 18, 'Wednesday', 47, 9, 431.04, 'Weekly', '2021-07-29 15:58:29', 0.1, 'Location D', 90, 36, 2.9, 138.55, 5, 567.8, 7551.92, 75, 41, 385.76, 948.55, 426.86, 7.48, 'Product B', 'Brand Z', 2.5, 933, 56, 0.34, 'Large', 4.64, 'Blue', 'Metal', '2019-05-06 15:48:59', '2023-07-07 02:17:40', 349, 263, 'Buy One Get One Free', '2021-06-15 17:39:46', '2022-08-08 14:11:21', 'Medium', 'Online', 'New Customers', 47478, 'City D', 'State Y', 33471, 'City C', 'State Z', 45.83, 'Yes', 'Fall', 'Yes', 8, 'No', 'High', 65, 'Low', 233),
(21, 39, 'Female', 'High', 'Yes', 9, 'Yes', 'Divorced', 0, 'PhD', 'Employed', 768929, '2020-07-04 12:42:16', 2012, 'Furniture', 1, 422.93, 0.31, 'Credit Card', 'Location C', 22, 'Thursday', 21, 8, 312.25, 'Daily', '2021-12-05 04:22:35', 0.32, 'Location D', 26, 76, 3.06, 107.81, 9, 811.28, 9174.37, 23, 478, 242.87, 796.38, 615.03, 5.25, 'Product C', 'Brand Y', 1.9, 78, 90, 0.38, 'Large', 8.13, 'Blue', 'Metal', '2019-11-06 23:13:17', '2022-10-20 15:44:46', 54, 270, 'Flash Sale', '2021-04-10 14:49:38', '2022-08-13 06:20:14', 'Medium', 'Online', 'Returning Customers', 74500, 'City D', 'State Y', 96882, 'City D', 'State Y', 26.03, 'No', 'Summer', 'Yes', 4, 'Yes', 'High', 27, 'High', 185),
(22, 70, 'Male', 'High', 'No', 8, 'No', 'Divorced', 0, 'Bachelor''s', 'Employed', 14037, '2020-02-28 12:33:05', 668, 'Clothing', 4, 542.14, 0.42, 'Cash', 'Location B', 3, 'Saturday', 52, 9, 291.88, 'Weekly', '2021-05-02 04:02:48', 0.13, 'Location D', 3, 38, 4.36, 75.13, 8, 305.77, 533.97, 83, 57, 452.71, 897.34, 861.32, 7.32, 'Product C', 'Brand X', 2.7, 704, 67, 0.3, 'Large', 4.37, 'White', 'Wood', '2018-02-26 11:46:49', '2022-07-15 00:30:04', 218, 960, '20% Off', '2021-08-28 16:02:41', '2022-07-26 07:52:49', 'High', 'In-store', 'New Customers', 69058, 'City C', 'State Z', 29779, 'City D', 'State Y', 2.78, 'No', 'Summer', 'Yes', 5, 'Yes', 'Medium', 76, 'Medium', 192),
(23, 19, 'Other', 'Low', 'No', 1, 'No', 'Divorced', 1, 'High School', 'Unemployed', 191823, '2021-11-08 21:20:37', 8715, 'Toys', 9, 512.97, 0.02, 'Debit Card', 'Location D', 11, 'Sunday', 11, 11, 128.13, 'Yearly', '2021-12-08 12:06:34', 0.27, 'Location A', 30, 99, 5.7, 336.76, 3, 234.8, 8820.87, 61, 273, 984.42, 562.15, 744.39, 4.3, 'Product C', 'Brand X', 4.9, 48, 10, 0.33, 'Small', 2.68, 'Green', 'Plastic', '2018-07-29 16:14:37', '2023-07-14 05:35:27', 150, 462, '20% Off', '2021-07-15 18:15:39', '2022-07-09 06:37:01', 'High', 'Social Media', 'New Customers', 58301, 'City A', 'State Z', 59816, 'City B', 'State Z', 55.73, 'No', 'Fall', 'No', 10, 'Yes', 'High', 43, 'Medium', 260),
(24, 41, 'Male', 'Low', 'Yes', 8, 'No', 'Single', 0, 'High School', 'Retired', 378545, '2020-06-14 04:24:04', 3445, 'Furniture', 9, 211.15, 0.37, 'Cash', 'Location B', 20, 'Tuesday', 12, 2, 403.68, 'Daily', '2021-08-25 11:39:25', 0.06, 'Location C', 32, 36, 7.42, 248.58, 9, 796.04, 5456.91, 66, 372, 218.42, 892.43, 378.52, 1.61, 'Product A', 'Brand Y', 2.4, 585, 17, 0.43, 'Medium', 2.81, 'Black', 'Glass', '2018-08-05 17:57:25', '2022-07-26 17:22:44', 140, 789, 'Flash Sale', '2021-03-31 13:11:27', '2022-08-21 12:02:19', 'Medium', 'Social Media', 'New Customers', 21585, 'City C', 'State Z', 35886, 'City A', 'State Z', 21.57, 'No', 'Winter', 'No', 3, 'Yes', 'Low', 0, 'Medium', 306),
(25, 61, 'Female', 'Medium', 'No', 9, 'Yes', 'Single', 4, 'PhD', 'Unemployed', 470629, '2020-05-25 16:21:01', 3311, 'Electronics', 7, 951.92, 0.43, 'Debit Card', 'Location D', 1, 'Wednesday', 33, 6, 51.8, 'Weekly', '2021-12-14 07:01:56', 0.34, 'Location B', 69, 60, 9.41, 172.2, 2, 947.01, 1568.09, 81, 24, 96.81, 430.51, 794.22, 1.42, 'Product A', 'Brand X', 4.1, 884, 80, 0.47, 'Medium', 7.43, 'White', 'Glass', '2019-03-20 21:07:59', '2022-07-30 21:11:18', 345, 99, 'Buy One Get One Free', '2021-04-19 15:22:21', '2022-05-21 10:13:07', 'High', 'Social Media', 'New Customers', 80677, 'City A', 'State Z', 13509, 'City C', 'State X', 55.63, 'Yes', 'Spring', 'Yes', 15, 'Yes', 'Medium', 50, 'Medium', 278),
(26, 47, 'Male', 'High', 'No', 4, 'Yes', 'Single', 0, 'High School', 'Retired', 974720, '2020-02-08 02:45:45', 414, 'Toys', 2, 687.35, 0.04, 'Mobile Payment', 'Location B', 3, 'Wednesday', 6, 9, 194.16, 'Yearly', '2021-05-19 01:31:16', 0.06, 'Location B', 42, 94, 1.88, 374.84, 3, 79.14, 1639.63, 50, 213, 395.49, 539.79, 381.46, 8.51, 'Product C', 'Brand Z', 3.0, 32, 66, 0.43, 'Medium', 0.88, 'Black', 'Plastic', '2018-10-03 19:03:23', '2022-06-09 13:43:36', 18, 786, '20% Off', '2021-07-22 03:18:10', '2022-05-10 19:11:29', 'Medium', 'In-store', 'Returning Customers', 79310, 'City D', 'State Z', 42779, 'City D', 'State Y', 15.64, 'No', 'Spring', 'No', 6, 'No', 'High', 88, 'Low', 205),
(27, 55, 'Other', 'Low', 'No', 8, 'Yes', 'Married', 3, 'High School', 'Self-Employed', 532425, '2020-08-06 16:52:36', 5367, 'Electronics', 4, 825.54, 0.03, 'Mobile Payment', 'Location A', 12, 'Wednesday', 34, 9, 42.64, 'Weekly', '2021-04-24 14:21:34', 0.07, 'Location C', 58, 17, 6.8, 70.51, 9, 343.02, 292.69, 91, 52, 786.2, 104.57, 628.14, 4.82, 'Product A', 'Brand Y', 4.9, 329, 26, 0.08, 'Large', 1.63, 'Red', 'Wood', '2018-11-04 09:09:44', '2023-03-01 18:35:45', 276, 915, '20% Off', '2021-08-08 08:33:03', '2022-05-24 11:35:10', 'High', 'Social Media', 'New Customers', 63089, 'City A', 'State X', 18030, 'City C', 'State Z', 84.42, 'No', 'Summer', 'Yes', 2, 'No', 'Medium', 16, 'High', 242),
(28, 19, 'Other', 'Low', 'Yes', 0, 'No', 'Married', 4, 'PhD', 'Self-Employed', 302109, '2021-03-06 22:31:28', 2614, 'Groceries', 1, 446.15, 0.48, 'Credit Card', 'Location D', 22, 'Thursday', 15, 8, 181.27, 'Monthly', '2021-06-26 04:42:46', 0.5, 'Location D', 91, 67, 9.27, 17.7, 1, 138.14, 2909.77, 81, 322, 546.48, 168.83, 900.06, 4.68, 'Product C', 'Brand Y', 4.4, 351, 93, 0.29, 'Small', 7.76, 'Blue', 'Metal', '2019-06-30 04:56:40', '2022-04-09 02:59:43', 280, 308, '20% Off', '2021-06-07 12:51:10', '2022-09-07 15:28:25', 'Low', 'Online', 'Returning Customers', 64368, 'City C', 'State Z', 51930, 'City C', 'State Z', 15.51, 'Yes', 'Summer', 'No', 4, 'Yes', 'Low', 27, 'Low', 119),
(29, 77, 'Male', 'Low', 'No', 7, 'No', 'Single', 1, 'Bachelor''s', 'Retired', 577038, '2021-03-27 13:44:19', 4642, 'Clothing', 5, 833.11, 0.32, 'Credit Card', 'Location C', 10, 'Monday', 46, 4, 78.13, 'Daily', '2021-03-10 18:14:41', 0.34, 'Location B', 42, 47, 6.73, 473.87, 8, 96.61, 1459.27, 8, 354, 921.71, 940.9, 214.97, 4.8, 'Product C', 'Brand Y', 2.9, 992, 81, 0.17, 'Large', 6.75, 'Black', 'Glass', '2018-05-27 19:33:06', '2023-05-16 01:43:05', 148, 334, '20% Off', '2021-07-30 18:47:36', '2022-04-23 15:15:10', 'Low', 'Online', 'Returning Customers', 49343, 'City C', 'State Z', 11267, 'City D', 'State X', 85.14, 'Yes', 'Winter', 'No', 3, 'Yes', 'Medium', 68, 'Low', 284),
(30, 38, 'Female', 'Low', 'Yes', 5, 'No', 'Divorced', 2, 'High School', 'Unemployed', 130179, '2021-08-24 16:23:51', 3121, 'Toys', 6, 101.91, 0.2, 'Mobile Payment', 'Location A', 22, 'Monday', 45, 9, 181.81, 'Weekly', '2021-11-04 23:39:10', 0.48, 'Location C', 30, 81, 6.07, 278.66, 1, 579.21, 2767.61, 93, 252, 875.62, 160.62, 587.34, 7.83, 'Product A', 'Brand X', 4.2, 486, 53, 0.48, 'Medium', 3.39, 'Green', 'Wood', '2018-05-24 10:35:11', '2023-01-22 09:39:31', 293, 283, '20% Off', '2021-01-25 18:14:45', '2022-03-01 21:07:49', 'High', 'In-store', 'Returning Customers', 66903, 'City C', 'State Y', 51517, 'City A', 'State Z', 53.04, 'Yes', 'Fall', 'Yes', 0, 'Yes', 'Low', 42, 'Medium', 39),
(31, 50, 'Male', 'Low', 'Yes', 4, 'Yes', 'Married', 4, 'PhD', 'Self-Employed', 914952, '2021-08-17 14:09:33', 2843, 'Toys', 5, 338.22, 0.01, 'Cash', 'Location A', 10, 'Monday', 24, 10, 160.34, 'Monthly', '2021-05-18 05:17:41', 0.06, 'Location B', 8, 54, 1.38, 118.2, 5, 309.29, 3464.48, 23, 448, 892.7, 700.18, 361.75, 9.31, 'Product D', 'Brand X', 4.5, 312, 45, 0.03, 'Large', 5.97, 'Green', 'Wood', '2018-12-20 18:32:16', '2023-12-19 17:14:59', 157, 416, 'Buy One Get One Free', '2021-04-27 15:07:17', '2022-05-09 11:14:20', 'Medium', 'Social Media', 'Returning Customers', 67111, 'City C', 'State Y', 31830, 'City D', 'State Y', 80.29, 'Yes', 'Spring', 'No', 8, 'No', 'Low', 40, 'Low', 173),
(32, 29, 'Other', 'Medium', 'No', 3, 'No', 'Married', 0, 'Bachelor''s', 'Employed', 901113, '2020-11-15 08:56:17', 3338, 'Electronics', 5, 15.89, 0.42, 'Mobile Payment', 'Location D', 17, 'Wednesday', 52, 7, 14.02, 'Daily', '2021-08-05 02:36:32', 0.15, 'Location B', 99, 7, 4.58, 182.56, 4, 360.44, 5059.33, 68, 290, 472.77, 200.52, 860.59, 8.57, 'Product A', 'Brand Y', 1.4, 385, 84, 0.06, 'Large', 4.75, 'White', 'Glass', '2019-03-26 14:34:28', '2022-05-07 17:07:47', 265, 282, 'Flash Sale', '2021-01-22 04:02:24', '2022-06-19 02:26:06', 'Low', 'In-store', 'New Customers', 61623, 'City D', 'State X', 39063, 'City B', 'State Z', 93.03, 'Yes', 'Summer', 'Yes', 16, 'No', 'High', 50, 'Medium', 223),
(33, 75, 'Other', 'High', 'No', 9, 'Yes', 'Single', 0, 'High School', 'Self-Employed', 523222, '2021-12-06 21:43:03', 4854, 'Groceries', 9, 134.44, 0.38, 'Cash', 'Location B', 17, 'Monday', 20, 12, 357.02, 'Weekly', '2021-02-27 18:54:13', 0.41, 'Location D', 48, 61, 3.82, 136.95, 4, 991.22, 6662.93, 75, 431, 726.46, 451.1, 812.88, 4.42, 'Product D', 'Brand Y', 4.3, 838, 13, 0.3, 'Medium', 9.59, 'Green', 'Plastic', '2019-09-13 07:55:07', '2023-03-11 19:06:32', 252, 269, 'Flash Sale', '2021-11-12 05:58:16', '2022-06-10 01:31:59', 'High', 'In-store', 'New Customers', 33297, 'City B', 'State Z', 67879, 'City A', 'State Z', 34.62, 'No', 'Summer', 'Yes', 15, 'No', 'Low', 99, 'Low', 16),
(34, 39, 'Female', 'High', 'Yes', 0, 'Yes', 'Divorced', 0, 'Master''s', 'Unemployed', 530534, '2020-05-08 05:45:31', 8507, 'Furniture', 4, 728.02, 0.02, 'Mobile Payment', 'Location A', 20, 'Friday', 16, 4, 481.38, 'Yearly', '2021-07-06 13:17:09', 0.06, 'Location D', 41, 72, 8.74, 415.71, 6, 323.2, 9816.39, 11, 296, 381.69, 321.45, 493.08, 4.55, 'Product A', 'Brand X', 1.0, 330, 2, 0.22, 'Medium', 6.75, 'Green', 'Plastic', '2019-09-19 10:14:11', '2022-12-02 10:27:26', 28, 407, 'Flash Sale', '2021-06-04 11:16:45', '2022-10-18 02:50:42', 'Medium', 'In-store', 'Returning Customers', 26320, 'City D', 'State X', 73769, 'City B', 'State Y', 90.74, 'No', 'Spring', 'Yes', 7, 'No', 'Low', 91, 'High', 358),
(35, 78, 'Other', 'Low', 'No', 1, 'No', 'Single', 3, 'Bachelor''s', 'Employed', 338878, '2020-04-15 03:15:37', 1067, 'Electronics', 9, 129.03, 0.23, 'Debit Card', 'Location B', 10, 'Tuesday', 38, 11, 411.66, 'Daily', '2021-06-08 16:30:47', 0.04, 'Location B', 84, 37, 2.86, 245.76, 8, 340.0, 4831.51, 55, 98, 597.08, 448.33, 255.5, 3.76, 'Product A', 'Brand X', 3.5, 354, 72, 0.34, 'Medium', 8.85, 'Red', 'Plastic', '2018-01-07 03:47:49', '2023-05-29 07:17:37', 30, 670, '20% Off', '2021-02-25 21:41:42', '2022-10-04 03:39:11', 'Low', 'Online', 'Returning Customers', 94542, 'City A', 'State Y', 27674, 'City D', 'State Z', 32.74, 'No', 'Winter', 'No', 17, 'Yes', 'Low', 7, 'High', 162),
(36, 61, 'Other', 'Low', 'Yes', 0, 'Yes', 'Married', 4, 'Bachelor''s', 'Self-Employed', 431082, '2021-11-24 02:47:47', 8037, 'Furniture', 5, 422.37, 0.33, 'Mobile Payment', 'Location D', 12, 'Sunday', 21, 12, 467.08, 'Weekly', '2021-06-15 08:09:18', 0.14, 'Location B', 68, 80, 3.21, 11.47, 0, 96.78, 7063.64, 23, 189, 87.51, 201.0, 395.98, 6.96, 'Product B', 'Brand X', 3.1, 913, 43, 0.39, 'Medium', 0.99, 'Green', 'Metal', '2018-07-11 19:10:01', '2022-03-11 22:32:34', 23, 711, '20% Off', '2021-04-29 15:26:24', '2022-05-02 20:58:22', 'Low', 'In-store', 'New Customers', 28124, 'City D', 'State X', 13128, 'City D', 'State X', 61.76, 'No', 'Fall', 'No', 19, 'Yes', 'High', 90, 'High', 274),
(37, 42, 'Male', 'Low', 'No', 3, 'Yes', 'Married', 3, 'High School', 'Retired', 134128, '2021-12-16 06:30:28', 3340, 'Groceries', 6, 113.69, 0.42, 'Mobile Payment', 'Location A', 6, 'Wednesday', 50, 3, 389.46, 'Yearly', '2021-03-20 22:05:07', 0.18, 'Location C', 70, 92, 7.36, 415.77, 0, 154.3, 3387.4, 28, 179, 371.2, 28.91, 419.97, 9.83, 'Product D', 'Brand X', 4.5, 31, 48, 0.35, 'Medium', 4.81, 'Red', 'Wood', '2018-02-27 15:56:22', '2022-02-03 04:00:14', 25, 237, '20% Off', '2021-02-17 06:21:54', '2022-04-13 07:36:45', 'Low', 'Online', 'New Customers', 32593, 'City B', 'State Y', 32473, 'City C', 'State Y', 37.56, 'No', 'Summer', 'Yes', 2, 'Yes', 'Low', 79, 'High', 164),
(38, 66, 'Other', 'High', 'No', 0, 'Yes', 'Married', 1, 'PhD', 'Employed', 561919, '2020-12-08 03:47:48', 4404, 'Electronics', 4, 821.95, 0.26, 'Cash', 'Location C', 11, 'Thursday', 39, 2, 254.4, 'Yearly', '2021-06-22 18:16:10', 0.13, 'Location B', 22, 95, 4.02, 197.03, 2, 761.03, 4817.8, 75, 289, 405.26, 659.53, 348.73, 2.14, 'Product B', 'Brand Z', 1.5, 528, 4, 0.25, 'Medium', 6.79, 'Red', 'Plastic', '2019-02-20 17:40:52', '2023-09-07 20:22:20', 121, 906, 'Flash Sale', '2021-04-11 06:51:06', '2022-02-10 15:06:38', 'High', 'Social Media', 'Returning Customers', 55973, 'City B', 'State Z', 62571, 'City D', 'State Z', 8.43, 'No', 'Fall', 'Yes', 11, 'No', 'High', 63, 'Low', 196),
(39, 44, 'Male', 'Medium', 'No', 4, 'Yes', 'Divorced', 2, 'High School', 'Unemployed', 713655, '2021-12-26 01:38:25', 8280, 'Electronics', 5, 685.73, 0.04, 'Cash', 'Location A', 10, 'Thursday', 49, 3, 31.62, 'Monthly', '2021-08-15 16:23:40', 0.11, 'Location B', 97, 77, 8.66, 310.0, 2, 928.32, 5974.24, 71, 370, 318.75, 713.85, 89.07, 9.2, 'Product D', 'Brand X', 3.2, 133, 48, 0.34, 'Large', 2.86, 'Red', 'Wood', '2018-07-03 20:43:56', '2022-11-02 11:57:01', 209, 821, '20% Off', '2021-01-11 04:12:07', '2022-08-21 16:49:33', 'High', 'Social Media', 'Returning Customers', 62306, 'City D', 'State Y', 42707, 'City A', 'State Y', 72.47, 'No', 'Fall', 'Yes', 10, 'No', 'High', 91, 'Medium', 164),
(40, 76, 'Other', 'High', 'Yes', 6, 'No', 'Single', 4, 'Master''s', 'Retired', 687009, '2020-10-09 15:59:46', 7704, 'Clothing', 4, 597.0, 0.03, 'Debit Card', 'Location B', 7, 'Friday', 12, 3, 28.56, 'Daily', '2021-10-31 05:40:56', 0.2, 'Location A', 68, 7, 6.73, 123.55, 3, 261.36, 9021.37, 60, 281, 533.8, 121.39, 333.03, 0.71, 'Product C', 'Brand Z', 4.7, 595, 99, 0.06, 'Small', 6.88, 'Blue', 'Wood', '2019-01-06 00:16:51', '2022-10-08 16:08:43', 84, 805, 'Buy One Get One Free', '2021-10-31 21:43:29', '2022-07-23 22:21:22', 'Medium', 'Social Media', 'New Customers', 26972, 'City C', 'State X', 57351, 'City A', 'State Y', 36.49, 'Yes', 'Spring', 'No', 19, 'Yes', 'Medium', 7, 'Low', 362),
(41, 59, 'Male', 'High', 'No', 2, 'No', 'Married', 2, 'PhD', 'Employed', 140525, '2021-01-30 15:29:06', 8199, 'Electronics', 6, 172.07, 0.4, 'Credit Card', 'Location B', 12, 'Friday', 12, 1, 217.44, 'Yearly', '2021-05-18 07:01:22', 0.11, 'Location B', 47, 91, 6.36, 21.8, 7, 244.95, 9144.04, 36, 321, 40.19, 317.76, 24.52, 5.64, 'Product D', 'Brand X', 3.2, 690, 6, 0.17, 'Large', 2.79, 'Red', 'Metal', '2018-06-29 03:11:43', '2023-10-12 10:23:19', 323, 127, '20% Off', '2021-04-23 18:12:58', '2022-02-03 13:57:01', 'Medium', 'Social Media', 'New Customers', 17351, 'City D', 'State Y', 20121, 'City D', 'State Y', 34.38, 'Yes', 'Spring', 'Yes', 11, 'Yes', 'Medium', 50, 'High', 172),
(42, 45, 'Male', 'High', 'Yes', 4, 'Yes', 'Married', 2, 'Master''s', 'Self-Employed', 882032, '2020-01-09 04:08:07', 1992, 'Groceries', 5, 632.41, 0.09, 'Cash', 'Location D', 8, 'Friday', 34, 11, 324.08, 'Monthly', '2021-02-26 12:36:34', 0.29, 'Location A', 15, 12, 3.78, 78.18, 5, 691.7, 5728.99, 76, 261, 958.42, 551.81, 987.42, 4.21, 'Product A', 'Brand X', 4.3, 932, 77, 0.08, 'Small', 7.53, 'Black', 'Metal', '2019-01-11 20:28:46', '2023-04-16 07:13:00', 364, 635, '20% Off', '2021-08-24 06:48:57', '2022-10-24 09:26:40', 'Low', 'Social Media', 'Returning Customers', 67043, 'City A', 'State X', 64985, 'City C', 'State Y', 87.36, 'Yes', 'Spring', 'No', 4, 'No', 'Medium', 97, 'Low', 216),
(43, 77, 'Other', 'High', 'Yes', 3, 'No', 'Single', 1, 'PhD', 'Self-Employed', 347224, '2020-08-12 15:04:46', 2761, 'Furniture', 7, 52.47, 0.07, 'Debit Card', 'Location D', 11, 'Thursday', 14, 4, 171.04, 'Monthly', '2021-06-13 04:50:34', 0.15, 'Location A', 47, 80, 9.45, 350.34, 8, 107.05, 3526.23, 76, 498, 930.2, 689.46, 388.1, 2.19, 'Product A', 'Brand Y', 4.5, 960, 64, 0.41, 'Large', 8.51, 'White', 'Wood', '2019-10-14 21:37:20', '2023-08-22 06:59:56', 30, 726, 'Flash Sale', '2021-04-02 12:09:21', '2022-07-05 11:10:25', 'Medium', 'Social Media', 'Returning Customers', 62751, 'City D', 'State Y', 24877, 'City A', 'State Z', 91.66, 'Yes', 'Fall', 'No', 9, 'No', 'High', 37, 'Medium', 192),
(44, 33, 'Other', 'Medium', 'Yes', 8, 'Yes', 'Divorced', 3, 'PhD', 'Employed', 788407, '2021-09-19 01:35:46', 2771, 'Furniture', 8, 175.74, 0.3, 'Credit Card', 'Location A', 17, 'Wednesday', 24, 11, 364.96, 'Daily', '2021-04-20 22:03:42', 0.08, 'Location C', 68, 2, 2.91, 185.72, 6, 560.52, 6448.9, 40, 165, 254.38, 619.49, 829.4, 9.24, 'Product C', 'Brand Y', 4.8, 147, 9, 0.16, 'Large', 8.77, 'Blue', 'Metal', '2019-10-09 07:39:21', '2022-05-31 12:52:43', 99, 27, 'Buy One Get One Free', '2021-08-14 09:34:22', '2022-06-18 13:24:44', 'Low', 'In-store', 'Returning Customers', 38995, 'City C', 'State X', 96315, 'City C', 'State Y', 92.02, 'No', 'Winter', 'No', 3, 'Yes', 'Medium', 71, 'Medium', 183),
(45, 32, 'Female', 'High', 'No', 1, 'No', 'Single', 4, 'Master''s', 'Unemployed', 353965, '2021-10-14 11:15:13', 9134, 'Electronics', 4, 67.87, 0.07, 'Mobile Payment', 'Location A', 9, 'Wednesday', 4, 3, 247.3, 'Yearly', '2021-01-18 13:08:25', 0.46, 'Location A', 92, 92, 6.82, 24.32, 8, 525.11, 1723.41, 70, 420, 119.32, 151.2, 415.21, 2.12, 'Product B', 'Brand Y', 4.6, 314, 68, 0.45, 'Medium', 2.46, 'Red', 'Metal', '2019-04-22 06:09:12', '2022-03-29 01:19:13', 171, 687, 'Buy One Get One Free', '2021-02-24 03:55:54', '2022-09-20 10:49:24', 'Low', 'In-store', 'Returning Customers', 66432, 'City B', 'State Y', 61544, 'City B', 'State X', 83.61, 'No', 'Fall', 'Yes', 15, 'Yes', 'Medium', 68, 'Low', 206),
(46, 79, 'Female', 'High', 'Yes', 3, 'No', 'Married', 1, 'Master''s', 'Unemployed', 793727, '2020-03-22 16:40:10', 9560, 'Clothing', 6, 377.62, 0.27, 'Cash', 'Location B', 22, 'Monday', 24, 2, 364.83, 'Daily', '2021-05-04 13:04:12', 0.42, 'Location A', 80, 17, 8.28, 150.71, 8, 113.22, 6292.38, 5, 275, 780.08, 24.77, 138.65, 0.35, 'Product D', 'Brand X', 1.2, 626, 6, 0.28, 'Small', 0.53, 'Green', 'Glass', '2018-05-28 06:29:21', '2023-01-18 19:48:23', 189, 241, 'Flash Sale', '2021-09-04 08:01:14', '2022-12-16 00:17:52', 'Low', 'Online', 'Returning Customers', 49394, 'City C', 'State Z', 85895, 'City C', 'State Y', 10.77, 'No', 'Fall', 'No', 9, 'No', 'Medium', 13, 'Low', 70),
(47, 79, 'Male', 'Low', 'Yes', 5, 'No', 'Married', 0, 'PhD', 'Self-Employed', 638958, '2021-06-26 01:57:58', 8917, 'Furniture', 9, 797.62, 0.24, 'Cash', 'Location D', 3, 'Thursday', 31, 4, 168.61, 'Yearly', '2021-05-29 02:41:16', 0.15, 'Location B', 1, 30, 3.22, 180.9, 9, 581.05, 8230.32, 9, 464, 687.47, 944.38, 987.07, 2.02, 'Product D', 'Brand Y', 1.3, 412, 34, 0.04, 'Small', 1.52, 'Blue', 'Metal', '2019-10-23 12:53:32', '2022-04-24 01:46:09', 142, 502, 'Flash Sale', '2021-11-14 17:45:17', '2022-03-06 15:54:18', 'Low', 'In-store', 'New Customers', 64680, 'City D', 'State X', 80680, 'City A', 'State Y', 47.72, 'Yes', 'Fall', 'No', 11, 'No', 'Medium', 31, 'Medium', 209),
(48, 64, 'Male', 'Low', 'No', 3, 'Yes', 'Single', 0, 'PhD', 'Unemployed', 765484, '2020-07-16 08:00:45', 8087, 'Groceries', 8, 719.79, 0.13, 'Cash', 'Location B', 20, 'Friday', 47, 7, 399.38, 'Weekly', '2021-05-27 21:53:00', 0.13, 'Location A', 19, 50, 9.25, 459.58, 0, 350.27, 8729.63, 59, 196, 646.09, 339.8, 71.69, 6.48, 'Product B', 'Brand Z', 1.5, 928, 95, 0.38, 'Small', 4.46, 'Black', 'Glass', '2019-12-24 23:09:39', '2023-03-21 03:35:15', 234, 877, 'Flash Sale', '2021-04-08 20:52:06', '2022-11-15 05:52:17', 'Low', 'In-store', 'New Customers', 10997, 'City A', 'State X', 53852, 'City C', 'State X', 70.98, 'No', 'Spring', 'No', 13, 'Yes', 'High', 43, 'Low', 229),
(49, 79, 'Other', 'Low', 'No', 9, 'No', 'Married', 0, 'PhD', 'Self-Employed', 56524, '2021-10-15 20:32:41', 6803, 'Groceries', 6, 807.22, 0.46, 'Debit Card', 'Location C', 10, 'Tuesday', 14, 10, 95.48, 'Weekly', '2021-04-05 11:32:25', 0.25, 'Location C', 94, 17, 6.0, 272.65, 0, 979.78, 1558.77, 66, 51, 345.78, 214.71, 544.48, 0.44, 'Product B', 'Brand Z', 3.5, 101, 17, 0.06, 'Small', 1.18, 'White', 'Wood', '2018-09-20 04:21:49', '2022-08-22 01:19:22', 211, 444, '20% Off', '2021-05-01 12:09:56', '2022-12-03 21:08:23', 'Low', 'Social Media', 'Returning Customers', 43560, 'City A', 'State X', 73157, 'City D', 'State Y', 77.18, 'No', 'Spring', 'Yes', 15, 'Yes', 'High', 7, 'Low', 306),
(50, 68, 'Male', 'Medium', 'Yes', 0, 'No', 'Single', 1, 'PhD', 'Employed', 190282, '2021-10-18 12:34:53', 7111, 'Toys', 3, 810.19, 0.11, 'Mobile Payment', 'Location C', 20, 'Sunday', 44, 3, 425.46, 'Daily', '2021-08-19 21:06:45', 0.34, 'Location D', 25, 94, 6.35, 270.64, 7, 277.97, 429.84, 30, 444, 516.4, 228.62, 605.55, 2.13, 'Product A', 'Brand Z', 1.9, 187, 69, 0.1, 'Medium', 2.08, 'Blue', 'Metal', '2018-04-16 01:08:44', '2023-05-11 01:01:12', 180, 60, 'Buy One Get One Free', '2021-02-18 14:08:58', '2022-12-18 07:16:56', 'High', 'In-store', 'New Customers', 71882, 'City B', 'State Y', 57827, 'City C', 'State Z', 13.83, 'Yes', 'Winter', 'Yes', 15, 'No', 'High', 92, 'High', 237),
(51, 61, 'Female', 'Medium', 'Yes', 2, 'No', 'Divorced', 0, 'Master''s', 'Self-Employed', 676826, '2021-08-20 11:07:43', 3603, 'Toys', 4, 646.55, 0.18, 'Debit Card', 'Location A', 6, 'Monday', 25, 7, 80.52, 'Monthly', '2021-02-15 08:14:01', 0.35, 'Location A', 54, 55, 4.23, 454.29, 1, 874.34, 8147.34, 29, 318, 111.29, 831.76, 696.82, 2.49, 'Product D', 'Brand Y', 4.0, 37, 12, 0.22, 'Medium', 7.22, 'Green', 'Glass', '2019-01-11 22:49:41', '2022-03-08 15:45:10', 274, 885, 'Flash Sale', '2021-08-11 13:40:27', '2022-03-04 07:25:54', 'High', 'In-store', 'New Customers', 24662, 'City C', 'State Z', 10303, 'City D', 'State Y', 9.46, 'No', 'Spring', 'Yes', 10, 'Yes', 'High', 10, 'Medium', 300),
(52, 72, 'Male', 'Medium', 'Yes', 8, 'Yes', 'Married', 1, 'Master''s', 'Self-Employed', 70048, '2021-05-09 19:43:19', 8618, 'Electronics', 3, 422.91, 0.06, 'Credit Card', 'Location A', 11, 'Wednesday', 23, 4, 499.91, 'Weekly', '2021-10-08 17:49:04', 0.16, 'Location B', 23, 35, 4.3, 276.41, 3, 541.0, 7953.11, 30, 447, 644.05, 208.02, 833.51, 2.13, 'Product C', 'Brand X', 1.7, 823, 59, 0.2, 'Large', 7.19, 'Red', 'Wood', '2018-11-06 04:59:01', '2022-02-08 23:58:49', 63, 275, 'Flash Sale', '2021-08-30 02:00:13', '2022-01-04 03:56:40', 'High', 'In-store', 'Returning Customers', 90106, 'City B', 'State X', 69563, 'City D', 'State X', 85.41, 'Yes', 'Winter', 'Yes', 11, 'No', 'Medium', 22, 'Low', 203),
(53, 69, 'Male', 'High', 'Yes', 5, 'No', 'Married', 1, 'High School', 'Employed', 906076, '2020-02-03 18:52:19', 8973, 'Furniture', 1, 850.68, 0.15, 'Mobile Payment', 'Location B', 13, 'Sunday', 29, 4, 380.77, 'Yearly', '2021-05-15 20:39:23', 0.21, 'Location A', 7, 79, 1.97, 256.48, 9, 149.25, 566.77, 94, 328, 654.18, 519.78, 772.18, 6.36, 'Product B', 'Brand Y', 4.6, 123, 70, 0.32, 'Small', 0.8, 'Blue', 'Metal', '2018-12-22 07:01:16', '2022-07-09 03:15:11', 35, 567, '20% Off', '2021-06-20 04:01:57', '2022-11-29 10:47:35', 'Low', 'In-store', 'New Customers', 73957, 'City C', 'State Z', 32899, 'City A', 'State Y', 62.2, 'Yes', 'Winter', 'Yes', 0, 'Yes', 'Low', 47, 'High', 81),
(54, 74, 'Male', 'Low', 'No', 9, 'Yes', 'Divorced', 1, 'Bachelor''s', 'Self-Employed', 927481, '2021-03-16 20:46:16', 2834, 'Clothing', 9, 561.83, 0.18, 'Debit Card', 'Location D', 1, 'Saturday', 10, 11, 201.76, 'Weekly', '2021-08-02 12:35:37', 0.46, 'Location A', 98, 10, 2.81, 204.1, 9, 478.46, 1530.61, 6, 396, 929.23, 426.45, 330.11, 4.4, 'Product D', 'Brand Y', 1.6, 77, 38, 0.26, 'Small', 4.7, 'Red', 'Wood', '2018-08-09 05:00:39', '2023-09-27 13:13:43', 334, 943, 'Buy One Get One Free', '2021-11-01 12:50:58', '2022-12-25 12:18:34', 'Medium', 'Social Media', 'Returning Customers', 78757, 'City D', 'State X', 99542, 'City C', 'State Z', 75.94, 'Yes', 'Fall', 'Yes', 18, 'Yes', 'Low', 26, 'Medium', 67),
(55, 20, 'Male', 'High', 'No', 6, 'No', 'Single', 1, 'Bachelor''s', 'Retired', 199602, '2020-07-27 17:05:06', 6664, 'Clothing', 2, 226.54, 0.37, 'Debit Card', 'Location A', 15, 'Tuesday', 11, 8, 22.74, 'Weekly', '2021-07-29 16:58:32', 0.22, 'Location B', 66, 22, 1.66, 431.97, 7, 482.75, 5650.68, 35, 466, 747.64, 15.4, 178.9, 5.05, 'Product D', 'Brand X', 2.4, 639, 98, 0.15, 'Medium', 8.07, 'White', 'Wood', '2019-04-20 11:06:10', '2022-05-03 00:18:00', 99, 154, 'Buy One Get One Free', '2021-05-14 22:58:59', '2022-08-10 19:58:46', 'Medium', 'Online', 'Returning Customers', 55287, 'City C', 'State Y', 77520, 'City C', 'State X', 42.44, 'Yes', 'Winter', 'Yes', 11, 'Yes', 'High', 68, 'Medium', 216),
(56, 54, 'Female', 'Low', 'No', 1, 'Yes', 'Single', 0, 'Bachelor''s', 'Unemployed', 609390, '2021-12-27 02:48:18', 1095, 'Toys', 2, 528.3, 0.22, 'Debit Card', 'Location D', 23, 'Saturday', 46, 5, 210.12, 'Monthly', '2021-11-14 13:30:28', 0.08, 'Location A', 49, 2, 5.71, 411.23, 6, 296.55, 3988.94, 62, 171, 965.81, 210.18, 625.58, 3.66, 'Product A', 'Brand X', 2.5, 909, 18, 0.06, 'Large', 2.99, 'Black', 'Wood', '2019-04-10 15:46:37', '2023-06-12 02:28:32', 112, 809, 'Flash Sale', '2021-11-19 17:41:51', '2022-11-30 03:52:18', 'High', 'In-store', 'Returning Customers', 70894, 'City D', 'State X', 70257, 'City A', 'State X', 90.8, 'Yes', 'Fall', 'No', 10, 'No', 'High', 51, 'High', 141),
(57, 68, 'Other', 'Low', 'Yes', 8, 'No', 'Single', 3, 'High School', 'Retired', 250548, '2021-04-30 09:26:17', 4573, 'Electronics', 6, 520.44, 0.15, 'Credit Card', 'Location B', 3, 'Tuesday', 16, 6, 389.24, 'Yearly', '2021-05-13 09:08:08', 0.3, 'Location B', 49, 10, 5.29, 249.95, 7, 201.32, 7023.52, 10, 317, 914.36, 911.34, 733.02, 4.28, 'Product D', 'Brand Y', 3.3, 592, 88, 0.21, 'Large', 1.0, 'Black', 'Glass', '2018-10-02 12:17:59', '2023-11-26 10:51:52', 216, 155, 'Buy One Get One Free', '2021-07-10 15:33:16', '2022-07-11 22:38:14', 'Low', 'In-store', 'Returning Customers', 10347, 'City D', 'State Z', 16969, 'City B', 'State Z', 16.96, 'Yes', 'Spring', 'No', 10, 'Yes', 'High', 67, 'Medium', 218),
(58, 24, 'Other', 'Low', 'No', 2, 'No', 'Single', 1, 'Master''s', 'Unemployed', 841332, '2020-09-13 19:46:28', 4078, 'Furniture', 6, 293.39, 0.14, 'Cash', 'Location A', 14, 'Thursday', 22, 8, 297.64, 'Yearly', '2021-07-15 04:00:17', 0.27, 'Location A', 8, 1, 3.53, 158.09, 0, 717.16, 8234.11, 75, 67, 488.93, 431.86, 369.92, 9.49, 'Product C', 'Brand Y', 1.3, 187, 24, 0.28, 'Small', 3.86, 'Green', 'Metal', '2018-10-11 23:29:13', '2023-08-01 14:41:53', 9, 301, '20% Off', '2021-10-08 14:54:22', '2022-07-29 03:51:24', 'High', 'Online', 'Returning Customers', 39795, 'City B', 'State Y', 47559, 'City A', 'State Z', 51.38, 'Yes', 'Spring', 'Yes', 13, 'Yes', 'Low', 26, 'High', 148),
(59, 38, 'Male', 'High', 'No', 6, 'No', 'Divorced', 0, 'Bachelor''s', 'Retired', 965251, '2021-06-29 05:37:10', 6108, 'Groceries', 2, 376.96, 0.15, 'Credit Card', 'Location C', 6, 'Thursday', 15, 11, 360.68, 'Weekly', '2021-02-18 05:25:12', 0.31, 'Location A', 56, 6, 2.05, 300.6, 4, 516.38, 7492.81, 74, 258, 742.7, 922.23, 880.43, 9.92, 'Product A', 'Brand Z', 3.3, 395, 42, 0.42, 'Medium', 1.03, 'Red', 'Glass', '2019-08-21 09:37:26', '2022-01-27 16:11:06', 35, 123, 'Buy One Get One Free', '2021-01-31 22:39:00', '2022-08-02 14:53:58', 'Low', 'Online', 'Returning Customers', 87812, 'City A', 'State Z', 85311, 'City A', 'State Z', 16.28, 'Yes', 'Spring', 'No', 3, 'Yes', 'Low', 0, 'High', 171),
(60, 26, 'Female', 'High', 'No', 6, 'No', 'Divorced', 2, 'PhD', 'Self-Employed', 115377, '2020-07-23 23:46:36', 83, 'Clothing', 5, 399.04, 0.34, 'Debit Card', 'Location B', 5, 'Sunday', 15, 6, 475.65, 'Monthly', '2021-08-22 03:37:43', 0.49, 'Location C', 45, 0, 2.76, 62.36, 4, 261.12, 8182.9, 6, 285, 54.96, 980.45, 280.07, 8.56, 'Product D', 'Brand Y', 5.0, 768, 1, 0.03, 'Large', 3.73, 'White', 'Glass', '2019-11-27 05:03:40', '2022-05-18 21:30:59', 196, 631, 'Flash Sale', '2021-10-22 09:57:38', '2022-08-05 00:33:21', 'Medium', 'Online', 'New Customers', 98831, 'City B', 'State Y', 13142, 'City C', 'State Z', 75.38, 'No', 'Fall', 'No', 19, 'Yes', 'Low', 57, 'High', 274),
(61, 56, 'Female', 'Medium', 'No', 3, 'Yes', 'Divorced', 3, 'PhD', 'Employed', 826251, '2021-06-29 15:15:34', 9609, 'Toys', 1, 328.0, 0.44, 'Mobile Payment', 'Location C', 15, 'Saturday', 28, 8, 422.91, 'Weekly', '2021-11-23 17:27:21', 0.25, 'Location A', 82, 92, 1.9, 42.39, 5, 720.97, 7578.38, 43, 92, 275.91, 587.16, 354.48, 7.11, 'Product D', 'Brand X', 2.3, 195, 74, 0.4, 'Large', 4.66, 'Red', 'Plastic', '2018-07-28 04:44:14', '2022-08-23 06:46:35', 6, 632, 'Flash Sale', '2021-07-13 12:54:09', '2022-08-10 17:44:17', 'Medium', 'Social Media', 'Returning Customers', 74012, 'City D', 'State Z', 48851, 'City B', 'State Z', 13.62, 'No', 'Fall', 'Yes', 12, 'No', 'High', 66, 'High', 158),
(62, 35, 'Female', 'High', 'No', 5, 'Yes', 'Divorced', 3, 'PhD', 'Unemployed', 474880, '2021-08-28 04:55:00', 3188, 'Toys', 5, 190.8, 0.22, 'Mobile Payment', 'Location A', 8, 'Wednesday', 26, 10, 223.42, 'Yearly', '2021-08-09 00:41:15', 0.39, 'Location D', 68, 52, 8.92, 418.52, 6, 214.13, 5935.52, 31, 197, 837.37, 178.78, 912.9, 1.51, 'Product C', 'Brand X', 1.6, 490, 78, 0.46, 'Medium', 2.43, 'Red', 'Plastic', '2018-04-16 09:00:38', '2022-02-17 22:29:44', 224, 801, '20% Off', '2021-09-26 20:16:56', '2022-12-19 07:10:07', 'Medium', 'Online', 'New Customers', 49612, 'City B', 'State X', 93785, 'City B', 'State Y', 67.36, 'Yes', 'Summer', 'Yes', 7, 'Yes', 'Medium', 74, 'Medium', 160),
(63, 21, 'Male', 'High', 'Yes', 2, 'No', 'Divorced', 2, 'Bachelor''s', 'Self-Employed', 463311, '2021-04-14 09:05:24', 7581, 'Groceries', 7, 656.4, 0.34, 'Mobile Payment', 'Location C', 21, 'Tuesday', 3, 8, 475.59, 'Yearly', '2021-02-01 18:43:21', 0.25, 'Location D', 24, 98, 7.79, 98.36, 3, 986.82, 8290.39, 21, 269, 356.39, 736.4, 914.65, 7.59, 'Product B', 'Brand Y', 1.2, 753, 54, 0.05, 'Small', 9.17, 'Red', 'Glass', '2019-01-27 22:26:05', '2022-09-25 06:10:07', 233, 207, 'Flash Sale', '2021-07-03 13:28:23', '2022-01-15 17:42:04', 'High', 'In-store', 'New Customers', 59175, 'City D', 'State X', 46261, 'City B', 'State Z', 81.24, 'Yes', 'Spring', 'No', 8, 'Yes', 'Low', 30, 'Medium', 234),
(64, 42, 'Male', 'Medium', 'Yes', 2, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Retired', 762617, '2021-04-25 08:04:47', 921, 'Clothing', 2, 796.37, 0.33, 'Cash', 'Location C', 7, 'Wednesday', 30, 10, 340.58, 'Monthly', '2021-07-08 10:44:31', 0.27, 'Location C', 79, 48, 2.66, 424.97, 2, 830.47, 3950.34, 53, 434, 102.01, 620.17, 896.57, 6.77, 'Product A', 'Brand X', 4.5, 196, 4, 0.05, 'Small', 5.66, 'White', 'Glass', '2019-10-24 08:21:43', '2023-03-12 10:01:43', 276, 66, '20% Off', '2021-12-13 03:47:59', '2022-05-21 05:10:54', 'Medium', 'In-store', 'Returning Customers', 10545, 'City D', 'State Z', 81817, 'City C', 'State Y', 15.21, 'No', 'Fall', 'No', 4, 'Yes', 'Medium', 89, 'Medium', 280),
(65, 77, 'Female', 'Low', 'No', 1, 'No', 'Divorced', 4, 'High School', 'Employed', 950120, '2021-11-26 19:49:02', 7151, 'Groceries', 9, 282.33, 0.28, 'Debit Card', 'Location A', 10, 'Monday', 30, 3, 76.57, 'Daily', '2021-01-08 03:12:29', 0.32, 'Location A', 89, 14, 3.64, 477.54, 0, 403.13, 2347.82, 92, 339, 744.5, 374.31, 419.02, 8.03, 'Product A', 'Brand Y', 1.0, 673, 14, 0.43, 'Medium', 0.32, 'Green', 'Wood', '2019-01-03 18:56:12', '2023-06-05 18:01:16', 326, 388, 'Flash Sale', '2021-11-11 08:57:42', '2022-09-24 19:09:12', 'High', 'In-store', 'Returning Customers', 42205, 'City B', 'State Y', 51473, 'City D', 'State Y', 8.24, 'Yes', 'Summer', 'No', 6, 'Yes', 'Medium', 36, 'Low', 84),
(66, 31, 'Male', 'Low', 'No', 9, 'Yes', 'Married', 4, 'Bachelor''s', 'Unemployed', 698299, '2021-02-02 16:52:49', 6224, 'Groceries', 2, 992.41, 0.03, 'Debit Card', 'Location C', 20, 'Tuesday', 35, 2, 104.12, 'Monthly', '2021-01-23 13:46:58', 0.24, 'Location A', 94, 34, 5.7, 438.15, 5, 916.89, 8007.38, 68, 231, 361.36, 213.21, 324.37, 3.61, 'Product A', 'Brand X', 3.6, 19, 14, 0.09, 'Medium', 9.57, 'Black', 'Wood', '2018-09-01 06:37:20', '2023-09-13 02:08:30', 223, 305, 'Flash Sale', '2021-07-08 12:47:05', '2022-05-18 17:33:53', 'Low', 'Social Media', 'New Customers', 59026, 'City C', 'State Z', 29877, 'City C', 'State Z', 17.04, 'No', 'Fall', 'No', 15, 'No', 'Medium', 84, 'Low', 349),
(67, 67, 'Other', 'High', 'Yes', 7, 'Yes', 'Married', 2, 'PhD', 'Employed', 665356, '2021-01-06 13:38:44', 5134, 'Toys', 5, 885.04, 0.16, 'Cash', 'Location C', 11, 'Friday', 13, 6, 238.32, 'Yearly', '2021-12-20 08:00:19', 0.37, 'Location A', 92, 20, 7.6, 162.58, 8, 693.34, 2245.16, 17, 191, 945.35, 520.58, 717.02, 2.76, 'Product B', 'Brand Z', 3.1, 165, 3, 0.4, 'Small', 4.55, 'White', 'Metal', '2019-02-04 10:47:41', '2022-11-25 00:36:25', 177, 689, 'Flash Sale', '2021-12-31 18:17:24', '2022-06-01 09:36:45', 'High', 'In-store', 'Returning Customers', 63036, 'City C', 'State X', 15186, 'City D', 'State X', 74.2, 'No', 'Spring', 'Yes', 3, 'Yes', 'Medium', 68, 'Low', 56),
(68, 75, 'Other', 'Medium', 'No', 0, 'No', 'Married', 0, 'Bachelor''s', 'Retired', 918300, '2020-06-28 19:20:03', 288, 'Clothing', 1, 714.73, 0.2, 'Debit Card', 'Location B', 5, 'Monday', 6, 6, 296.79, 'Monthly', '2021-01-04 03:59:32', 0.24, 'Location B', 56, 41, 5.75, 354.49, 5, 173.68, 1968.28, 13, 306, 12.95, 525.02, 964.71, 6.3, 'Product D', 'Brand Z', 4.1, 90, 11, 0.17, 'Medium', 1.47, 'Red', 'Plastic', '2018-02-06 11:03:38', '2022-08-06 08:16:23', 335, 52, 'Flash Sale', '2021-08-03 00:01:48', '2022-09-21 13:32:07', 'Medium', 'Social Media', 'New Customers', 60429, 'City C', 'State X', 47637, 'City D', 'State X', 51.71, 'No', 'Spring', 'Yes', 5, 'No', 'Low', 30, 'Medium', 8),
(69, 26, 'Male', 'High', 'Yes', 5, 'No', 'Single', 4, 'High School', 'Retired', 882162, '2020-08-06 07:45:12', 5934, 'Toys', 4, 115.54, 0.44, 'Cash', 'Location B', 13, 'Wednesday', 37, 2, 466.77, 'Yearly', '2021-05-01 15:09:15', 0.47, 'Location A', 6, 44, 5.18, 491.31, 0, 165.13, 2715.76, 38, 147, 831.94, 917.7, 282.62, 4.97, 'Product D', 'Brand Z', 1.5, 755, 17, 0.09, 'Medium', 6.13, 'Green', 'Plastic', '2019-09-03 12:10:10', '2022-04-01 07:54:21', 11, 707, '20% Off', '2021-06-19 21:38:04', '2022-06-24 22:13:15', 'Low', 'Online', 'Returning Customers', 26009, 'City A', 'State X', 73517, 'City B', 'State Y', 30.01, 'Yes', 'Summer', 'No', 0, 'No', 'Medium', 83, 'High', 169),
(70, 43, 'Other', 'Medium', 'No', 7, 'Yes', 'Single', 1, 'Master''s', 'Self-Employed', 618082, '2021-06-06 08:02:33', 5166, 'Groceries', 4, 24.05, 0.4, 'Mobile Payment', 'Location D', 6, 'Tuesday', 13, 8, 402.25, 'Weekly', '2021-04-27 23:25:36', 0.13, 'Location A', 30, 97, 3.2, 414.53, 5, 416.4, 885.22, 2, 384, 90.53, 991.4, 786.11, 3.37, 'Product C', 'Brand Y', 3.5, 630, 56, 0.35, 'Large', 0.76, 'Green', 'Plastic', '2018-04-02 06:09:07', '2023-12-04 16:54:31', 254, 647, 'Flash Sale', '2021-11-23 15:49:55', '2022-12-01 10:28:53', 'High', 'In-store', 'New Customers', 88376, 'City A', 'State Y', 44782, 'City C', 'State X', 91.49, 'No', 'Summer', 'Yes', 14, 'Yes', 'Medium', 98, 'Medium', 224),
(71, 70, 'Other', 'Low', 'Yes', 9, 'Yes', 'Divorced', 0, 'High School', 'Self-Employed', 404135, '2021-07-19 04:42:57', 616, 'Electronics', 5, 418.45, 0.35, 'Credit Card', 'Location A', 8, 'Saturday', 8, 12, 461.58, 'Yearly', '2021-09-03 04:39:26', 0.16, 'Location A', 58, 82, 5.73, 170.94, 3, 60.89, 8398.68, 33, 130, 503.83, 365.71, 361.32, 3.87, 'Product D', 'Brand X', 3.1, 67, 73, 0.26, 'Large', 4.69, 'White', 'Metal', '2019-11-10 16:44:03', '2022-04-16 04:16:38', 67, 568, 'Buy One Get One Free', '2021-02-25 20:15:04', '2022-05-27 14:44:10', 'Low', 'Online', 'Returning Customers', 51383, 'City B', 'State X', 29311, 'City D', 'State Y', 31.11, 'Yes', 'Spring', 'No', 18, 'No', 'High', 71, 'Low', 39),
(72, 19, 'Male', 'High', 'Yes', 0, 'No', 'Married', 2, 'PhD', 'Retired', 808093, '2021-01-04 01:59:07', 7791, 'Groceries', 7, 643.99, 0.07, 'Mobile Payment', 'Location C', 12, 'Friday', 4, 3, 142.44, 'Daily', '2021-06-01 13:33:46', 0.31, 'Location C', 4, 58, 3.7, 54.92, 2, 156.77, 8076.04, 42, 151, 653.5, 793.97, 49.6, 9.44, 'Product C', 'Brand Z', 2.9, 979, 30, 0.22, 'Small', 1.81, 'Red', 'Plastic', '2019-07-03 08:17:45', '2022-07-19 14:09:45', 94, 302, 'Flash Sale', '2021-03-06 10:56:45', '2022-11-03 07:23:37', 'Low', 'Online', 'New Customers', 64436, 'City D', 'State Y', 23632, 'City B', 'State Y', 14.49, 'No', 'Winter', 'No', 1, 'No', 'Medium', 60, 'High', 285),
(73, 37, 'Female', 'Low', 'No', 4, 'Yes', 'Single', 4, 'Bachelor''s', 'Retired', 301633, '2020-08-27 04:13:17', 8727, 'Groceries', 8, 629.13, 0.48, 'Credit Card', 'Location A', 19, 'Monday', 10, 3, 470.47, 'Yearly', '2021-07-26 11:58:59', 0.34, 'Location A', 87, 93, 9.4, 386.44, 5, 570.38, 3604.71, 40, 310, 923.93, 962.81, 114.24, 9.77, 'Product B', 'Brand Z', 4.4, 740, 82, 0.12, 'Medium', 9.56, 'Black', 'Wood', '2019-07-14 21:11:00', '2022-12-19 18:23:27', 203, 251, 'Flash Sale', '2021-02-08 22:54:05', '2022-02-06 07:35:39', 'Medium', 'Social Media', 'Returning Customers', 19184, 'City A', 'State Z', 76892, 'City C', 'State Y', 62.12, 'No', 'Summer', 'Yes', 6, 'No', 'Low', 71, 'Low', 186),
(74, 45, 'Other', 'Medium', 'Yes', 2, 'Yes', 'Single', 4, 'Master''s', 'Self-Employed', 80236, '2021-08-26 20:05:13', 4881, 'Toys', 8, 10.18, 0.06, 'Credit Card', 'Location D', 22, 'Thursday', 7, 3, 199.54, 'Daily', '2021-10-05 19:13:53', 0.31, 'Location A', 48, 41, 3.46, 234.2, 9, 290.48, 1072.21, 33, 216, 97.6, 215.7, 922.89, 1.37, 'Product D', 'Brand Y', 2.3, 771, 27, 0.28, 'Medium', 2.16, 'Green', 'Glass', '2018-04-10 20:04:47', '2023-06-28 23:51:17', 255, 674, 'Flash Sale', '2021-09-02 16:18:33', '2022-02-06 01:50:47', 'Low', 'In-store', 'Returning Customers', 14576, 'City C', 'State X', 52230, 'City D', 'State Z', 31.14, 'Yes', 'Spring', 'Yes', 18, 'Yes', 'Low', 64, 'High', 202),
(75, 64, 'Male', 'High', 'Yes', 3, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Retired', 932583, '2021-08-30 04:36:00', 4186, 'Clothing', 3, 839.66, 0.24, 'Credit Card', 'Location D', 21, 'Saturday', 12, 6, 96.89, 'Daily', '2021-02-13 00:29:05', 0.32, 'Location D', 74, 43, 6.84, 449.3, 8, 693.63, 3574.21, 43, 458, 253.67, 747.01, 325.05, 3.94, 'Product C', 'Brand Z', 4.7, 359, 48, 0.15, 'Small', 9.77, 'Red', 'Plastic', '2019-08-10 23:29:10', '2022-09-28 05:26:41', 264, 54, '20% Off', '2021-06-27 14:07:41', '2022-01-06 10:18:42', 'Low', 'In-store', 'New Customers', 72244, 'City C', 'State Y', 68310, 'City A', 'State X', 68.03, 'No', 'Spring', 'Yes', 17, 'Yes', 'Low', 13, 'Low', 194),
(76, 77, 'Male', 'Low', 'Yes', 5, 'Yes', 'Divorced', 1, 'Bachelor''s', 'Retired', 998223, '2020-12-09 16:32:21', 6054, 'Furniture', 2, 210.56, 0.38, 'Mobile Payment', 'Location C', 10, 'Thursday', 19, 5, 464.58, 'Weekly', '2021-10-09 17:57:51', 0.1, 'Location D', 11, 91, 4.0, 377.48, 4, 301.83, 5243.37, 69, 110, 632.65, 153.98, 465.99, 8.29, 'Product A', 'Brand Y', 4.6, 171, 68, 0.17, 'Large', 8.32, 'White', 'Glass', '2019-02-12 11:48:28', '2022-09-16 15:09:35', 260, 296, 'Buy One Get One Free', '2021-09-09 12:55:43', '2022-11-11 11:04:11', 'Low', 'In-store', 'New Customers', 78941, 'City B', 'State Z', 85269, 'City D', 'State Z', 7.11, 'Yes', 'Fall', 'No', 2, 'No', 'Medium', 34, 'High', 28),
(77, 24, 'Other', 'High', 'No', 8, 'Yes', 'Single', 3, 'Bachelor''s', 'Retired', 780035, '2021-12-16 07:06:15', 1675, 'Toys', 3, 778.71, 0.4, 'Mobile Payment', 'Location A', 1, 'Sunday', 49, 10, 82.73, 'Yearly', '2021-05-22 11:39:40', 0.38, 'Location C', 11, 46, 1.82, 104.47, 3, 11.81, 3047.47, 50, 161, 293.12, 834.96, 151.78, 0.29, 'Product A', 'Brand Z', 4.4, 686, 84, 0.23, 'Small', 3.31, 'White', 'Metal', '2019-08-05 10:54:38', '2023-11-19 04:55:04', 69, 748, '20% Off', '2021-08-19 11:01:34', '2022-12-27 16:03:34', 'High', 'Social Media', 'Returning Customers', 14018, 'City C', 'State X', 84503, 'City B', 'State X', 31.24, 'Yes', 'Winter', 'No', 6, 'Yes', 'High', 77, 'High', 29),
(78, 61, 'Other', 'Medium', 'No', 0, 'Yes', 'Divorced', 4, 'Bachelor''s', 'Employed', 333702, '2021-06-12 12:22:52', 6825, 'Furniture', 7, 204.16, 0.25, 'Mobile Payment', 'Location D', 4, 'Sunday', 50, 9, 276.73, 'Daily', '2021-01-22 18:16:43', 0.16, 'Location B', 5, 78, 4.96, 473.39, 9, 762.56, 1612.8, 21, 208, 553.23, 168.73, 705.63, 4.4, 'Product B', 'Brand Y', 4.8, 128, 17, 0.27, 'Large', 5.51, 'White', 'Wood', '2019-03-22 12:25:47', '2022-07-15 04:18:05', 252, 806, '20% Off', '2021-10-02 03:45:53', '2022-01-25 13:41:54', 'High', 'Online', 'New Customers', 37334, 'City C', 'State X', 40441, 'City B', 'State Y', 71.11, 'Yes', 'Winter', 'Yes', 4, 'No', 'Low', 82, 'High', 167),
(79, 78, 'Female', 'High', 'No', 3, 'Yes', 'Divorced', 3, 'Master''s', 'Retired', 155620, '2021-11-12 08:53:21', 5553, 'Furniture', 5, 875.72, 0.3, 'Credit Card', 'Location C', 5, 'Tuesday', 39, 4, 172.39, 'Yearly', '2021-02-04 12:28:36', 0.34, 'Location D', 33, 32, 7.12, 100.51, 0, 475.51, 7474.38, 56, 38, 550.81, 368.71, 757.45, 5.15, 'Product C', 'Brand Z', 2.2, 527, 44, 0.33, 'Small', 2.38, 'Red', 'Wood', '2019-01-05 07:27:25', '2022-05-05 05:39:08', 349, 354, 'Flash Sale', '2021-09-28 12:50:05', '2022-05-23 07:35:36', 'Medium', 'In-store', 'Returning Customers', 24625, 'City D', 'State X', 99033, 'City B', 'State Z', 29.21, 'No', 'Winter', 'No', 13, 'Yes', 'High', 80, 'Medium', 82),
(80, 25, 'Other', 'High', 'No', 6, 'No', 'Divorced', 1, 'Bachelor''s', 'Retired', 826235, '2021-06-04 01:52:28', 931, 'Groceries', 2, 565.83, 0.11, 'Debit Card', 'Location D', 8, 'Thursday', 29, 4, 184.88, 'Weekly', '2021-06-29 13:30:18', 0.43, 'Location A', 13, 36, 9.23, 493.69, 5, 309.59, 5801.79, 34, 424, 885.0, 444.38, 725.27, 5.99, 'Product B', 'Brand X', 1.5, 364, 75, 0.02, 'Small', 9.38, 'White', 'Metal', '2018-07-04 12:47:25', '2022-05-16 23:54:03', 263, 382, 'Flash Sale', '2021-08-13 19:41:12', '2022-05-02 20:40:34', 'High', 'Social Media', 'Returning Customers', 82567, 'City C', 'State Z', 26935, 'City A', 'State Z', 11.09, 'No', 'Winter', 'Yes', 10, 'No', 'Low', 36, 'Low', 354),
(81, 64, 'Other', 'High', 'No', 1, 'No', 'Married', 1, 'Bachelor''s', 'Self-Employed', 571042, '2021-10-28 00:40:46', 3064, 'Groceries', 2, 641.25, 0.07, 'Debit Card', 'Location B', 20, 'Saturday', 13, 10, 333.91, 'Weekly', '2021-12-09 02:07:05', 0.06, 'Location A', 45, 95, 6.22, 124.72, 7, 537.67, 8942.48, 32, 362, 542.18, 373.29, 60.66, 7.93, 'Product C', 'Brand X', 1.6, 193, 73, 0.36, 'Large', 7.07, 'White', 'Metal', '2019-10-19 03:34:10', '2023-03-01 21:44:00', 75, 209, 'Flash Sale', '2021-08-28 07:27:00', '2022-11-14 06:37:50', 'Low', 'Social Media', 'New Customers', 16272, 'City B', 'State X', 88996, 'City B', 'State Y', 88.54, 'Yes', 'Winter', 'No', 17, 'Yes', 'Medium', 2, 'Low', 290),
(82, 52, 'Other', 'Medium', 'Yes', 4, 'No', 'Married', 2, 'Master''s', 'Self-Employed', 822466, '2020-09-05 04:18:38', 9549, 'Furniture', 3, 700.06, 0.28, 'Credit Card', 'Location B', 16, 'Thursday', 10, 12, 97.24, 'Yearly', '2021-06-05 17:53:59', 0.12, 'Location A', 79, 54, 7.35, 440.34, 2, 18.63, 5823.9, 85, 68, 10.82, 211.16, 728.77, 1.85, 'Product A', 'Brand Y', 1.5, 674, 32, 0.28, 'Small', 2.89, 'Black', 'Wood', '2019-01-25 05:08:37', '2023-08-15 12:41:12', 180, 350, '20% Off', '2021-04-03 20:18:45', '2022-11-04 09:18:26', 'High', 'In-store', 'New Customers', 23663, 'City B', 'State Y', 69226, 'City A', 'State Z', 41.39, 'Yes', 'Spring', 'Yes', 1, 'No', 'Low', 69, 'High', 45),
(83, 31, 'Female', 'High', 'Yes', 1, 'Yes', 'Married', 2, 'High School', 'Unemployed', 571703, '2020-08-02 05:50:42', 856, 'Furniture', 3, 573.09, 0.37, 'Credit Card', 'Location D', 1, 'Wednesday', 41, 1, 405.22, 'Daily', '2021-10-01 11:07:47', 0.41, 'Location C', 93, 99, 3.01, 455.47, 6, 790.01, 3963.3, 85, 221, 351.62, 325.65, 407.82, 7.46, 'Product A', 'Brand Z', 3.1, 287, 81, 0.12, 'Medium', 3.57, 'Green', 'Plastic', '2019-05-06 08:33:06', '2023-01-06 00:05:02', 232, 459, 'Buy One Get One Free', '2021-10-04 22:29:25', '2022-05-30 07:13:01', 'High', 'Online', 'New Customers', 41100, 'City C', 'State Y', 14455, 'City B', 'State X', 65.3, 'Yes', 'Winter', 'No', 18, 'No', 'Medium', 58, 'Medium', 162),
(84, 34, 'Male', 'Medium', 'Yes', 0, 'Yes', 'Divorced', 2, 'PhD', 'Retired', 148376, '2020-03-21 15:30:10', 8854, 'Toys', 1, 416.13, 0.33, 'Mobile Payment', 'Location D', 15, 'Thursday', 20, 12, 445.33, 'Daily', '2021-07-14 17:19:59', 0.22, 'Location C', 48, 6, 9.21, 168.46, 7, 822.33, 8222.31, 16, 129, 629.88, 954.26, 129.99, 3.76, 'Product B', 'Brand Y', 1.8, 775, 50, 0.0, 'Medium', 5.25, 'Blue', 'Plastic', '2018-06-09 05:21:04', '2023-01-21 09:09:52', 264, 994, 'Buy One Get One Free', '2021-10-27 19:54:28', '2022-06-16 14:01:40', 'Medium', 'Social Media', 'Returning Customers', 47355, 'City A', 'State X', 98290, 'City A', 'State X', 97.08, 'Yes', 'Spring', 'Yes', 9, 'Yes', 'Medium', 45, 'High', 246),
(85, 53, 'Other', 'Low', 'No', 6, 'Yes', 'Single', 0, 'PhD', 'Employed', 479531, '2021-05-08 05:00:07', 7035, 'Furniture', 2, 839.22, 0.46, 'Cash', 'Location D', 21, 'Thursday', 29, 5, 46.52, 'Yearly', '2021-06-20 06:04:02', 0.34, 'Location D', 45, 62, 2.3, 311.58, 9, 142.25, 6246.35, 41, 361, 497.56, 675.3, 271.65, 3.97, 'Product D', 'Brand Z', 3.0, 113, 20, 0.46, 'Small', 8.42, 'Red', 'Glass', '2018-02-14 15:40:27', '2022-03-07 10:32:34', 250, 480, 'Buy One Get One Free', '2021-08-13 05:34:22', '2022-06-19 18:16:28', 'High', 'Online', 'Returning Customers', 86461, 'City B', 'State Z', 73566, 'City A', 'State Z', 33.1, 'Yes', 'Summer', 'No', 12, 'Yes', 'Low', 30, 'Low', 133),
(86, 67, 'Male', 'Low', 'No', 8, 'No', 'Married', 4, 'High School', 'Employed', 131341, '2021-04-13 00:56:59', 6919, 'Furniture', 2, 859.96, 0.04, 'Mobile Payment', 'Location B', 13, 'Wednesday', 24, 8, 236.3, 'Yearly', '2021-05-15 12:04:08', 0.37, 'Location C', 96, 13, 2.3, 216.45, 2, 544.72, 3408.86, 30, 140, 446.4, 435.66, 989.05, 1.81, 'Product B', 'Brand Z', 1.7, 811, 85, 0.1, 'Large', 1.07, 'Red', 'Wood', '2019-07-20 04:49:21', '2022-03-07 18:17:30', 353, 618, 'Buy One Get One Free', '2021-09-12 09:35:57', '2022-05-15 05:12:14', 'Low', 'Online', 'New Customers', 94018, 'City B', 'State Z', 76538, 'City B', 'State Z', 62.72, 'No', 'Spring', 'No', 17, 'Yes', 'Medium', 89, 'High', 123),
(87, 57, 'Other', 'Medium', 'Yes', 4, 'Yes', 'Married', 3, 'Bachelor''s', 'Unemployed', 904530, '2021-06-17 22:44:26', 2216, 'Electronics', 8, 28.36, 0.06, 'Cash', 'Location B', 11, 'Sunday', 7, 9, 74.04, 'Daily', '2021-05-24 23:07:58', 0.41, 'Location D', 82, 35, 1.51, 380.17, 7, 65.06, 1606.21, 1, 51, 663.24, 541.91, 302.57, 5.03, 'Product C', 'Brand Y', 1.3, 293, 79, 0.33, 'Large', 3.37, 'White', 'Metal', '2018-07-26 19:32:23', '2023-10-13 10:08:13', 242, 342, 'Buy One Get One Free', '2021-11-01 10:54:19', '2022-08-02 08:41:49', 'Low', 'Online', 'Returning Customers', 45889, 'City C', 'State Y', 12977, 'City C', 'State X', 29.08, 'Yes', 'Spring', 'No', 16, 'No', 'Medium', 94, 'Low', 37),
(88, 21, 'Male', 'Low', 'Yes', 7, 'Yes', 'Single', 4, 'Bachelor''s', 'Self-Employed', 80068, '2020-06-07 19:01:31', 5306, 'Groceries', 3, 276.04, 0.41, 'Cash', 'Location C', 5, 'Sunday', 46, 2, 55.09, 'Weekly', '2021-04-15 00:53:06', 0.02, 'Location C', 58, 34, 8.28, 389.79, 6, 329.09, 8955.67, 12, 453, 850.42, 939.01, 448.77, 7.03, 'Product B', 'Brand Y', 1.9, 849, 0, 0.13, 'Large', 4.04, 'Green', 'Plastic', '2019-08-20 02:16:28', '2022-12-06 00:36:42', 203, 769, 'Flash Sale', '2021-01-11 04:05:29', '2022-12-11 05:04:33', 'Medium', 'Social Media', 'Returning Customers', 61913, 'City A', 'State Y', 69918, 'City C', 'State X', 57.7, 'Yes', 'Spring', 'No', 8, 'Yes', 'Low', 38, 'Medium', 35),
(89, 19, 'Female', 'High', 'Yes', 8, 'Yes', 'Single', 4, 'High School', 'Self-Employed', 498405, '2020-11-21 12:04:39', 9299, 'Electronics', 8, 853.54, 0.07, 'Debit Card', 'Location D', 18, 'Tuesday', 24, 4, 370.98, 'Daily', '2021-08-14 03:51:00', 0.36, 'Location D', 8, 56, 7.08, 269.73, 9, 388.29, 5316.15, 33, 23, 392.83, 911.97, 757.75, 6.13, 'Product D', 'Brand Y', 1.6, 968, 15, 0.15, 'Large', 8.0, 'Green', 'Wood', '2018-04-25 13:05:57', '2023-09-07 02:59:53', 302, 278, '20% Off', '2021-10-01 03:48:02', '2022-02-23 18:55:48', 'High', 'Social Media', 'New Customers', 30431, 'City C', 'State X', 26283, 'City C', 'State Z', 39.32, 'Yes', 'Summer', 'Yes', 1, 'No', 'Low', 33, 'High', 208),
(90, 79, 'Male', 'Low', 'No', 1, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Employed', 254168, '2020-05-22 16:14:20', 3249, 'Electronics', 3, 908.65, 0.09, 'Credit Card', 'Location D', 2, 'Sunday', 25, 10, 367.02, 'Monthly', '2021-12-14 06:31:04', 0.37, 'Location A', 67, 8, 6.41, 421.87, 8, 203.94, 988.43, 95, 441, 641.31, 442.01, 422.85, 9.28, 'Product B', 'Brand Y', 4.7, 336, 24, 0.07, 'Medium', 2.4, 'White', 'Glass', '2019-01-04 14:45:50', '2023-02-21 02:11:22', 110, 241, '20% Off', '2021-04-07 17:44:09', '2022-04-10 08:45:34', 'Low', 'Social Media', 'Returning Customers', 73620, 'City C', 'State Y', 93181, 'City C', 'State X', 47.93, 'No', 'Spring', 'No', 14, 'Yes', 'High', 53, 'Medium', 308),
(91, 23, 'Female', 'High', 'Yes', 0, 'No', 'Single', 3, 'PhD', 'Employed', 100172, '2021-03-03 17:58:29', 5253, 'Groceries', 1, 80.12, 0.12, 'Credit Card', 'Location A', 2, 'Tuesday', 32, 2, 288.56, 'Weekly', '2021-01-02 17:08:54', 0.13, 'Location C', 89, 41, 1.69, 443.7, 6, 725.87, 8509.58, 25, 137, 570.04, 945.92, 624.89, 9.99, 'Product D', 'Brand Y', 2.3, 748, 70, 0.04, 'Large', 6.58, 'Blue', 'Metal', '2019-06-06 22:40:05', '2023-06-14 01:45:46', 199, 432, '20% Off', '2021-08-31 19:17:54', '2022-07-28 20:32:13', 'High', 'In-store', 'Returning Customers', 41040, 'City C', 'State Y', 62434, 'City A', 'State Y', 40.63, 'No', 'Winter', 'No', 12, 'No', 'Medium', 16, 'Low', 187),
(92, 71, 'Other', 'High', 'Yes', 9, 'Yes', 'Married', 4, 'Master''s', 'Employed', 795563, '2020-02-21 21:15:33', 8534, 'Toys', 8, 607.74, 0.5, 'Debit Card', 'Location B', 5, 'Saturday', 17, 11, 92.3, 'Daily', '2021-11-14 01:19:16', 0.2, 'Location C', 26, 27, 5.49, 12.18, 5, 263.35, 1340.42, 98, 86, 601.94, 838.67, 229.8, 0.98, 'Product B', 'Brand X', 2.1, 541, 5, 0.12, 'Medium', 0.8, 'Red', 'Glass', '2018-09-10 09:41:15', '2022-07-10 20:02:31', 36, 543, 'Buy One Get One Free', '2021-12-08 23:17:56', '2022-09-09 13:54:22', 'Medium', 'Social Media', 'New Customers', 56439, 'City D', 'State Z', 28273, 'City D', 'State Z', 21.45, 'No', 'Spring', 'Yes', 14, 'No', 'Medium', 49, 'Medium', 271),
(93, 59, 'Other', 'High', 'No', 2, 'Yes', 'Single', 4, 'High School', 'Self-Employed', 575073, '2020-01-12 17:54:32', 642, 'Electronics', 2, 314.24, 0.06, 'Cash', 'Location D', 21, 'Tuesday', 35, 5, 341.85, 'Monthly', '2021-10-24 00:48:02', 0.27, 'Location C', 78, 52, 5.97, 155.55, 7, 975.35, 725.25, 50, 23, 430.98, 606.65, 277.74, 4.18, 'Product A', 'Brand Z', 1.9, 429, 48, 0.09, 'Small', 4.31, 'Red', 'Plastic', '2019-05-24 14:38:31', '2023-05-15 22:15:34', 114, 684, 'Buy One Get One Free', '2021-02-08 15:45:36', '2022-08-19 02:33:11', 'Low', 'Social Media', 'New Customers', 36460, 'City A', 'State Z', 45715, 'City A', 'State Z', 93.3, 'No', 'Fall', 'Yes', 11, 'No', 'Low', 94, 'Medium', 25),
(94, 21, 'Male', 'Medium', 'Yes', 2, 'No', 'Single', 4, 'Bachelor''s', 'Employed', 122864, '2021-05-07 12:22:46', 3653, 'Furniture', 8, 972.47, 0.5, 'Debit Card', 'Location A', 6, 'Saturday', 43, 7, 23.0, 'Daily', '2021-05-05 14:07:27', 0.19, 'Location C', 93, 97, 7.2, 98.67, 5, 161.17, 658.01, 18, 451, 919.56, 556.18, 914.67, 7.59, 'Product D', 'Brand Y', 4.9, 750, 10, 0.33, 'Large', 3.29, 'Blue', 'Plastic', '2018-04-17 16:11:48', '2023-04-12 14:43:03', 310, 806, '20% Off', '2021-11-17 05:03:23', '2022-07-16 04:48:07', 'High', 'Social Media', 'Returning Customers', 98097, 'City C', 'State X', 26310, 'City D', 'State Z', 28.36, 'Yes', 'Fall', 'Yes', 5, 'Yes', 'High', 42, 'Medium', 344),
(95, 71, 'Female', 'High', 'Yes', 2, 'Yes', 'Single', 2, 'High School', 'Retired', 325497, '2020-01-29 14:56:06', 460, 'Electronics', 1, 679.18, 0.16, 'Debit Card', 'Location A', 13, 'Wednesday', 48, 6, 408.03, 'Daily', '2021-03-19 23:36:04', 0.1, 'Location A', 24, 2, 3.78, 50.83, 5, 995.3, 3570.18, 77, 445, 714.11, 497.85, 405.9, 3.45, 'Product C', 'Brand Z', 2.0, 65, 75, 0.4, 'Medium', 2.25, 'Green', 'Wood', '2018-07-11 11:37:58', '2023-01-11 12:57:57', 347, 134, 'Buy One Get One Free', '2021-06-16 09:43:36', '2022-09-24 13:32:50', 'Medium', 'Online', 'New Customers', 39789, 'City C', 'State X', 88008, 'City C', 'State X', 19.31, 'No', 'Fall', 'Yes', 4, 'Yes', 'Medium', 9, 'Low', 128),
(96, 46, 'Other', 'High', 'No', 1, 'Yes', 'Married', 1, 'Bachelor''s', 'Unemployed', 648235, '2020-10-01 20:41:37', 9847, 'Clothing', 6, 622.24, 0.27, 'Mobile Payment', 'Location D', 14, 'Thursday', 51, 9, 465.92, 'Monthly', '2021-05-21 06:37:42', 0.39, 'Location B', 96, 63, 6.41, 91.86, 3, 212.35, 507.56, 59, 358, 159.95, 579.52, 85.4, 2.15, 'Product B', 'Brand Y', 1.9, 205, 19, 0.38, 'Medium', 3.57, 'Green', 'Metal', '2019-09-22 14:58:45', '2023-03-02 11:40:00', 73, 273, '20% Off', '2021-07-04 01:28:42', '2022-11-09 17:55:53', 'High', 'In-store', 'Returning Customers', 95833, 'City B', 'State X', 16756, 'City D', 'State X', 30.69, 'Yes', 'Summer', 'No', 6, 'Yes', 'High', 38, 'Low', 106),
(97, 35, 'Other', 'Low', 'Yes', 2, 'Yes', 'Divorced', 0, 'PhD', 'Unemployed', 920111, '2021-04-01 08:15:19', 9870, 'Furniture', 3, 573.26, 0.33, 'Debit Card', 'Location A', 16, 'Tuesday', 15, 2, 241.06, 'Daily', '2021-07-11 23:27:24', 0.05, 'Location D', 88, 86, 3.27, 458.35, 7, 605.88, 8145.16, 85, 110, 773.35, 188.79, 671.4, 0.57, 'Product C', 'Brand X', 3.4, 808, 21, 0.49, 'Medium', 9.7, 'Black', 'Metal', '2019-04-24 10:47:27', '2023-01-24 18:48:58', 151, 344, '20% Off', '2021-04-12 00:07:48', '2022-12-18 02:38:10', 'High', 'In-store', 'New Customers', 92325, 'City A', 'State Y', 69766, 'City A', 'State Z', 10.69, 'No', 'Spring', 'Yes', 11, 'No', 'Medium', 54, 'Medium', 224),
(98, 43, 'Other', 'Medium', 'No', 4, 'No', 'Married', 1, 'Bachelor''s', 'Employed', 635301, '2021-03-06 06:35:40', 8929, 'Clothing', 2, 518.11, 0.11, 'Debit Card', 'Location C', 1, 'Thursday', 2, 3, 387.76, 'Yearly', '2021-08-28 22:44:17', 0.48, 'Location D', 80, 23, 2.0, 106.4, 6, 753.63, 4684.05, 97, 333, 943.21, 722.18, 364.49, 1.59, 'Product A', 'Brand Y', 3.7, 123, 67, 0.12, 'Small', 6.93, 'Green', 'Glass', '2018-08-08 11:24:58', '2022-11-02 13:56:37', 119, 139, 'Buy One Get One Free', '2021-03-24 09:49:00', '2022-07-07 07:34:22', 'Low', 'In-store', 'Returning Customers', 76043, 'City A', 'State Y', 52770, 'City B', 'State Z', 39.29, 'No', 'Spring', 'No', 10, 'No', 'Medium', 54, 'Low', 84),
(99, 61, 'Male', 'Low', 'Yes', 9, 'No', 'Married', 1, 'Master''s', 'Self-Employed', 237697, '2021-07-12 12:31:43', 9862, 'Groceries', 3, 463.11, 0.49, 'Debit Card', 'Location D', 22, 'Wednesday', 35, 9, 293.04, 'Weekly', '2021-02-27 09:31:34', 0.05, 'Location B', 55, 79, 3.81, 472.3, 7, 705.46, 8526.04, 93, 288, 71.79, 345.1, 24.0, 9.19, 'Product B', 'Brand X', 1.7, 214, 6, 0.39, 'Small', 7.73, 'White', 'Wood', '2018-08-27 02:36:10', '2023-07-18 11:17:57', 256, 733, '20% Off', '2021-11-04 02:16:28', '2022-12-14 01:28:38', 'High', 'In-store', 'Returning Customers', 34440, 'City B', 'State Z', 57429, 'City B', 'State Z', 14.92, 'No', 'Winter', 'No', 5, 'Yes', 'High', 17, 'Medium', 218),
(100, 51, 'Male', 'Low', 'Yes', 4, 'Yes', 'Married', 1, 'High School', 'Unemployed', 958485, '2021-04-22 18:40:10', 2213, 'Toys', 4, 570.42, 0.27, 'Cash', 'Location A', 4, 'Friday', 17, 6, 323.1, 'Weekly', '2021-12-02 07:30:26', 0.45, 'Location B', 57, 20, 2.9, 334.71, 6, 637.6, 7314.21, 65, 198, 736.78, 400.8, 778.55, 5.87, 'Product B', 'Brand Y', 1.4, 332, 68, 0.22, 'Small', 1.38, 'White', 'Metal', '2019-01-04 09:40:43', '2023-04-21 18:13:36', 143, 189, 'Buy One Get One Free', '2021-02-14 04:10:44', '2022-10-04 11:53:46', 'High', 'Social Media', 'Returning Customers', 40643, 'City A', 'State X', 22296, 'City C', 'State Y', 47.14, 'No', 'Winter', 'No', 13, 'No', 'Low', 81, 'Low', 55),
(101, 27, 'Female', 'Medium', 'Yes', 8, 'Yes', 'Single', 2, 'PhD', 'Unemployed', 46889, '2020-04-16 17:56:31', 8141, 'Clothing', 8, 963.53, 0.36, 'Cash', 'Location B', 5, 'Wednesday', 49, 10, 72.19, 'Daily', '2021-05-20 06:48:00', 0.28, 'Location A', 16, 69, 3.15, 170.41, 2, 433.61, 5220.63, 44, 413, 129.77, 618.15, 67.95, 8.92, 'Product C', 'Brand Z', 3.2, 603, 40, 0.29, 'Medium', 1.61, 'Blue', 'Plastic', '2019-02-25 16:16:04', '2022-06-16 17:34:32', 22, 94, 'Flash Sale', '2021-06-25 13:55:34', '2022-02-19 10:30:20', 'Low', 'Social Media', 'New Customers', 25576, 'City A', 'State Y', 58941, 'City C', 'State X', 46.42, 'Yes', 'Spring', 'No', 18, 'No', 'High', 63, 'High', 250),
(102, 79, 'Other', 'Medium', 'No', 1, 'No', 'Married', 2, 'PhD', 'Unemployed', 904765, '2020-01-03 19:38:44', 8947, 'Groceries', 8, 350.12, 0.24, 'Credit Card', 'Location C', 6, 'Wednesday', 51, 6, 344.39, 'Weekly', '2021-09-10 15:04:19', 0.07, 'Location B', 18, 86, 7.79, 495.39, 1, 196.19, 5346.65, 57, 431, 724.87, 29.9, 234.18, 8.62, 'Product B', 'Brand Y', 3.4, 751, 32, 0.08, 'Large', 0.35, 'Black', 'Metal', '2018-10-26 04:09:41', '2023-04-15 14:22:59', 362, 347, 'Flash Sale', '2021-05-09 14:04:57', '2022-07-10 11:38:39', 'High', 'Social Media', 'Returning Customers', 82395, 'City A', 'State X', 23739, 'City B', 'State X', 89.41, 'No', 'Spring', 'No', 3, 'Yes', 'Medium', 55, 'Medium', 26),
(103, 53, 'Male', 'High', 'Yes', 1, 'No', 'Divorced', 1, 'Bachelor''s', 'Retired', 994029, '2020-12-24 22:22:40', 5859, 'Furniture', 2, 163.01, 0.43, 'Mobile Payment', 'Location B', 21, 'Thursday', 43, 2, 304.19, 'Weekly', '2021-03-31 06:43:48', 0.19, 'Location C', 92, 48, 9.93, 123.69, 0, 758.92, 2641.15, 3, 273, 88.83, 737.59, 772.25, 1.7, 'Product B', 'Brand Z', 1.7, 837, 40, 0.28, 'Large', 8.61, 'Black', 'Metal', '2019-05-11 09:53:33', '2023-04-23 09:34:40', 236, 603, 'Flash Sale', '2021-11-19 08:35:28', '2022-11-02 09:00:58', 'Low', 'Online', 'New Customers', 53988, 'City D', 'State Y', 82286, 'City B', 'State Y', 3.99, 'No', 'Summer', 'Yes', 17, 'Yes', 'Low', 6, 'Low', 152),
(104, 31, 'Other', 'High', 'No', 2, 'Yes', 'Married', 1, 'PhD', 'Employed', 629684, '2021-03-29 13:34:48', 735, 'Furniture', 8, 859.73, 0.39, 'Credit Card', 'Location A', 19, 'Thursday', 8, 12, 91.87, 'Monthly', '2021-01-18 21:59:54', 0.12, 'Location A', 79, 6, 3.42, 85.13, 7, 697.98, 6897.4, 90, 104, 617.47, 822.19, 311.26, 8.89, 'Product D', 'Brand X', 3.6, 177, 32, 0.45, 'Large', 0.41, 'Blue', 'Glass', '2018-06-16 22:23:46', '2022-11-09 02:14:33', 232, 712, 'Buy One Get One Free', '2021-12-01 08:03:20', '2022-09-08 06:28:03', 'High', 'Social Media', 'Returning Customers', 17557, 'City B', 'State Z', 90086, 'City A', 'State Z', 4.43, 'Yes', 'Winter', 'Yes', 19, 'Yes', 'Low', 79, 'Low', 307),
(105, 48, 'Other', 'Low', 'Yes', 6, 'No', 'Single', 2, 'Bachelor''s', 'Employed', 30566, '2021-02-21 12:16:19', 881, 'Electronics', 4, 725.8, 0.27, 'Mobile Payment', 'Location A', 8, 'Friday', 52, 4, 104.31, 'Weekly', '2021-08-27 19:07:34', 0.48, 'Location B', 61, 2, 6.68, 430.8, 2, 197.95, 1209.72, 25, 289, 860.92, 653.91, 883.63, 7.24, 'Product B', 'Brand Y', 2.5, 15, 41, 0.41, 'Small', 0.51, 'Green', 'Wood', '2019-10-02 22:29:30', '2023-01-10 15:56:01', 86, 973, 'Flash Sale', '2021-11-18 02:34:32', '2022-05-29 16:56:50', 'Medium', 'Social Media', 'Returning Customers', 40037, 'City A', 'State X', 70663, 'City A', 'State Z', 37.5, 'No', 'Fall', 'No', 0, 'No', 'Low', 29, 'Low', 37),
(106, 65, 'Female', 'High', 'Yes', 7, 'No', 'Single', 2, 'Bachelor''s', 'Self-Employed', 488920, '2020-12-26 23:00:55', 1044, 'Groceries', 9, 505.65, 0.45, 'Cash', 'Location C', 0, 'Wednesday', 25, 8, 370.01, 'Daily', '2021-12-23 09:33:11', 0.13, 'Location D', 32, 33, 9.4, 180.49, 1, 387.66, 636.84, 35, 394, 575.9, 362.26, 660.04, 2.84, 'Product C', 'Brand X', 4.6, 558, 91, 0.27, 'Medium', 0.24, 'Green', 'Glass', '2018-09-16 21:54:31', '2022-11-24 09:50:40', 167, 568, '20% Off', '2021-12-13 12:27:39', '2022-08-23 12:56:42', 'Medium', 'Online', 'New Customers', 54445, 'City D', 'State X', 55937, 'City B', 'State Y', 13.1, 'Yes', 'Winter', 'No', 11, 'Yes', 'High', 78, 'Low', 77),
(107, 32, 'Other', 'Low', 'No', 1, 'Yes', 'Married', 0, 'Master''s', 'Self-Employed', 518140, '2021-09-08 10:26:19', 6049, 'Clothing', 2, 100.26, 0.12, 'Mobile Payment', 'Location B', 17, 'Sunday', 30, 11, 427.68, 'Daily', '2021-03-05 15:20:07', 0.01, 'Location A', 12, 5, 6.52, 243.63, 4, 120.95, 6155.07, 17, 441, 556.7, 173.05, 281.61, 4.6, 'Product A', 'Brand Y', 5.0, 839, 84, 0.22, 'Large', 5.51, 'White', 'Glass', '2018-07-02 20:56:33', '2022-11-14 02:03:19', 313, 757, '20% Off', '2021-10-10 10:56:08', '2022-07-12 22:52:18', 'Medium', 'Online', 'New Customers', 41707, 'City C', 'State Z', 18996, 'City D', 'State Y', 90.82, 'No', 'Spring', 'Yes', 8, 'No', 'Medium', 63, 'High', 25),
(108, 25, 'Male', 'Low', 'Yes', 8, 'No', 'Married', 1, 'Bachelor''s', 'Employed', 176994, '2021-07-18 16:32:55', 3833, 'Groceries', 9, 384.25, 0.34, 'Cash', 'Location D', 21, 'Monday', 43, 7, 47.73, 'Daily', '2021-02-08 07:40:26', 0.48, 'Location D', 27, 29, 7.21, 312.06, 0, 757.69, 6153.09, 57, 306, 848.3, 454.06, 619.46, 1.02, 'Product A', 'Brand Z', 4.3, 88, 74, 0.1, 'Small', 2.09, 'Black', 'Plastic', '2018-05-10 23:03:29', '2023-11-28 18:40:35', 1, 193, 'Flash Sale', '2021-05-28 06:37:08', '2022-05-18 10:16:32', 'Medium', 'Social Media', 'New Customers', 59599, 'City B', 'State Y', 14545, 'City A', 'State Z', 87.48, 'Yes', 'Fall', 'No', 5, 'No', 'Medium', 97, 'High', 5),
(109, 31, 'Other', 'High', 'No', 0, 'Yes', 'Married', 3, 'Bachelor''s', 'Employed', 309031, '2021-05-25 09:36:46', 5806, 'Groceries', 9, 427.34, 0.15, 'Cash', 'Location C', 13, 'Thursday', 5, 4, 374.45, 'Weekly', '2021-01-03 21:27:40', 0.49, 'Location A', 55, 20, 6.97, 459.13, 8, 195.16, 5661.27, 69, 420, 129.45, 136.63, 97.31, 6.02, 'Product C', 'Brand Y', 3.7, 610, 61, 0.44, 'Large', 9.23, 'Red', 'Wood', '2019-11-09 05:55:35', '2022-11-13 06:40:12', 77, 8, '20% Off', '2021-02-25 14:32:05', '2022-12-01 09:28:20', 'Medium', 'Online', 'Returning Customers', 57747, 'City B', 'State Y', 55019, 'City D', 'State X', 89.62, 'No', 'Winter', 'Yes', 15, 'No', 'Medium', 61, 'Low', 141),
(110, 40, 'Female', 'Low', 'No', 4, 'Yes', 'Divorced', 1, 'High School', 'Retired', 841820, '2021-02-17 03:58:22', 2457, 'Electronics', 1, 663.36, 0.45, 'Cash', 'Location A', 5, 'Monday', 19, 10, 204.44, 'Monthly', '2021-01-04 12:29:52', 0.3, 'Location D', 41, 43, 2.93, 30.8, 8, 798.11, 4805.93, 98, 28, 925.99, 792.93, 126.7, 8.11, 'Product A', 'Brand Y', 2.6, 588, 91, 0.32, 'Medium', 0.86, 'White', 'Metal', '2018-07-05 08:09:22', '2022-11-17 16:33:10', 86, 345, 'Buy One Get One Free', '2021-08-30 02:16:18', '2022-12-02 00:42:59', 'Low', 'Online', 'Returning Customers', 86630, 'City C', 'State X', 13533, 'City D', 'State Z', 44.31, 'No', 'Fall', 'No', 8, 'Yes', 'Medium', 3, 'High', 323),
(111, 77, 'Male', 'Low', 'No', 5, 'Yes', 'Divorced', 1, 'PhD', 'Unemployed', 247684, '2021-10-16 19:50:55', 7291, 'Clothing', 7, 392.31, 0.29, 'Mobile Payment', 'Location C', 2, 'Thursday', 13, 8, 372.06, 'Yearly', '2021-02-07 20:52:27', 0.21, 'Location A', 6, 96, 3.8, 228.68, 8, 512.33, 5237.66, 14, 62, 863.06, 82.34, 17.91, 9.99, 'Product C', 'Brand Z', 3.3, 490, 62, 0.29, 'Large', 2.67, 'Black', 'Wood', '2018-09-21 21:19:07', '2022-06-27 07:25:17', 232, 191, '20% Off', '2021-12-16 18:49:09', '2022-03-22 19:45:09', 'Low', 'Social Media', 'New Customers', 72249, 'City A', 'State X', 87890, 'City C', 'State Z', 32.49, 'No', 'Spring', 'No', 3, 'No', 'Low', 98, 'Low', 192),
(112, 74, 'Female', 'Medium', 'No', 8, 'Yes', 'Single', 1, 'Bachelor''s', 'Unemployed', 390867, '2021-09-09 20:54:42', 8010, 'Electronics', 6, 299.7, 0.28, 'Cash', 'Location B', 12, 'Thursday', 45, 3, 124.73, 'Daily', '2021-05-14 21:31:34', 0.21, 'Location B', 48, 41, 4.87, 22.81, 1, 307.87, 4604.31, 42, 6, 201.97, 761.45, 729.74, 5.86, 'Product C', 'Brand X', 4.5, 523, 91, 0.33, 'Large', 2.13, 'Red', 'Wood', '2019-04-01 07:15:13', '2023-11-25 11:31:12', 7, 94, '20% Off', '2021-03-19 07:09:05', '2022-09-25 02:18:52', 'Low', 'Social Media', 'Returning Customers', 84392, 'City C', 'State X', 76595, 'City D', 'State Z', 50.71, 'Yes', 'Spring', 'No', 11, 'No', 'High', 79, 'Medium', 355),
(113, 79, 'Male', 'Low', 'No', 8, 'No', 'Single', 0, 'Bachelor''s', 'Self-Employed', 271255, '2021-09-25 21:15:47', 6486, 'Toys', 9, 409.93, 0.1, 'Mobile Payment', 'Location C', 18, 'Tuesday', 13, 6, 212.24, 'Monthly', '2021-11-07 18:07:57', 0.08, 'Location D', 67, 74, 5.33, 311.97, 7, 919.43, 7110.64, 48, 451, 236.95, 621.96, 967.07, 0.57, 'Product A', 'Brand X', 3.0, 202, 27, 0.17, 'Small', 0.69, 'Blue', 'Metal', '2018-02-05 20:27:44', '2023-02-09 01:43:21', 158, 500, 'Flash Sale', '2021-01-02 14:22:10', '2022-01-17 15:25:33', 'Low', 'Social Media', 'Returning Customers', 39294, 'City A', 'State Y', 40442, 'City C', 'State Z', 17.35, 'No', 'Winter', 'No', 18, 'Yes', 'Medium', 80, 'Medium', 90),
(114, 57, 'Other', 'High', 'No', 4, 'Yes', 'Divorced', 0, 'Bachelor''s', 'Retired', 990418, '2020-12-08 06:16:39', 2593, 'Toys', 9, 100.86, 0.49, 'Cash', 'Location B', 20, 'Sunday', 35, 5, 254.34, 'Daily', '2021-08-15 20:56:56', 0.09, 'Location D', 59, 2, 7.94, 65.54, 6, 576.69, 1243.18, 69, 43, 965.99, 353.58, 86.9, 5.44, 'Product D', 'Brand Z', 2.7, 762, 74, 0.38, 'Large', 1.02, 'Green', 'Metal', '2018-11-30 14:20:56', '2023-09-17 00:03:58', 160, 138, '20% Off', '2021-07-03 22:29:00', '2022-03-12 08:20:43', 'Low', 'In-store', 'Returning Customers', 90808, 'City D', 'State X', 40106, 'City A', 'State X', 77.57, 'No', 'Fall', 'No', 4, 'No', 'High', 15, 'Low', 205),
(115, 38, 'Other', 'Medium', 'Yes', 0, 'No', 'Married', 1, 'Bachelor''s', 'Employed', 732408, '2020-02-02 15:03:17', 7307, 'Toys', 7, 62.47, 0.44, 'Mobile Payment', 'Location A', 4, 'Sunday', 33, 1, 129.88, 'Weekly', '2021-08-29 04:23:32', 0.08, 'Location C', 9, 72, 4.94, 161.25, 9, 342.56, 7283.92, 27, 211, 63.41, 890.47, 929.77, 3.55, 'Product D', 'Brand Z', 1.9, 355, 45, 0.02, 'Medium', 3.56, 'Green', 'Wood', '2019-01-02 22:21:40', '2023-02-10 22:47:23', 199, 725, '20% Off', '2021-02-19 15:37:00', '2022-07-17 14:30:58', 'Low', 'Social Media', 'New Customers', 46654, 'City A', 'State Z', 25824, 'City B', 'State Y', 71.38, 'Yes', 'Winter', 'No', 11, 'Yes', 'Medium', 34, 'High', 241),
(116, 33, 'Female', 'Low', 'No', 7, 'No', 'Married', 2, 'High School', 'Employed', 203021, '2020-10-27 23:27:57', 4103, 'Electronics', 4, 718.62, 0.1, 'Credit Card', 'Location B', 6, 'Friday', 30, 6, 180.34, 'Monthly', '2021-06-16 05:37:36', 0.19, 'Location A', 2, 41, 7.19, 267.38, 9, 828.47, 1721.44, 77, 23, 192.73, 65.38, 304.94, 6.14, 'Product C', 'Brand Y', 3.0, 596, 90, 0.45, 'Large', 7.44, 'Red', 'Wood', '2019-10-15 05:40:16', '2022-07-29 04:01:14', 270, 265, 'Flash Sale', '2021-02-21 10:49:08', '2022-08-25 16:34:38', 'Low', 'Social Media', 'New Customers', 90881, 'City B', 'State Z', 71067, 'City D', 'State Z', 39.55, 'No', 'Fall', 'No', 11, 'No', 'High', 69, 'Low', 182),
(117, 62, 'Other', 'High', 'Yes', 0, 'Yes', 'Single', 4, 'Master''s', 'Employed', 180229, '2021-05-31 09:42:16', 7077, 'Groceries', 8, 589.1, 0.29, 'Mobile Payment', 'Location D', 18, 'Wednesday', 10, 10, 16.79, 'Monthly', '2021-11-05 21:49:40', 0.35, 'Location B', 22, 6, 7.5, 473.89, 7, 674.84, 174.13, 80, 391, 352.14, 963.74, 310.08, 3.43, 'Product A', 'Brand Z', 3.3, 502, 84, 0.2, 'Small', 9.95, 'Blue', 'Wood', '2018-10-05 09:11:35', '2022-04-06 07:49:49', 112, 29, '20% Off', '2021-10-16 09:55:44', '2022-01-30 15:52:20', 'Low', 'Social Media', 'New Customers', 51370, 'City C', 'State Z', 92097, 'City A', 'State X', 68.7, 'Yes', 'Spring', 'Yes', 11, 'Yes', 'Low', 11, 'High', 276),
(118, 35, 'Male', 'Medium', 'Yes', 0, 'Yes', 'Single', 0, 'Master''s', 'Unemployed', 475371, '2020-10-20 07:10:31', 3767, 'Furniture', 5, 237.01, 0.22, 'Cash', 'Location C', 17, 'Friday', 31, 11, 101.29, 'Monthly', '2021-03-14 12:06:22', 0.28, 'Location B', 2, 5, 1.22, 256.83, 0, 151.99, 4229.67, 37, 289, 101.26, 278.8, 909.9, 7.5, 'Product A', 'Brand Y', 3.8, 700, 67, 0.06, 'Small', 6.96, 'Green', 'Glass', '2018-11-30 10:54:27', '2023-05-15 00:45:08', 137, 329, 'Flash Sale', '2021-07-27 06:43:43', '2022-05-15 03:03:52', 'Low', 'In-store', 'New Customers', 76247, 'City C', 'State Y', 84175, 'City C', 'State Z', 43.13, 'Yes', 'Winter', 'Yes', 1, 'Yes', 'Medium', 13, 'Medium', 116),
(119, 64, 'Other', 'Medium', 'Yes', 2, 'No', 'Married', 2, 'High School', 'Employed', 435937, '2020-10-09 21:17:47', 258, 'Toys', 4, 272.0, 0.23, 'Debit Card', 'Location A', 11, 'Thursday', 4, 10, 434.91, 'Yearly', '2021-01-30 07:03:38', 0.11, 'Location C', 69, 13, 4.21, 374.98, 1, 880.66, 3894.32, 38, 333, 472.79, 191.1, 496.81, 0.47, 'Product A', 'Brand Z', 3.2, 205, 95, 0.03, 'Medium', 2.13, 'Black', 'Metal', '2019-04-22 10:30:03', '2022-10-21 10:46:51', 137, 473, '20% Off', '2021-03-14 04:23:50', '2022-05-01 06:52:40', 'High', 'In-store', 'Returning Customers', 37177, 'City D', 'State Y', 29308, 'City D', 'State Z', 70.72, 'Yes', 'Winter', 'No', 6, 'Yes', 'High', 45, 'Medium', 267),
(120, 70, 'Male', 'Medium', 'Yes', 6, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Employed', 979242, '2021-08-04 10:51:20', 5052, 'Groceries', 9, 590.66, 0.07, 'Cash', 'Location A', 22, 'Friday', 34, 8, 275.99, 'Monthly', '2021-02-13 08:02:41', 0.41, 'Location A', 55, 70, 9.13, 284.12, 7, 143.68, 7388.3, 81, 38, 842.43, 35.31, 389.3, 4.87, 'Product D', 'Brand X', 1.9, 103, 87, 0.33, 'Medium', 3.8, 'Red', 'Plastic', '2019-07-08 13:14:45', '2022-10-29 22:08:51', 250, 859, 'Buy One Get One Free', '2021-05-11 22:34:16', '2022-09-16 02:21:20', 'Medium', 'In-store', 'Returning Customers', 69001, 'City B', 'State X', 33308, 'City C', 'State Y', 54.57, 'Yes', 'Spring', 'Yes', 1, 'No', 'Medium', 10, 'High', 339),
(121, 41, 'Other', 'High', 'No', 0, 'No', 'Single', 2, 'Bachelor''s', 'Unemployed', 25795, '2020-08-26 06:32:20', 6295, 'Clothing', 7, 672.36, 0.37, 'Mobile Payment', 'Location D', 4, 'Wednesday', 51, 11, 225.58, 'Daily', '2021-08-26 22:21:00', 0.2, 'Location B', 29, 23, 5.62, 79.04, 1, 609.16, 4997.96, 86, 159, 790.88, 17.99, 983.73, 3.21, 'Product B', 'Brand X', 3.7, 820, 23, 0.31, 'Small', 4.02, 'Blue', 'Plastic', '2019-10-02 01:53:46', '2023-03-30 14:35:48', 150, 989, 'Flash Sale', '2021-04-17 03:22:47', '2022-10-07 20:36:57', 'Low', 'Online', 'Returning Customers', 23240, 'City D', 'State X', 28691, 'City D', 'State Y', 46.91, 'No', 'Spring', 'No', 16, 'No', 'Low', 99, 'Low', 84),
(122, 43, 'Female', 'Medium', 'No', 4, 'Yes', 'Divorced', 4, 'High School', 'Employed', 853979, '2021-10-15 03:58:48', 7392, 'Toys', 9, 178.54, 0.24, 'Mobile Payment', 'Location B', 17, 'Thursday', 39, 9, 336.88, 'Weekly', '2021-09-30 19:05:12', 0.5, 'Location D', 28, 40, 3.8, 410.01, 9, 308.62, 9705.93, 63, 12, 374.87, 673.08, 258.98, 5.03, 'Product D', 'Brand X', 1.3, 13, 5, 0.5, 'Small', 2.26, 'Black', 'Plastic', '2019-08-08 17:44:20', '2022-08-04 20:08:35', 154, 776, 'Flash Sale', '2021-04-11 03:34:48', '2022-08-31 23:34:12', 'High', 'In-store', 'Returning Customers', 97988, 'City C', 'State Z', 70884, 'City A', 'State Y', 95.51, 'Yes', 'Winter', 'No', 7, 'No', 'Medium', 90, 'Low', 6),
(123, 42, 'Male', 'High', 'Yes', 7, 'Yes', 'Single', 1, 'High School', 'Employed', 897417, '2021-04-02 02:04:02', 5392, 'Clothing', 2, 305.23, 0.05, 'Credit Card', 'Location B', 19, 'Sunday', 43, 12, 165.95, 'Weekly', '2021-01-15 16:44:35', 0.4, 'Location A', 43, 3, 8.21, 142.25, 9, 968.85, 2626.98, 60, 227, 76.28, 148.85, 814.59, 6.2, 'Product D', 'Brand Y', 3.3, 928, 78, 0.43, 'Small', 8.09, 'Black', 'Plastic', '2018-08-29 10:18:02', '2022-11-04 10:27:38', 276, 718, 'Buy One Get One Free', '2021-02-21 14:28:55', '2022-06-28 18:36:10', 'Low', 'Online', 'Returning Customers', 55966, 'City B', 'State Y', 17373, 'City C', 'State Y', 68.91, 'No', 'Fall', 'Yes', 12, 'No', 'Low', 35, 'Low', 15),
(124, 77, 'Male', 'Low', 'No', 5, 'No', 'Married', 2, 'Master''s', 'Employed', 328716, '2021-10-30 21:40:28', 7113, 'Toys', 5, 173.8, 0.25, 'Mobile Payment', 'Location A', 16, 'Thursday', 48, 8, 221.89, 'Monthly', '2021-08-03 03:14:26', 0.03, 'Location D', 19, 86, 4.63, 415.94, 3, 689.52, 360.57, 54, 476, 653.37, 588.08, 156.22, 5.68, 'Product A', 'Brand X', 3.2, 649, 40, 0.26, 'Medium', 3.56, 'White', 'Glass', '2018-06-21 21:58:32', '2023-10-16 13:59:11', 59, 187, '20% Off', '2021-05-09 15:43:19', '2022-01-27 20:17:29', 'High', 'Online', 'New Customers', 80279, 'City C', 'State Z', 13435, 'City A', 'State Z', 91.25, 'No', 'Spring', 'No', 12, 'Yes', 'Medium', 90, 'Medium', 159),
(125, 77, 'Other', 'Low', 'Yes', 5, 'No', 'Married', 2, 'High School', 'Employed', 67538, '2020-07-08 21:15:40', 8757, 'Groceries', 2, 573.35, 0.39, 'Cash', 'Location B', 21, 'Wednesday', 22, 1, 337.99, 'Monthly', '2021-12-13 05:28:39', 0.15, 'Location C', 59, 90, 8.3, 458.78, 6, 834.84, 2062.32, 7, 354, 435.64, 601.37, 680.03, 3.07, 'Product B', 'Brand Y', 1.7, 474, 6, 0.19, 'Small', 7.88, 'Green', 'Metal', '2018-05-12 03:58:44', '2023-08-18 17:38:42', 360, 748, 'Buy One Get One Free', '2021-02-07 09:03:22', '2022-10-09 22:49:55', 'High', 'Online', 'New Customers', 61138, 'City A', 'State X', 45418, 'City A', 'State X', 54.06, 'No', 'Spring', 'Yes', 6, 'No', 'Medium', 21, 'Low', 349),
(126, 77, 'Other', 'High', 'No', 8, 'No', 'Married', 0, 'Master''s', 'Retired', 83949, '2021-02-11 23:34:50', 7061, 'Furniture', 6, 272.17, 0.41, 'Credit Card', 'Location A', 15, 'Saturday', 1, 7, 467.85, 'Weekly', '2021-09-05 12:08:26', 0.34, 'Location A', 92, 42, 4.93, 147.66, 0, 435.26, 6712.84, 9, 482, 618.32, 288.67, 889.26, 3.95, 'Product D', 'Brand Z', 4.4, 679, 83, 0.18, 'Large', 6.02, 'Red', 'Glass', '2018-09-07 07:10:55', '2023-01-06 08:10:33', 359, 837, 'Buy One Get One Free', '2021-07-30 15:24:44', '2022-11-22 22:22:09', 'High', 'In-store', 'New Customers', 66719, 'City A', 'State X', 90077, 'City C', 'State Z', 71.44, 'No', 'Summer', 'Yes', 12, 'No', 'Low', 88, 'Low', 168),
(127, 62, 'Male', 'Low', 'No', 3, 'No', 'Divorced', 3, 'High School', 'Retired', 572637, '2021-05-30 07:10:36', 8348, 'Toys', 5, 915.09, 0.0, 'Credit Card', 'Location C', 9, 'Tuesday', 49, 6, 51.27, 'Daily', '2021-11-05 01:19:51', 0.17, 'Location B', 58, 39, 2.09, 232.54, 7, 914.31, 8498.19, 77, 498, 21.74, 784.92, 40.56, 3.19, 'Product B', 'Brand Z', 4.3, 253, 54, 0.02, 'Medium', 9.4, 'Black', 'Metal', '2018-08-23 00:56:23', '2023-06-19 08:30:42', 110, 419, 'Flash Sale', '2021-09-17 03:09:04', '2022-09-22 20:31:28', 'Medium', 'Social Media', 'New Customers', 15736, 'City D', 'State Z', 35522, 'City C', 'State X', 21.98, 'Yes', 'Winter', 'No', 8, 'Yes', 'Medium', 33, 'Medium', 228),
(128, 58, 'Male', 'Low', 'Yes', 8, 'No', 'Single', 4, 'Bachelor''s', 'Employed', 237227, '2021-02-11 19:18:34', 2900, 'Clothing', 8, 816.23, 0.41, 'Mobile Payment', 'Location C', 18, 'Thursday', 5, 9, 497.0, 'Monthly', '2021-05-27 23:54:31', 0.07, 'Location A', 51, 43, 5.79, 443.52, 4, 470.67, 7941.47, 6, 27, 468.33, 734.23, 944.65, 8.78, 'Product D', 'Brand Y', 4.5, 223, 65, 0.42, 'Medium', 6.02, 'Blue', 'Glass', '2019-10-30 08:37:32', '2023-04-23 09:13:09', 242, 296, 'Buy One Get One Free', '2021-07-31 23:33:26', '2022-08-19 19:55:01', 'Low', 'Social Media', 'New Customers', 95408, 'City D', 'State Y', 27097, 'City A', 'State Z', 77.98, 'Yes', 'Winter', 'No', 9, 'Yes', 'Medium', 36, 'High', 306),
(129, 46, 'Female', 'High', 'Yes', 9, 'No', 'Married', 2, 'Bachelor''s', 'Unemployed', 759134, '2021-12-13 03:34:30', 8378, 'Clothing', 3, 569.78, 0.04, 'Debit Card', 'Location D', 6, 'Thursday', 33, 6, 223.03, 'Yearly', '2021-02-26 16:22:27', 0.36, 'Location A', 66, 46, 1.15, 365.9, 2, 63.88, 3875.14, 68, 481, 772.09, 474.49, 716.44, 2.32, 'Product C', 'Brand Y', 4.7, 203, 60, 0.18, 'Medium', 4.52, 'Blue', 'Plastic', '2018-06-28 15:10:09', '2023-06-15 00:51:37', 52, 258, 'Flash Sale', '2021-04-19 15:15:12', '2022-09-27 23:55:46', 'Medium', 'Social Media', 'New Customers', 35890, 'City A', 'State Y', 32784, 'City B', 'State Y', 84.81, 'Yes', 'Spring', 'Yes', 6, 'Yes', 'Medium', 77, 'High', 131),
(130, 32, 'Male', 'Low', 'No', 5, 'No', 'Single', 3, 'Master''s', 'Retired', 726061, '2021-08-10 13:15:02', 2913, 'Toys', 9, 632.12, 0.11, 'Mobile Payment', 'Location B', 15, 'Friday', 45, 1, 462.51, 'Daily', '2021-03-09 18:43:51', 0.0, 'Location B', 53, 92, 5.68, 66.68, 2, 130.09, 149.47, 37, 101, 143.16, 676.38, 224.27, 9.74, 'Product D', 'Brand X', 2.8, 122, 11, 0.2, 'Small', 6.08, 'Green', 'Wood', '2019-02-04 18:57:38', '2023-10-07 18:15:05', 319, 100, '20% Off', '2021-09-06 05:40:56', '2022-11-08 14:33:14', 'Low', 'Social Media', 'Returning Customers', 19124, 'City B', 'State X', 71661, 'City C', 'State Y', 4.13, 'No', 'Winter', 'No', 12, 'Yes', 'Medium', 72, 'High', 60),
(131, 62, 'Other', 'High', 'Yes', 2, 'No', 'Single', 2, 'Master''s', 'Unemployed', 834742, '2020-04-24 22:53:08', 8768, 'Clothing', 3, 800.59, 0.38, 'Debit Card', 'Location A', 1, 'Tuesday', 42, 3, 498.54, 'Yearly', '2021-02-07 03:42:53', 0.19, 'Location D', 27, 30, 2.57, 468.85, 9, 137.23, 9076.38, 94, 339, 632.1, 178.01, 543.87, 7.57, 'Product B', 'Brand X', 4.3, 469, 86, 0.28, 'Large', 4.1, 'Black', 'Glass', '2018-12-05 00:50:50', '2022-06-03 12:44:42', 312, 745, 'Buy One Get One Free', '2021-03-17 16:08:44', '2022-04-01 19:43:05', 'High', 'Social Media', 'Returning Customers', 49009, 'City A', 'State Z', 91892, 'City C', 'State Y', 80.4, 'No', 'Winter', 'No', 8, 'Yes', 'Low', 17, 'High', 178),
(132, 18, 'Female', 'Medium', 'No', 8, 'Yes', 'Married', 3, 'Master''s', 'Self-Employed', 367249, '2021-12-15 05:13:20', 2574, 'Groceries', 4, 709.52, 0.33, 'Cash', 'Location B', 13, 'Saturday', 11, 3, 172.31, 'Yearly', '2021-06-08 12:40:39', 0.0, 'Location C', 85, 78, 6.07, 367.16, 7, 551.31, 2443.46, 76, 43, 477.95, 729.62, 898.39, 5.58, 'Product D', 'Brand X', 1.5, 622, 92, 0.02, 'Small', 6.7, 'White', 'Wood', '2018-01-21 06:53:32', '2022-02-08 23:43:50', 275, 238, 'Flash Sale', '2021-04-17 23:36:16', '2022-08-20 07:53:31', 'High', 'In-store', 'New Customers', 52282, 'City C', 'State X', 77627, 'City A', 'State Y', 83.53, 'Yes', 'Spring', 'Yes', 17, 'No', 'Low', 1, 'High', 202),
(133, 42, 'Male', 'Low', 'Yes', 8, 'No', 'Single', 1, 'PhD', 'Employed', 49296, '2020-04-04 04:51:10', 7152, 'Groceries', 8, 132.28, 0.17, 'Cash', 'Location B', 22, 'Wednesday', 46, 5, 150.12, 'Monthly', '2021-10-27 01:27:24', 0.21, 'Location C', 42, 82, 2.87, 119.74, 3, 479.58, 8586.01, 36, 166, 327.06, 414.05, 693.9, 9.27, 'Product A', 'Brand X', 2.2, 969, 70, 0.23, 'Medium', 1.66, 'White', 'Metal', '2019-05-27 11:21:51', '2023-03-09 01:20:13', 323, 850, 'Flash Sale', '2021-09-23 11:20:57', '2022-11-26 17:32:39', 'High', 'Social Media', 'New Customers', 54241, 'City A', 'State X', 50249, 'City D', 'State Z', 44.54, 'No', 'Fall', 'No', 11, 'No', 'Medium', 18, 'Medium', 28),
(134, 24, 'Female', 'Low', 'Yes', 7, 'Yes', 'Married', 0, 'High School', 'Employed', 606870, '2021-02-13 15:31:28', 83, 'Electronics', 4, 116.2, 0.12, 'Cash', 'Location C', 5, 'Tuesday', 34, 3, 449.78, 'Weekly', '2021-07-24 13:45:38', 0.15, 'Location D', 15, 19, 3.86, 35.9, 5, 721.8, 2013.73, 69, 82, 197.21, 597.71, 26.77, 9.71, 'Product C', 'Brand X', 1.4, 278, 41, 0.09, 'Large', 1.24, 'Blue', 'Plastic', '2019-10-08 15:09:47', '2023-08-02 21:43:56', 100, 739, 'Buy One Get One Free', '2021-05-15 16:48:13', '2022-11-02 04:34:21', 'Low', 'Social Media', 'Returning Customers', 32155, 'City A', 'State Y', 81767, 'City A', 'State Z', 38.28, 'No', 'Fall', 'No', 0, 'Yes', 'Low', 73, 'High', 342),
(135, 26, 'Male', 'High', 'Yes', 3, 'Yes', 'Divorced', 4, 'High School', 'Unemployed', 624617, '2021-03-09 04:28:26', 100, 'Toys', 4, 629.45, 0.44, 'Mobile Payment', 'Location C', 9, 'Saturday', 23, 1, 227.3, 'Weekly', '2021-03-30 12:25:35', 0.12, 'Location A', 23, 56, 6.54, 292.14, 9, 425.25, 612.5, 2, 161, 900.19, 911.85, 420.62, 2.23, 'Product D', 'Brand Y', 2.4, 521, 87, 0.35, 'Large', 6.68, 'Red', 'Wood', '2018-09-23 05:24:09', '2023-02-17 15:50:47', 210, 613, '20% Off', '2021-11-27 20:03:08', '2022-03-13 02:31:15', 'Low', 'Social Media', 'Returning Customers', 85307, 'City B', 'State X', 65950, 'City A', 'State Z', 16.65, 'No', 'Summer', 'Yes', 3, 'No', 'Medium', 63, 'Medium', 80),
(136, 41, 'Male', 'Low', 'No', 0, 'Yes', 'Single', 2, 'Master''s', 'Retired', 457729, '2020-12-25 08:33:19', 5647, 'Toys', 8, 175.27, 0.28, 'Debit Card', 'Location A', 22, 'Wednesday', 20, 6, 78.82, 'Weekly', '2021-06-06 20:22:34', 0.06, 'Location C', 12, 22, 9.2, 143.37, 9, 27.87, 1385.39, 46, 63, 864.15, 42.12, 920.53, 3.1, 'Product A', 'Brand Z', 1.7, 675, 75, 0.3, 'Large', 1.78, 'Black', 'Wood', '2018-12-03 15:51:03', '2023-02-12 18:14:51', 341, 26, '20% Off', '2021-09-03 14:15:35', '2022-06-23 05:53:48', 'Medium', 'Online', 'New Customers', 28201, 'City A', 'State X', 41439, 'City B', 'State X', 8.45, 'No', 'Fall', 'No', 12, 'No', 'Medium', 55, 'Low', 217),
(137, 18, 'Female', 'Low', 'No', 5, 'Yes', 'Married', 2, 'Master''s', 'Self-Employed', 250710, '2020-08-12 19:56:31', 6698, 'Furniture', 6, 685.53, 0.37, 'Cash', 'Location D', 21, 'Tuesday', 38, 11, 31.24, 'Yearly', '2021-04-04 23:17:19', 0.34, 'Location A', 47, 56, 5.74, 204.14, 9, 21.84, 8410.8, 43, 46, 847.87, 613.43, 718.02, 5.33, 'Product B', 'Brand X', 2.5, 276, 71, 0.46, 'Medium', 8.99, 'Green', 'Plastic', '2018-11-20 21:00:20', '2023-08-20 11:28:56', 332, 81, 'Buy One Get One Free', '2021-12-07 23:46:28', '2022-07-27 07:08:52', 'High', 'Online', 'Returning Customers', 95389, 'City B', 'State X', 53248, 'City C', 'State Y', 81.4, 'Yes', 'Spring', 'Yes', 19, 'Yes', 'Low', 95, 'Medium', 343),
(138, 61, 'Female', 'High', 'Yes', 6, 'Yes', 'Divorced', 1, 'PhD', 'Retired', 307058, '2020-06-05 00:28:56', 9463, 'Toys', 9, 987.76, 0.1, 'Credit Card', 'Location C', 11, 'Saturday', 47, 7, 264.93, 'Monthly', '2021-09-28 17:43:17', 0.01, 'Location A', 83, 50, 4.38, 464.73, 5, 959.31, 3108.89, 99, 435, 117.33, 696.32, 387.7, 9.68, 'Product A', 'Brand Y', 1.9, 580, 90, 0.02, 'Medium', 6.05, 'Black', 'Plastic', '2018-01-12 16:06:56', '2023-09-02 10:31:15', 212, 825, 'Buy One Get One Free', '2021-05-20 05:18:31', '2022-03-14 04:17:00', 'Medium', 'In-store', 'Returning Customers', 49849, 'City B', 'State Z', 31866, 'City A', 'State Y', 10.88, 'No', 'Spring', 'No', 11, 'Yes', 'Low', 17, 'Medium', 43),
(139, 25, 'Male', 'Medium', 'No', 1, 'No', 'Single', 3, 'PhD', 'Unemployed', 433382, '2020-10-28 14:12:08', 8637, 'Toys', 5, 367.28, 0.39, 'Mobile Payment', 'Location C', 0, 'Thursday', 11, 11, 359.19, 'Daily', '2021-08-17 22:36:33', 0.23, 'Location D', 79, 37, 1.9, 315.54, 4, 845.64, 1296.73, 56, 152, 578.76, 164.08, 826.6, 9.01, 'Product C', 'Brand Y', 2.6, 956, 43, 0.34, 'Small', 6.83, 'Red', 'Wood', '2019-02-11 04:08:43', '2022-07-29 05:58:30', 357, 365, 'Buy One Get One Free', '2021-09-21 03:51:01', '2022-05-17 21:46:44', 'Low', 'Online', 'New Customers', 29639, 'City C', 'State Z', 60522, 'City C', 'State Z', 30.91, 'Yes', 'Summer', 'No', 8, 'Yes', 'Low', 28, 'High', 171),
(140, 41, 'Other', 'Low', 'No', 4, 'Yes', 'Single', 0, 'Master''s', 'Self-Employed', 870865, '2021-07-31 23:18:41', 8464, 'Clothing', 7, 833.18, 0.28, 'Debit Card', 'Location D', 23, 'Saturday', 41, 1, 202.09, 'Yearly', '2021-04-07 23:38:57', 0.03, 'Location D', 56, 96, 3.68, 135.26, 2, 581.33, 8677.05, 45, 245, 394.65, 785.46, 179.2, 6.06, 'Product A', 'Brand X', 4.5, 267, 33, 0.05, 'Medium', 9.29, 'Green', 'Wood', '2018-11-08 04:09:04', '2023-07-25 02:25:14', 157, 973, 'Buy One Get One Free', '2021-06-30 09:26:27', '2022-08-23 01:55:59', 'Medium', 'In-store', 'New Customers', 35497, 'City B', 'State X', 30086, 'City A', 'State Z', 52.47, 'Yes', 'Fall', 'No', 4, 'Yes', 'High', 54, 'High', 203),
(141, 28, 'Male', 'Low', 'No', 3, 'No', 'Single', 0, 'PhD', 'Unemployed', 616037, '2021-02-14 13:23:19', 4823, 'Electronics', 2, 618.24, 0.4, 'Debit Card', 'Location D', 20, 'Tuesday', 11, 5, 22.85, 'Daily', '2021-02-17 17:47:25', 0.33, 'Location C', 68, 84, 4.26, 121.5, 3, 196.81, 5471.47, 86, 46, 915.22, 961.48, 321.3, 9.89, 'Product A', 'Brand Z', 4.1, 236, 11, 0.11, 'Large', 2.06, 'White', 'Metal', '2019-06-14 04:03:55', '2022-05-23 15:28:01', 132, 574, 'Flash Sale', '2021-10-18 09:04:50', '2022-02-11 03:51:17', 'Low', 'Social Media', 'New Customers', 31564, 'City D', 'State Z', 64277, 'City D', 'State Y', 4.57, 'Yes', 'Winter', 'Yes', 7, 'No', 'Medium', 67, 'High', 344),
(142, 68, 'Female', 'Medium', 'No', 0, 'No', 'Divorced', 4, 'PhD', 'Retired', 207902, '2021-04-02 05:06:45', 5413, 'Toys', 7, 81.6, 0.3, 'Cash', 'Location B', 20, 'Tuesday', 7, 11, 221.23, 'Weekly', '2021-10-28 14:48:44', 0.01, 'Location C', 17, 38, 4.36, 447.76, 8, 577.86, 3905.72, 55, 352, 19.62, 335.74, 17.66, 0.33, 'Product D', 'Brand X', 1.5, 558, 25, 0.1, 'Medium', 7.82, 'Red', 'Plastic', '2018-01-22 16:53:11', '2022-10-16 04:10:51', 294, 392, 'Flash Sale', '2021-12-04 22:22:14', '2022-01-25 18:57:34', 'Low', 'In-store', 'Returning Customers', 80810, 'City A', 'State Y', 81332, 'City C', 'State Y', 21.2, 'No', 'Fall', 'Yes', 1, 'No', 'High', 41, 'Medium', 204),
(143, 34, 'Other', 'Low', 'Yes', 0, 'Yes', 'Married', 1, 'Master''s', 'Self-Employed', 707622, '2021-03-04 06:38:38', 7782, 'Electronics', 1, 326.04, 0.37, 'Cash', 'Location A', 23, 'Sunday', 11, 12, 43.86, 'Weekly', '2021-01-14 04:58:09', 0.47, 'Location B', 46, 99, 1.17, 186.33, 5, 962.72, 7071.93, 40, 345, 682.88, 272.76, 425.63, 5.29, 'Product D', 'Brand Y', 3.9, 833, 93, 0.48, 'Large', 9.35, 'Blue', 'Glass', '2019-12-07 11:42:32', '2023-05-01 01:01:46', 137, 68, 'Buy One Get One Free', '2021-04-17 14:47:27', '2022-03-27 23:59:40', 'High', 'Social Media', 'New Customers', 45173, 'City C', 'State X', 24669, 'City B', 'State X', 97.39, 'Yes', 'Spring', 'No', 12, 'Yes', 'Medium', 45, 'Low', 347),
(144, 25, 'Other', 'High', 'Yes', 8, 'No', 'Married', 3, 'Master''s', 'Self-Employed', 855532, '2020-02-13 08:54:43', 9466, 'Toys', 6, 386.6, 0.5, 'Credit Card', 'Location A', 12, 'Saturday', 40, 4, 205.92, 'Yearly', '2021-07-20 06:36:21', 0.36, 'Location C', 15, 39, 3.8, 10.31, 4, 21.41, 9621.38, 48, 16, 834.35, 602.07, 782.51, 9.67, 'Product A', 'Brand X', 1.1, 566, 54, 0.48, 'Large', 1.54, 'Blue', 'Wood', '2018-01-16 04:17:21', '2023-07-20 00:44:15', 229, 283, 'Flash Sale', '2021-02-11 17:05:23', '2022-08-23 04:39:50', 'High', 'Social Media', 'New Customers', 65308, 'City A', 'State X', 19562, 'City B', 'State Z', 29.08, 'No', 'Fall', 'No', 3, 'Yes', 'Medium', 73, 'Medium', 169),
(145, 52, 'Other', 'High', 'No', 7, 'No', 'Married', 0, 'PhD', 'Self-Employed', 622830, '2020-03-11 09:33:41', 3697, 'Groceries', 7, 843.12, 0.21, 'Mobile Payment', 'Location C', 20, 'Thursday', 31, 6, 10.07, 'Weekly', '2021-12-06 10:52:04', 0.37, 'Location B', 45, 73, 6.07, 151.33, 0, 928.25, 4172.37, 35, 201, 267.44, 656.98, 289.06, 3.97, 'Product B', 'Brand Z', 4.9, 903, 72, 0.42, 'Medium', 9.65, 'Blue', 'Metal', '2019-09-30 10:28:34', '2022-08-14 21:10:43', 346, 508, 'Buy One Get One Free', '2021-06-28 17:52:51', '2022-03-16 00:15:33', 'High', 'Social Media', 'New Customers', 44578, 'City C', 'State Z', 26082, 'City D', 'State Z', 1.08, 'Yes', 'Summer', 'Yes', 11, 'No', 'Low', 12, 'High', 344),
(146, 52, 'Male', 'Low', 'No', 2, 'No', 'Married', 3, 'PhD', 'Unemployed', 566489, '2020-09-24 08:56:19', 3946, 'Furniture', 1, 366.63, 0.08, 'Cash', 'Location C', 19, 'Tuesday', 11, 7, 407.54, 'Monthly', '2021-02-17 02:49:39', 0.07, 'Location A', 48, 24, 2.18, 359.12, 6, 877.23, 9067.69, 97, 77, 543.61, 674.86, 482.31, 3.86, 'Product C', 'Brand Y', 1.8, 256, 63, 0.05, 'Small', 8.28, 'Black', 'Glass', '2019-10-25 00:07:03', '2023-08-20 12:49:51', 246, 891, 'Flash Sale', '2021-01-01 14:52:20', '2022-05-12 16:37:07', 'Medium', 'Social Media', 'Returning Customers', 54359, 'City A', 'State X', 29978, 'City C', 'State Y', 37.74, 'Yes', 'Spring', 'Yes', 2, 'Yes', 'Low', 88, 'High', 238),
(147, 50, 'Female', 'Medium', 'No', 0, 'Yes', 'Married', 2, 'Bachelor''s', 'Self-Employed', 289767, '2021-11-06 07:35:42', 8594, 'Furniture', 4, 212.82, 0.32, 'Debit Card', 'Location B', 10, 'Thursday', 8, 4, 123.93, 'Daily', '2021-07-31 18:55:19', 0.08, 'Location C', 15, 34, 1.19, 396.77, 8, 535.81, 3110.05, 13, 476, 128.13, 64.31, 64.01, 3.47, 'Product A', 'Brand Y', 4.6, 994, 66, 0.25, 'Small', 7.76, 'Green', 'Metal', '2019-12-28 04:53:23', '2022-06-15 02:41:15', 47, 739, 'Buy One Get One Free', '2021-04-21 23:25:49', '2022-04-08 13:26:04', 'Low', 'In-store', 'New Customers', 67790, 'City A', 'State X', 58599, 'City C', 'State Z', 90.21, 'No', 'Summer', 'No', 7, 'No', 'High', 41, 'High', 350),
(148, 76, 'Other', 'High', 'No', 8, 'Yes', 'Married', 1, 'Master''s', 'Unemployed', 558959, '2020-03-06 21:43:38', 1877, 'Clothing', 6, 349.41, 0.18, 'Mobile Payment', 'Location C', 16, 'Saturday', 9, 10, 466.23, 'Weekly', '2021-07-03 19:50:22', 0.1, 'Location C', 91, 78, 6.54, 47.95, 0, 252.95, 6876.95, 10, 63, 233.88, 107.87, 230.26, 1.57, 'Product A', 'Brand Z', 3.6, 191, 46, 0.08, 'Medium', 8.03, 'Green', 'Wood', '2019-08-16 17:31:17', '2023-02-04 14:27:17', 190, 577, '20% Off', '2021-06-09 05:36:09', '2022-05-08 17:31:45', 'Medium', 'Online', 'New Customers', 94201, 'City B', 'State X', 37042, 'City A', 'State Z', 72.92, 'Yes', 'Summer', 'Yes', 7, 'Yes', 'Medium', 13, 'Medium', 61),
(149, 22, 'Male', 'Low', 'No', 2, 'No', 'Married', 1, 'Master''s', 'Self-Employed', 408007, '2021-08-27 05:45:17', 1082, 'Clothing', 5, 844.21, 0.07, 'Cash', 'Location A', 11, 'Tuesday', 2, 2, 463.92, 'Monthly', '2021-10-03 11:14:12', 0.47, 'Location B', 32, 43, 9.65, 416.19, 1, 605.9, 9505.89, 38, 372, 108.01, 50.96, 407.67, 6.06, 'Product B', 'Brand Z', 1.8, 685, 47, 0.35, 'Medium', 1.33, 'Green', 'Metal', '2019-10-15 19:36:11', '2023-12-11 23:57:51', 338, 849, 'Buy One Get One Free', '2021-03-01 02:37:48', '2022-12-11 11:35:46', 'Medium', 'In-store', 'New Customers', 52494, 'City A', 'State X', 30935, 'City A', 'State X', 99.74, 'Yes', 'Spring', 'No', 5, 'Yes', 'Medium', 94, 'Low', 83);

-- ============================================================
-- DATABASE 2 : retail_1nf  (First Normal Form)
-- Changes from raw:
--   + transaction_id added as PRIMARY KEY
--   + Yes/No and fixed-category columns typed as ENUM
--   + All values are already atomic — no multi-valued cells
-- Still has partial and transitive dependencies.
-- ============================================================

CREATE DATABASE retail_1nf;
USE retail_1nf;

CREATE TABLE retail_data (
    transaction_id            INT PRIMARY KEY,
    customer_id               INT NOT NULL,
    age                       INT,
    gender                    VARCHAR(20),
    income_bracket            ENUM('High','Medium','Low'),
    loyalty_program           ENUM('Yes','No'),
    membership_years          INT,
    churned                   ENUM('Yes','No'),
    marital_status            VARCHAR(20),
    number_of_children        INT,
    education_level           VARCHAR(30),
    occupation                VARCHAR(30),
    transaction_date          DATETIME,
    product_id                INT NOT NULL,
    product_category          VARCHAR(30),
    quantity                  INT,
    unit_price                DECIMAL(10,2),
    discount_applied          DECIMAL(5,2),
    payment_method            VARCHAR(30),
    store_location            VARCHAR(30),
    transaction_hour          INT,
    day_of_week               VARCHAR(15),
    week_of_year              INT,
    month_of_year             INT,
    avg_purchase_value        DECIMAL(10,2),
    purchase_frequency        VARCHAR(20),
    last_purchase_date        DATETIME,
    avg_discount_used         DECIMAL(5,2),
    preferred_store           VARCHAR(30),
    online_purchases          INT,
    in_store_purchases        INT,
    avg_items_per_transaction DECIMAL(10,2),
    avg_transaction_value     DECIMAL(10,2),
    total_returned_items      INT,
    total_returned_value      DECIMAL(10,2),
    total_sales               DECIMAL(10,2),
    total_transactions        INT,
    total_items_purchased     INT,
    total_discounts_received  DECIMAL(10,2),
    avg_spent_per_category    DECIMAL(10,2),
    max_single_purchase_value DECIMAL(10,2),
    min_single_purchase_value DECIMAL(10,2),
    product_name              VARCHAR(30),
    product_brand             VARCHAR(30),
    product_rating            DECIMAL(3,1),
    product_review_count      INT,
    product_stock             INT,
    product_return_rate       DECIMAL(5,2),
    product_size              VARCHAR(20),
    product_weight            DECIMAL(10,2),
    product_color             VARCHAR(30),
    product_material          VARCHAR(30),
    product_manufacture_date  DATETIME,
    product_expiry_date       DATETIME,
    product_shelf_life        INT,
    promotion_id              INT,
    promotion_type            VARCHAR(30),
    promotion_start_date      DATETIME,
    promotion_end_date        DATETIME,
    promotion_effectiveness   ENUM('High','Medium','Low'),
    promotion_channel         VARCHAR(30),
    promotion_target_audience VARCHAR(30),
    customer_zip_code         VARCHAR(20),
    customer_city             VARCHAR(50),
    customer_state            VARCHAR(50),
    store_zip_code            VARCHAR(20),
    store_city                VARCHAR(50),
    store_state               VARCHAR(50),
    distance_to_store         DECIMAL(10,2),
    holiday_season            ENUM('Yes','No'),
    season                    VARCHAR(20),
    weekend                   ENUM('Yes','No'),
    customer_support_calls    INT,
    email_subscriptions       ENUM('Yes','No'),
    app_usage                 VARCHAR(20),
    website_visits            INT,
    social_media_engagement   VARCHAR(20),
    days_since_last_purchase  INT
);

INSERT INTO retail_data (transaction_id, customer_id, age, gender, income_bracket, loyalty_program, membership_years, churned, marital_status, number_of_children, education_level, occupation, transaction_date, product_id, product_category, quantity, unit_price, discount_applied, payment_method, store_location, transaction_hour, day_of_week, week_of_year, month_of_year, avg_purchase_value, purchase_frequency, last_purchase_date, avg_discount_used, preferred_store, online_purchases, in_store_purchases, avg_items_per_transaction, avg_transaction_value, total_returned_items, total_returned_value, total_sales, total_transactions, total_items_purchased, total_discounts_received, avg_spent_per_category, max_single_purchase_value, min_single_purchase_value, product_name, product_brand, product_rating, product_review_count, product_stock, product_return_rate, product_size, product_weight, product_color, product_material, product_manufacture_date, product_expiry_date, product_shelf_life, promotion_id, promotion_type, promotion_start_date, promotion_end_date, promotion_effectiveness, promotion_channel, promotion_target_audience, customer_zip_code, customer_city, customer_state, store_zip_code, store_city, store_state, distance_to_store, holiday_season, season, weekend, customer_support_calls, email_subscriptions, app_usage, website_visits, social_media_engagement, days_since_last_purchase) VALUES
(503290, 1, 56, 'Other', 'High', 'No', 0, 'No', 'Divorced', 3, 'Bachelor''s', 'Self-Employed', '2020-10-11 10:08:52', 1480, 'Electronics', 8, 49.72, 0.5, 'Credit Card', 'Location A', 18, 'Wednesday', 27, 7, 411.13, 'Weekly', '2021-09-11 04:22:38', 0.02, 'Location A', 55, 86, 8.64, 171.83, 0, 750.4, 563.16, 69, 367, 415.01, 114.28, 679.25, 0.28, 'Product D', 'Brand Y', 2.5, 560, 48, 0.4, 'Small', 4.61, 'Red', 'Metal', '2019-08-04 01:47:01', '2022-05-28 14:54:02', 250, 271, '20% Off', '2021-07-14 14:28:42', '2022-12-30 13:04:13', 'High', 'Online', 'New Customers', 37848, 'City D', 'State Y', 88500, 'City D', 'State Y', 33.21, 'No', 'Spring', 'Yes', 5, 'No', 'High', 30, 'High', 40),
(347796, 2, 69, 'Female', 'Medium', 'No', 2, 'No', 'Married', 2, 'PhD', 'Unemployed', '2021-12-08 01:07:40', 1597, 'Groceries', 7, 817.76, 0.32, 'Credit Card', 'Location C', 15, 'Friday', 20, 2, 268.71, 'Daily', '2021-05-16 12:01:16', 0.33, 'Location C', 48, 2, 9.6, 20.18, 4, 551.6, 7554.57, 8, 475, 801.79, 305.95, 491.56, 4.65, 'Product C', 'Brand X', 4.7, 413, 80, 0.3, 'Medium', 0.84, 'Blue', 'Metal', '2019-10-23 19:59:17', '2022-12-19 08:04:41', 180, 631, 'Flash Sale', '2021-09-23 04:26:09', '2022-09-13 03:16:26', 'Low', 'Social Media', 'New Customers', 44896, 'City A', 'State X', 30046, 'City C', 'State X', 62.56, 'No', 'Summer', 'Yes', 6, 'No', 'High', 40, 'Medium', 338),
(493688, 3, 46, 'Female', 'Low', 'No', 5, 'No', 'Married', 3, 'Bachelor''s', 'Self-Employed', '2020-02-17 09:40:48', 5142, 'Toys', 8, 270.3, 0.35, 'Debit Card', 'Location A', 9, 'Saturday', 35, 6, 246.79, 'Weekly', '2021-02-07 16:47:48', 0.47, 'Location B', 16, 45, 1.55, 55.17, 0, 629.19, 7564.14, 73, 138, 264.31, 426.7, 938.26, 7.3, 'Product B', 'Brand X', 4.6, 312, 14, 0.08, 'Medium', 0.23, 'Green', 'Plastic', '2018-05-12 08:00:29', '2023-02-01 12:15:07', 131, 879, 'Flash Sale', '2021-06-13 12:31:15', '2022-03-13 00:53:35', 'Low', 'Online', 'New Customers', 11816, 'City B', 'State X', 26169, 'City A', 'State Y', 83.04, 'Yes', 'Winter', 'Yes', 2, 'Yes', 'Low', 89, 'Medium', 61),
(861348, 4, 32, 'Female', 'Low', 'No', 0, 'No', 'Divorced', 2, 'Master''s', 'Employed', '2020-08-13 00:43:14', 8447, 'Toys', 2, 547.84, 0.1, 'Credit Card', 'Location A', 13, 'Friday', 42, 8, 178.92, 'Weekly', '2021-12-30 23:48:26', 0.41, 'Location B', 50, 47, 1.78, 15.79, 3, 346.67, 8125.92, 20, 158, 192.93, 689.58, 644.31, 7.31, 'Product A', 'Brand Z', 1.1, 110, 69, 0.09, 'Large', 4.37, 'Blue', 'Wood', '2019-11-15 16:17:29', '2023-02-05 11:46:57', 16, 211, 'Buy One Get One Free', '2021-05-23 05:42:48', '2022-02-06 00:42:30', 'High', 'Social Media', 'Returning Customers', 78604, 'City A', 'State Y', 22667, 'City B', 'State Z', 50.43, 'Yes', 'Winter', 'No', 12, 'No', 'Low', 12, 'Low', 42),
(535835, 5, 60, 'Female', 'Low', 'Yes', 7, 'Yes', 'Divorced', 2, 'Bachelor''s', 'Employed', '2021-07-02 11:59:03', 6025, 'Clothing', 4, 785.29, 0.17, 'Mobile Payment', 'Location C', 17, 'Monday', 37, 3, 214.06, 'Yearly', '2021-11-02 11:48:25', 0.22, 'Location B', 48, 42, 9.38, 240.03, 2, 979.91, 114.32, 83, 263, 497.26, 715.86, 162.86, 1.92, 'Product C', 'Brand X', 3.8, 172, 25, 0.39, 'Small', 1.68, 'Red', 'Metal', '2019-08-27 02:58:19', '2023-10-05 08:13:07', 57, 862, 'Flash Sale', '2021-04-19 04:55:32', '2022-12-04 13:07:09', 'Medium', 'Online', 'New Customers', 17760, 'City B', 'State Z', 87843, 'City C', 'State X', 36.55, 'Yes', 'Summer', 'Yes', 3, 'No', 'Medium', 31, 'Low', 242),
(978720, 6, 25, 'Other', 'Medium', 'Yes', 4, 'Yes', 'Divorced', 0, 'Bachelor''s', 'Unemployed', '2020-12-01 16:31:54', 1883, 'Clothing', 2, 751.17, 0.32, 'Credit Card', 'Location B', 19, 'Saturday', 50, 2, 498.08, 'Weekly', '2021-09-22 18:23:28', 0.09, 'Location C', 3, 6, 5.36, 52.14, 9, 654.76, 3372.17, 52, 324, 903.91, 34.78, 304.16, 4.52, 'Product A', 'Brand Y', 3.3, 678, 74, 0.38, 'Large', 0.26, 'Green', 'Glass', '2019-02-09 22:23:36', '2022-10-31 01:48:25', 89, 171, 'Buy One Get One Free', '2021-06-22 22:55:54', '2022-05-11 04:36:17', 'High', 'Social Media', 'Returning Customers', 54549, 'City D', 'State Z', 72623, 'City D', 'State X', 66.71, 'Yes', 'Summer', 'No', 4, 'Yes', 'Medium', 80, 'High', 147),
(24070, 7, 78, 'Male', 'High', 'No', 0, 'No', 'Single', 2, 'Master''s', 'Retired', '2020-03-14 22:58:48', 7781, 'Toys', 5, 340.07, 0.41, 'Debit Card', 'Location A', 15, 'Thursday', 12, 10, 486.99, 'Monthly', '2021-08-08 21:30:47', 0.0, 'Location B', 40, 84, 3.24, 49.28, 7, 874.15, 1322.64, 58, 76, 911.93, 186.46, 132.03, 4.87, 'Product D', 'Brand Y', 2.4, 434, 20, 0.09, 'Medium', 9.12, 'White', 'Plastic', '2018-12-14 12:35:24', '2023-11-04 17:03:25', 316, 664, 'Buy One Get One Free', '2021-06-07 16:39:20', '2022-11-04 11:10:31', 'High', 'Social Media', 'Returning Customers', 76235, 'City D', 'State X', 87220, 'City B', 'State Z', 65.35, 'No', 'Spring', 'No', 16, 'No', 'Medium', 9, 'High', 191),
(752282, 8, 38, 'Other', 'Low', 'Yes', 2, 'No', 'Married', 1, 'Master''s', 'Employed', '2021-11-17 15:56:04', 8642, 'Groceries', 7, 17.7, 0.42, 'Debit Card', 'Location D', 22, 'Saturday', 3, 9, 188.97, 'Monthly', '2021-12-31 23:40:55', 0.15, 'Location D', 57, 4, 5.48, 11.62, 3, 761.87, 1716.65, 86, 129, 171.27, 805.17, 836.72, 2.76, 'Product B', 'Brand Y', 2.4, 868, 60, 0.26, 'Medium', 0.58, 'Blue', 'Wood', '2018-01-06 22:13:14', '2022-01-24 05:50:56', 360, 733, 'Buy One Get One Free', '2021-01-22 12:56:56', '2022-03-02 03:29:31', 'Low', 'In-store', 'New Customers', 52863, 'City B', 'State Y', 72175, 'City A', 'State Z', 75.0, 'Yes', 'Summer', 'Yes', 1, 'No', 'Medium', 23, 'Medium', 127),
(11898, 9, 56, 'Female', 'Low', 'No', 0, 'No', 'Single', 4, 'PhD', 'Self-Employed', '2020-05-18 08:48:18', 7193, 'Groceries', 7, 458.85, 0.2, 'Mobile Payment', 'Location B', 19, 'Sunday', 6, 10, 95.89, 'Daily', '2021-04-16 23:26:21', 0.38, 'Location D', 61, 88, 2.3, 383.94, 3, 717.51, 1358.62, 88, 270, 827.61, 360.27, 888.73, 4.79, 'Product B', 'Brand Z', 4.4, 392, 45, 0.28, 'Medium', 6.52, 'Blue', 'Wood', '2018-12-25 09:49:50', '2022-10-04 03:00:26', 77, 429, 'Flash Sale', '2021-05-30 14:38:58', '2022-07-12 07:53:21', 'Medium', 'In-store', 'New Customers', 65537, 'City C', 'State Y', 58487, 'City A', 'State X', 88.15, 'Yes', 'Winter', 'No', 0, 'No', 'Medium', 43, 'Medium', 68),
(321956, 10, 75, 'Male', 'Medium', 'No', 3, 'No', 'Married', 2, 'High School', 'Self-Employed', '2020-03-10 18:03:08', 7739, 'Clothing', 4, 612.28, 0.1, 'Credit Card', 'Location C', 19, 'Saturday', 33, 8, 428.36, 'Yearly', '2021-08-17 06:19:23', 0.49, 'Location A', 25, 6, 8.82, 134.85, 3, 642.23, 6757.7, 74, 70, 74.83, 908.07, 547.2, 7.7, 'Product A', 'Brand X', 3.6, 356, 61, 0.03, 'Large', 8.38, 'Red', 'Plastic', '2018-02-27 19:00:28', '2022-02-20 12:19:26', 10, 516, '20% Off', '2021-03-29 15:56:01', '2022-12-31 14:47:35', 'Low', 'In-store', 'Returning Customers', 43331, 'City C', 'State X', 17320, 'City C', 'State Z', 59.66, 'Yes', 'Spring', 'Yes', 0, 'No', 'Medium', 57, 'High', 309),
(927692, 11, 36, 'Female', 'Low', 'No', 1, 'No', 'Divorced', 1, 'Bachelor''s', 'Retired', '2021-10-13 08:07:17', 1804, 'Furniture', 4, 192.98, 0.41, 'Mobile Payment', 'Location D', 15, 'Sunday', 43, 11, 85.82, 'Yearly', '2021-11-13 12:11:26', 0.18, 'Location D', 13, 2, 4.2, 414.24, 1, 490.88, 8484.33, 71, 127, 866.01, 353.94, 131.98, 2.21, 'Product B', 'Brand Y', 3.8, 303, 22, 0.44, 'Small', 8.99, 'Green', 'Plastic', '2018-08-09 08:43:14', '2022-03-12 11:30:26', 359, 257, 'Buy One Get One Free', '2021-06-09 08:29:58', '2022-12-23 10:22:14', 'Low', 'Online', 'New Customers', 11562, 'City C', 'State Z', 44818, 'City D', 'State X', 52.16, 'No', 'Winter', 'Yes', 9, 'No', 'High', 98, 'Medium', 328),
(276103, 12, 40, 'Female', 'High', 'No', 2, 'No', 'Single', 0, 'High School', 'Employed', '2021-01-26 14:31:38', 6986, 'Electronics', 3, 875.65, 0.39, 'Mobile Payment', 'Location A', 19, 'Wednesday', 26, 9, 89.15, 'Daily', '2021-09-11 12:30:17', 0.32, 'Location A', 69, 50, 6.32, 445.87, 4, 10.79, 999.17, 29, 274, 590.86, 66.03, 561.37, 5.25, 'Product B', 'Brand X', 1.4, 88, 15, 0.3, 'Medium', 3.07, 'Blue', 'Glass', '2019-12-02 11:35:43', '2022-12-11 20:03:58', 70, 603, '20% Off', '2021-07-10 06:45:07', '2022-12-02 08:27:29', 'Low', 'Online', 'Returning Customers', 93685, 'City A', 'State X', 94638, 'City B', 'State X', 89.78, 'Yes', 'Fall', 'Yes', 3, 'No', 'High', 62, 'Medium', 230),
(643957, 13, 28, 'Other', 'Medium', 'Yes', 7, 'No', 'Single', 2, 'Master''s', 'Unemployed', '2021-04-01 14:27:15', 568, 'Clothing', 2, 671.26, 0.34, 'Debit Card', 'Location D', 0, 'Tuesday', 33, 6, 45.89, 'Weekly', '2021-05-03 01:51:33', 0.14, 'Location C', 26, 55, 9.58, 141.05, 7, 167.54, 923.13, 65, 390, 661.85, 476.26, 174.23, 7.55, 'Product C', 'Brand Y', 4.2, 141, 47, 0.36, 'Large', 7.57, 'Black', 'Plastic', '2019-07-24 18:30:24', '2023-10-31 08:14:56', 319, 586, 'Flash Sale', '2021-11-11 02:23:25', '2022-08-27 09:11:03', 'Low', 'In-store', 'Returning Customers', 32141, 'City D', 'State Y', 20909, 'City A', 'State Y', 64.35, 'Yes', 'Summer', 'No', 9, 'No', 'Medium', 22, 'High', 242),
(207348, 14, 28, 'Male', 'Low', 'No', 6, 'Yes', 'Single', 3, 'Master''s', 'Employed', '2020-12-08 12:50:49', 1376, 'Clothing', 4, 81.02, 0.5, 'Credit Card', 'Location C', 11, 'Sunday', 36, 6, 286.02, 'Yearly', '2021-01-04 14:49:44', 0.3, 'Location C', 95, 81, 8.49, 235.89, 2, 6.54, 4678.45, 11, 52, 240.58, 908.69, 144.89, 6.25, 'Product B', 'Brand X', 3.8, 501, 40, 0.11, 'Medium', 0.91, 'Black', 'Glass', '2018-06-02 00:12:15', '2022-10-24 23:49:44', 234, 85, '20% Off', '2021-06-07 07:51:49', '2022-12-15 22:22:09', 'High', 'Online', 'New Customers', 80781, 'City C', 'State Y', 32981, 'City C', 'State Y', 37.79, 'Yes', 'Winter', 'No', 16, 'No', 'High', 54, 'Low', 86),
(887953, 15, 41, 'Male', 'Medium', 'No', 7, 'No', 'Divorced', 3, 'PhD', 'Employed', '2021-06-17 09:35:20', 7339, 'Groceries', 3, 815.2, 0.0, 'Credit Card', 'Location D', 1, 'Wednesday', 6, 3, 483.34, 'Daily', '2021-01-11 23:09:33', 0.4, 'Location B', 51, 26, 8.04, 474.91, 1, 670.06, 2768.37, 3, 18, 726.34, 46.8, 869.97, 6.22, 'Product A', 'Brand Z', 2.8, 981, 49, 0.18, 'Large', 0.88, 'Green', 'Plastic', '2018-03-31 01:41:59', '2022-05-10 12:47:26', 307, 215, 'Buy One Get One Free', '2021-07-16 13:25:38', '2022-04-10 15:28:39', 'Medium', 'In-store', 'New Customers', 70478, 'City D', 'State Z', 44274, 'City C', 'State Z', 72.3, 'No', 'Fall', 'Yes', 4, 'Yes', 'High', 35, 'Low', 303),
(950662, 16, 70, 'Male', 'Medium', 'No', 9, 'Yes', 'Divorced', 4, 'High School', 'Retired', '2021-06-08 17:28:08', 1149, 'Clothing', 2, 87.71, 0.27, 'Cash', 'Location D', 7, 'Sunday', 46, 11, 438.19, 'Yearly', '2021-03-15 22:02:13', 0.2, 'Location C', 93, 7, 2.37, 375.92, 6, 46.09, 3992.83, 79, 69, 914.16, 878.53, 310.36, 1.85, 'Product D', 'Brand Y', 1.6, 704, 43, 0.05, 'Medium', 1.49, 'Red', 'Glass', '2018-06-19 14:24:53', '2022-02-12 12:43:22', 133, 661, 'Buy One Get One Free', '2021-07-23 04:19:26', '2022-07-22 14:47:39', 'Low', 'In-store', 'Returning Customers', 46924, 'City A', 'State Z', 77423, 'City C', 'State Y', 33.18, 'Yes', 'Summer', 'Yes', 6, 'No', 'Low', 63, 'High', 257),
(736294, 17, 53, 'Female', 'Medium', 'Yes', 9, 'Yes', 'Divorced', 1, 'Bachelor''s', 'Retired', '2021-06-11 03:32:41', 3009, 'Groceries', 5, 390.82, 0.0, 'Mobile Payment', 'Location A', 12, 'Sunday', 22, 2, 41.16, 'Weekly', '2021-11-09 03:08:19', 0.14, 'Location B', 78, 79, 5.06, 344.59, 0, 972.17, 6936.3, 38, 17, 752.52, 509.73, 533.66, 2.74, 'Product C', 'Brand Z', 1.6, 939, 28, 0.23, 'Small', 0.76, 'Blue', 'Wood', '2019-12-20 23:34:21', '2023-03-19 12:07:32', 120, 769, '20% Off', '2021-05-15 12:02:53', '2022-07-17 00:27:04', 'Medium', 'Online', 'Returning Customers', 40401, 'City D', 'State Z', 10769, 'City B', 'State Z', 25.09, 'Yes', 'Spring', 'Yes', 15, 'No', 'Low', 10, 'Medium', 69),
(619151, 18, 57, 'Male', 'Low', 'No', 6, 'No', 'Divorced', 0, 'High School', 'Employed', '2020-05-28 00:36:24', 7414, 'Groceries', 6, 241.98, 0.18, 'Mobile Payment', 'Location B', 9, 'Monday', 12, 5, 346.51, 'Yearly', '2021-06-16 18:54:43', 0.07, 'Location C', 49, 17, 7.71, 49.8, 3, 991.62, 5689.28, 13, 63, 729.5, 456.12, 317.32, 9.2, 'Product C', 'Brand Y', 3.5, 327, 6, 0.11, 'Small', 4.4, 'Blue', 'Wood', '2019-09-07 19:12:06', '2023-12-08 00:14:04', 330, 179, '20% Off', '2021-07-03 12:24:41', '2022-08-15 19:11:12', 'Medium', 'Online', 'New Customers', 52762, 'City D', 'State X', 17676, 'City C', 'State Z', 76.5, 'Yes', 'Summer', 'No', 0, 'Yes', 'High', 21, 'Medium', 93),
(469647, 19, 41, 'Other', 'Medium', 'No', 9, 'Yes', 'Divorced', 0, 'Bachelor''s', 'Employed', '2021-09-05 05:21:54', 5266, 'Toys', 2, 182.88, 0.04, 'Cash', 'Location D', 13, 'Thursday', 23, 12, 49.85, 'Weekly', '2021-12-05 12:42:18', 0.03, 'Location D', 53, 96, 4.31, 280.97, 0, 60.55, 3654.8, 66, 258, 976.45, 295.19, 413.9, 8.28, 'Product B', 'Brand Y', 3.1, 705, 79, 0.03, 'Large', 2.22, 'Blue', 'Plastic', '2018-08-12 00:04:32', '2023-10-31 23:17:59', 350, 497, 'Buy One Get One Free', '2021-11-19 05:11:51', '2022-11-11 20:29:47', 'High', 'In-store', 'New Customers', 38197, 'City A', 'State X', 94703, 'City B', 'State X', 20.18, 'No', 'Summer', 'No', 3, 'Yes', 'High', 45, 'Medium', 341),
(104093, 20, 20, 'Male', 'Low', 'No', 7, 'No', 'Single', 3, 'PhD', 'Unemployed', '2021-08-11 22:50:13', 3281, 'Furniture', 9, 417.57, 0.14, 'Debit Card', 'Location A', 18, 'Wednesday', 47, 9, 431.04, 'Weekly', '2021-07-29 15:58:29', 0.1, 'Location D', 90, 36, 2.9, 138.55, 5, 567.8, 7551.92, 75, 41, 385.76, 948.55, 426.86, 7.48, 'Product B', 'Brand Z', 2.5, 933, 56, 0.34, 'Large', 4.64, 'Blue', 'Metal', '2019-05-06 15:48:59', '2023-07-07 02:17:40', 349, 263, 'Buy One Get One Free', '2021-06-15 17:39:46', '2022-08-08 14:11:21', 'Medium', 'Online', 'New Customers', 47478, 'City D', 'State Y', 33471, 'City C', 'State Z', 45.83, 'Yes', 'Fall', 'Yes', 8, 'No', 'High', 65, 'Low', 233),
(768929, 21, 39, 'Female', 'High', 'Yes', 9, 'Yes', 'Divorced', 0, 'PhD', 'Employed', '2020-07-04 12:42:16', 2012, 'Furniture', 1, 422.93, 0.31, 'Credit Card', 'Location C', 22, 'Thursday', 21, 8, 312.25, 'Daily', '2021-12-05 04:22:35', 0.32, 'Location D', 26, 76, 3.06, 107.81, 9, 811.28, 9174.37, 23, 478, 242.87, 796.38, 615.03, 5.25, 'Product C', 'Brand Y', 1.9, 78, 90, 0.38, 'Large', 8.13, 'Blue', 'Metal', '2019-11-06 23:13:17', '2022-10-20 15:44:46', 54, 270, 'Flash Sale', '2021-04-10 14:49:38', '2022-08-13 06:20:14', 'Medium', 'Online', 'Returning Customers', 74500, 'City D', 'State Y', 96882, 'City D', 'State Y', 26.03, 'No', 'Summer', 'Yes', 4, 'Yes', 'High', 27, 'High', 185),
(14037, 22, 70, 'Male', 'High', 'No', 8, 'No', 'Divorced', 0, 'Bachelor''s', 'Employed', '2020-02-28 12:33:05', 668, 'Clothing', 4, 542.14, 0.42, 'Cash', 'Location B', 3, 'Saturday', 52, 9, 291.88, 'Weekly', '2021-05-02 04:02:48', 0.13, 'Location D', 3, 38, 4.36, 75.13, 8, 305.77, 533.97, 83, 57, 452.71, 897.34, 861.32, 7.32, 'Product C', 'Brand X', 2.7, 704, 67, 0.3, 'Large', 4.37, 'White', 'Wood', '2018-02-26 11:46:49', '2022-07-15 00:30:04', 218, 960, '20% Off', '2021-08-28 16:02:41', '2022-07-26 07:52:49', 'High', 'In-store', 'New Customers', 69058, 'City C', 'State Z', 29779, 'City D', 'State Y', 2.78, 'No', 'Summer', 'Yes', 5, 'Yes', 'Medium', 76, 'Medium', 192),
(191823, 23, 19, 'Other', 'Low', 'No', 1, 'No', 'Divorced', 1, 'High School', 'Unemployed', '2021-11-08 21:20:37', 8715, 'Toys', 9, 512.97, 0.02, 'Debit Card', 'Location D', 11, 'Sunday', 11, 11, 128.13, 'Yearly', '2021-12-08 12:06:34', 0.27, 'Location A', 30, 99, 5.7, 336.76, 3, 234.8, 8820.87, 61, 273, 984.42, 562.15, 744.39, 4.3, 'Product C', 'Brand X', 4.9, 48, 10, 0.33, 'Small', 2.68, 'Green', 'Plastic', '2018-07-29 16:14:37', '2023-07-14 05:35:27', 150, 462, '20% Off', '2021-07-15 18:15:39', '2022-07-09 06:37:01', 'High', 'Social Media', 'New Customers', 58301, 'City A', 'State Z', 59816, 'City B', 'State Z', 55.73, 'No', 'Fall', 'No', 10, 'Yes', 'High', 43, 'Medium', 260),
(378545, 24, 41, 'Male', 'Low', 'Yes', 8, 'No', 'Single', 0, 'High School', 'Retired', '2020-06-14 04:24:04', 3445, 'Furniture', 9, 211.15, 0.37, 'Cash', 'Location B', 20, 'Tuesday', 12, 2, 403.68, 'Daily', '2021-08-25 11:39:25', 0.06, 'Location C', 32, 36, 7.42, 248.58, 9, 796.04, 5456.91, 66, 372, 218.42, 892.43, 378.52, 1.61, 'Product A', 'Brand Y', 2.4, 585, 17, 0.43, 'Medium', 2.81, 'Black', 'Glass', '2018-08-05 17:57:25', '2022-07-26 17:22:44', 140, 789, 'Flash Sale', '2021-03-31 13:11:27', '2022-08-21 12:02:19', 'Medium', 'Social Media', 'New Customers', 21585, 'City C', 'State Z', 35886, 'City A', 'State Z', 21.57, 'No', 'Winter', 'No', 3, 'Yes', 'Low', 0, 'Medium', 306),
(470629, 25, 61, 'Female', 'Medium', 'No', 9, 'Yes', 'Single', 4, 'PhD', 'Unemployed', '2020-05-25 16:21:01', 3311, 'Electronics', 7, 951.92, 0.43, 'Debit Card', 'Location D', 1, 'Wednesday', 33, 6, 51.8, 'Weekly', '2021-12-14 07:01:56', 0.34, 'Location B', 69, 60, 9.41, 172.2, 2, 947.01, 1568.09, 81, 24, 96.81, 430.51, 794.22, 1.42, 'Product A', 'Brand X', 4.1, 884, 80, 0.47, 'Medium', 7.43, 'White', 'Glass', '2019-03-20 21:07:59', '2022-07-30 21:11:18', 345, 99, 'Buy One Get One Free', '2021-04-19 15:22:21', '2022-05-21 10:13:07', 'High', 'Social Media', 'New Customers', 80677, 'City A', 'State Z', 13509, 'City C', 'State X', 55.63, 'Yes', 'Spring', 'Yes', 15, 'Yes', 'Medium', 50, 'Medium', 278),
(974720, 26, 47, 'Male', 'High', 'No', 4, 'Yes', 'Single', 0, 'High School', 'Retired', '2020-02-08 02:45:45', 414, 'Toys', 2, 687.35, 0.04, 'Mobile Payment', 'Location B', 3, 'Wednesday', 6, 9, 194.16, 'Yearly', '2021-05-19 01:31:16', 0.06, 'Location B', 42, 94, 1.88, 374.84, 3, 79.14, 1639.63, 50, 213, 395.49, 539.79, 381.46, 8.51, 'Product C', 'Brand Z', 3.0, 32, 66, 0.43, 'Medium', 0.88, 'Black', 'Plastic', '2018-10-03 19:03:23', '2022-06-09 13:43:36', 18, 786, '20% Off', '2021-07-22 03:18:10', '2022-05-10 19:11:29', 'Medium', 'In-store', 'Returning Customers', 79310, 'City D', 'State Z', 42779, 'City D', 'State Y', 15.64, 'No', 'Spring', 'No', 6, 'No', 'High', 88, 'Low', 205),
(532425, 27, 55, 'Other', 'Low', 'No', 8, 'Yes', 'Married', 3, 'High School', 'Self-Employed', '2020-08-06 16:52:36', 5367, 'Electronics', 4, 825.54, 0.03, 'Mobile Payment', 'Location A', 12, 'Wednesday', 34, 9, 42.64, 'Weekly', '2021-04-24 14:21:34', 0.07, 'Location C', 58, 17, 6.8, 70.51, 9, 343.02, 292.69, 91, 52, 786.2, 104.57, 628.14, 4.82, 'Product A', 'Brand Y', 4.9, 329, 26, 0.08, 'Large', 1.63, 'Red', 'Wood', '2018-11-04 09:09:44', '2023-03-01 18:35:45', 276, 915, '20% Off', '2021-08-08 08:33:03', '2022-05-24 11:35:10', 'High', 'Social Media', 'New Customers', 63089, 'City A', 'State X', 18030, 'City C', 'State Z', 84.42, 'No', 'Summer', 'Yes', 2, 'No', 'Medium', 16, 'High', 242),
(302109, 28, 19, 'Other', 'Low', 'Yes', 0, 'No', 'Married', 4, 'PhD', 'Self-Employed', '2021-03-06 22:31:28', 2614, 'Groceries', 1, 446.15, 0.48, 'Credit Card', 'Location D', 22, 'Thursday', 15, 8, 181.27, 'Monthly', '2021-06-26 04:42:46', 0.5, 'Location D', 91, 67, 9.27, 17.7, 1, 138.14, 2909.77, 81, 322, 546.48, 168.83, 900.06, 4.68, 'Product C', 'Brand Y', 4.4, 351, 93, 0.29, 'Small', 7.76, 'Blue', 'Metal', '2019-06-30 04:56:40', '2022-04-09 02:59:43', 280, 308, '20% Off', '2021-06-07 12:51:10', '2022-09-07 15:28:25', 'Low', 'Online', 'Returning Customers', 64368, 'City C', 'State Z', 51930, 'City C', 'State Z', 15.51, 'Yes', 'Summer', 'No', 4, 'Yes', 'Low', 27, 'Low', 119),
(577038, 29, 77, 'Male', 'Low', 'No', 7, 'No', 'Single', 1, 'Bachelor''s', 'Retired', '2021-03-27 13:44:19', 4642, 'Clothing', 5, 833.11, 0.32, 'Credit Card', 'Location C', 10, 'Monday', 46, 4, 78.13, 'Daily', '2021-03-10 18:14:41', 0.34, 'Location B', 42, 47, 6.73, 473.87, 8, 96.61, 1459.27, 8, 354, 921.71, 940.9, 214.97, 4.8, 'Product C', 'Brand Y', 2.9, 992, 81, 0.17, 'Large', 6.75, 'Black', 'Glass', '2018-05-27 19:33:06', '2023-05-16 01:43:05', 148, 334, '20% Off', '2021-07-30 18:47:36', '2022-04-23 15:15:10', 'Low', 'Online', 'Returning Customers', 49343, 'City C', 'State Z', 11267, 'City D', 'State X', 85.14, 'Yes', 'Winter', 'No', 3, 'Yes', 'Medium', 68, 'Low', 284),
(130179, 30, 38, 'Female', 'Low', 'Yes', 5, 'No', 'Divorced', 2, 'High School', 'Unemployed', '2021-08-24 16:23:51', 3121, 'Toys', 6, 101.91, 0.2, 'Mobile Payment', 'Location A', 22, 'Monday', 45, 9, 181.81, 'Weekly', '2021-11-04 23:39:10', 0.48, 'Location C', 30, 81, 6.07, 278.66, 1, 579.21, 2767.61, 93, 252, 875.62, 160.62, 587.34, 7.83, 'Product A', 'Brand X', 4.2, 486, 53, 0.48, 'Medium', 3.39, 'Green', 'Wood', '2018-05-24 10:35:11', '2023-01-22 09:39:31', 293, 283, '20% Off', '2021-01-25 18:14:45', '2022-03-01 21:07:49', 'High', 'In-store', 'Returning Customers', 66903, 'City C', 'State Y', 51517, 'City A', 'State Z', 53.04, 'Yes', 'Fall', 'Yes', 0, 'Yes', 'Low', 42, 'Medium', 39),
(914952, 31, 50, 'Male', 'Low', 'Yes', 4, 'Yes', 'Married', 4, 'PhD', 'Self-Employed', '2021-08-17 14:09:33', 2843, 'Toys', 5, 338.22, 0.01, 'Cash', 'Location A', 10, 'Monday', 24, 10, 160.34, 'Monthly', '2021-05-18 05:17:41', 0.06, 'Location B', 8, 54, 1.38, 118.2, 5, 309.29, 3464.48, 23, 448, 892.7, 700.18, 361.75, 9.31, 'Product D', 'Brand X', 4.5, 312, 45, 0.03, 'Large', 5.97, 'Green', 'Wood', '2018-12-20 18:32:16', '2023-12-19 17:14:59', 157, 416, 'Buy One Get One Free', '2021-04-27 15:07:17', '2022-05-09 11:14:20', 'Medium', 'Social Media', 'Returning Customers', 67111, 'City C', 'State Y', 31830, 'City D', 'State Y', 80.29, 'Yes', 'Spring', 'No', 8, 'No', 'Low', 40, 'Low', 173),
(901113, 32, 29, 'Other', 'Medium', 'No', 3, 'No', 'Married', 0, 'Bachelor''s', 'Employed', '2020-11-15 08:56:17', 3338, 'Electronics', 5, 15.89, 0.42, 'Mobile Payment', 'Location D', 17, 'Wednesday', 52, 7, 14.02, 'Daily', '2021-08-05 02:36:32', 0.15, 'Location B', 99, 7, 4.58, 182.56, 4, 360.44, 5059.33, 68, 290, 472.77, 200.52, 860.59, 8.57, 'Product A', 'Brand Y', 1.4, 385, 84, 0.06, 'Large', 4.75, 'White', 'Glass', '2019-03-26 14:34:28', '2022-05-07 17:07:47', 265, 282, 'Flash Sale', '2021-01-22 04:02:24', '2022-06-19 02:26:06', 'Low', 'In-store', 'New Customers', 61623, 'City D', 'State X', 39063, 'City B', 'State Z', 93.03, 'Yes', 'Summer', 'Yes', 16, 'No', 'High', 50, 'Medium', 223),
(523222, 33, 75, 'Other', 'High', 'No', 9, 'Yes', 'Single', 0, 'High School', 'Self-Employed', '2021-12-06 21:43:03', 4854, 'Groceries', 9, 134.44, 0.38, 'Cash', 'Location B', 17, 'Monday', 20, 12, 357.02, 'Weekly', '2021-02-27 18:54:13', 0.41, 'Location D', 48, 61, 3.82, 136.95, 4, 991.22, 6662.93, 75, 431, 726.46, 451.1, 812.88, 4.42, 'Product D', 'Brand Y', 4.3, 838, 13, 0.3, 'Medium', 9.59, 'Green', 'Plastic', '2019-09-13 07:55:07', '2023-03-11 19:06:32', 252, 269, 'Flash Sale', '2021-11-12 05:58:16', '2022-06-10 01:31:59', 'High', 'In-store', 'New Customers', 33297, 'City B', 'State Z', 67879, 'City A', 'State Z', 34.62, 'No', 'Summer', 'Yes', 15, 'No', 'Low', 99, 'Low', 16),
(530534, 34, 39, 'Female', 'High', 'Yes', 0, 'Yes', 'Divorced', 0, 'Master''s', 'Unemployed', '2020-05-08 05:45:31', 8507, 'Furniture', 4, 728.02, 0.02, 'Mobile Payment', 'Location A', 20, 'Friday', 16, 4, 481.38, 'Yearly', '2021-07-06 13:17:09', 0.06, 'Location D', 41, 72, 8.74, 415.71, 6, 323.2, 9816.39, 11, 296, 381.69, 321.45, 493.08, 4.55, 'Product A', 'Brand X', 1.0, 330, 2, 0.22, 'Medium', 6.75, 'Green', 'Plastic', '2019-09-19 10:14:11', '2022-12-02 10:27:26', 28, 407, 'Flash Sale', '2021-06-04 11:16:45', '2022-10-18 02:50:42', 'Medium', 'In-store', 'Returning Customers', 26320, 'City D', 'State X', 73769, 'City B', 'State Y', 90.74, 'No', 'Spring', 'Yes', 7, 'No', 'Low', 91, 'High', 358),
(338878, 35, 78, 'Other', 'Low', 'No', 1, 'No', 'Single', 3, 'Bachelor''s', 'Employed', '2020-04-15 03:15:37', 1067, 'Electronics', 9, 129.03, 0.23, 'Debit Card', 'Location B', 10, 'Tuesday', 38, 11, 411.66, 'Daily', '2021-06-08 16:30:47', 0.04, 'Location B', 84, 37, 2.86, 245.76, 8, 340.0, 4831.51, 55, 98, 597.08, 448.33, 255.5, 3.76, 'Product A', 'Brand X', 3.5, 354, 72, 0.34, 'Medium', 8.85, 'Red', 'Plastic', '2018-01-07 03:47:49', '2023-05-29 07:17:37', 30, 670, '20% Off', '2021-02-25 21:41:42', '2022-10-04 03:39:11', 'Low', 'Online', 'Returning Customers', 94542, 'City A', 'State Y', 27674, 'City D', 'State Z', 32.74, 'No', 'Winter', 'No', 17, 'Yes', 'Low', 7, 'High', 162),
(431082, 36, 61, 'Other', 'Low', 'Yes', 0, 'Yes', 'Married', 4, 'Bachelor''s', 'Self-Employed', '2021-11-24 02:47:47', 8037, 'Furniture', 5, 422.37, 0.33, 'Mobile Payment', 'Location D', 12, 'Sunday', 21, 12, 467.08, 'Weekly', '2021-06-15 08:09:18', 0.14, 'Location B', 68, 80, 3.21, 11.47, 0, 96.78, 7063.64, 23, 189, 87.51, 201.0, 395.98, 6.96, 'Product B', 'Brand X', 3.1, 913, 43, 0.39, 'Medium', 0.99, 'Green', 'Metal', '2018-07-11 19:10:01', '2022-03-11 22:32:34', 23, 711, '20% Off', '2021-04-29 15:26:24', '2022-05-02 20:58:22', 'Low', 'In-store', 'New Customers', 28124, 'City D', 'State X', 13128, 'City D', 'State X', 61.76, 'No', 'Fall', 'No', 19, 'Yes', 'High', 90, 'High', 274),
(134128, 37, 42, 'Male', 'Low', 'No', 3, 'Yes', 'Married', 3, 'High School', 'Retired', '2021-12-16 06:30:28', 3340, 'Groceries', 6, 113.69, 0.42, 'Mobile Payment', 'Location A', 6, 'Wednesday', 50, 3, 389.46, 'Yearly', '2021-03-20 22:05:07', 0.18, 'Location C', 70, 92, 7.36, 415.77, 0, 154.3, 3387.4, 28, 179, 371.2, 28.91, 419.97, 9.83, 'Product D', 'Brand X', 4.5, 31, 48, 0.35, 'Medium', 4.81, 'Red', 'Wood', '2018-02-27 15:56:22', '2022-02-03 04:00:14', 25, 237, '20% Off', '2021-02-17 06:21:54', '2022-04-13 07:36:45', 'Low', 'Online', 'New Customers', 32593, 'City B', 'State Y', 32473, 'City C', 'State Y', 37.56, 'No', 'Summer', 'Yes', 2, 'Yes', 'Low', 79, 'High', 164),
(561919, 38, 66, 'Other', 'High', 'No', 0, 'Yes', 'Married', 1, 'PhD', 'Employed', '2020-12-08 03:47:48', 4404, 'Electronics', 4, 821.95, 0.26, 'Cash', 'Location C', 11, 'Thursday', 39, 2, 254.4, 'Yearly', '2021-06-22 18:16:10', 0.13, 'Location B', 22, 95, 4.02, 197.03, 2, 761.03, 4817.8, 75, 289, 405.26, 659.53, 348.73, 2.14, 'Product B', 'Brand Z', 1.5, 528, 4, 0.25, 'Medium', 6.79, 'Red', 'Plastic', '2019-02-20 17:40:52', '2023-09-07 20:22:20', 121, 906, 'Flash Sale', '2021-04-11 06:51:06', '2022-02-10 15:06:38', 'High', 'Social Media', 'Returning Customers', 55973, 'City B', 'State Z', 62571, 'City D', 'State Z', 8.43, 'No', 'Fall', 'Yes', 11, 'No', 'High', 63, 'Low', 196),
(713655, 39, 44, 'Male', 'Medium', 'No', 4, 'Yes', 'Divorced', 2, 'High School', 'Unemployed', '2021-12-26 01:38:25', 8280, 'Electronics', 5, 685.73, 0.04, 'Cash', 'Location A', 10, 'Thursday', 49, 3, 31.62, 'Monthly', '2021-08-15 16:23:40', 0.11, 'Location B', 97, 77, 8.66, 310.0, 2, 928.32, 5974.24, 71, 370, 318.75, 713.85, 89.07, 9.2, 'Product D', 'Brand X', 3.2, 133, 48, 0.34, 'Large', 2.86, 'Red', 'Wood', '2018-07-03 20:43:56', '2022-11-02 11:57:01', 209, 821, '20% Off', '2021-01-11 04:12:07', '2022-08-21 16:49:33', 'High', 'Social Media', 'Returning Customers', 62306, 'City D', 'State Y', 42707, 'City A', 'State Y', 72.47, 'No', 'Fall', 'Yes', 10, 'No', 'High', 91, 'Medium', 164),
(687009, 40, 76, 'Other', 'High', 'Yes', 6, 'No', 'Single', 4, 'Master''s', 'Retired', '2020-10-09 15:59:46', 7704, 'Clothing', 4, 597.0, 0.03, 'Debit Card', 'Location B', 7, 'Friday', 12, 3, 28.56, 'Daily', '2021-10-31 05:40:56', 0.2, 'Location A', 68, 7, 6.73, 123.55, 3, 261.36, 9021.37, 60, 281, 533.8, 121.39, 333.03, 0.71, 'Product C', 'Brand Z', 4.7, 595, 99, 0.06, 'Small', 6.88, 'Blue', 'Wood', '2019-01-06 00:16:51', '2022-10-08 16:08:43', 84, 805, 'Buy One Get One Free', '2021-10-31 21:43:29', '2022-07-23 22:21:22', 'Medium', 'Social Media', 'New Customers', 26972, 'City C', 'State X', 57351, 'City A', 'State Y', 36.49, 'Yes', 'Spring', 'No', 19, 'Yes', 'Medium', 7, 'Low', 362),
(140525, 41, 59, 'Male', 'High', 'No', 2, 'No', 'Married', 2, 'PhD', 'Employed', '2021-01-30 15:29:06', 8199, 'Electronics', 6, 172.07, 0.4, 'Credit Card', 'Location B', 12, 'Friday', 12, 1, 217.44, 'Yearly', '2021-05-18 07:01:22', 0.11, 'Location B', 47, 91, 6.36, 21.8, 7, 244.95, 9144.04, 36, 321, 40.19, 317.76, 24.52, 5.64, 'Product D', 'Brand X', 3.2, 690, 6, 0.17, 'Large', 2.79, 'Red', 'Metal', '2018-06-29 03:11:43', '2023-10-12 10:23:19', 323, 127, '20% Off', '2021-04-23 18:12:58', '2022-02-03 13:57:01', 'Medium', 'Social Media', 'New Customers', 17351, 'City D', 'State Y', 20121, 'City D', 'State Y', 34.38, 'Yes', 'Spring', 'Yes', 11, 'Yes', 'Medium', 50, 'High', 172),
(882032, 42, 45, 'Male', 'High', 'Yes', 4, 'Yes', 'Married', 2, 'Master''s', 'Self-Employed', '2020-01-09 04:08:07', 1992, 'Groceries', 5, 632.41, 0.09, 'Cash', 'Location D', 8, 'Friday', 34, 11, 324.08, 'Monthly', '2021-02-26 12:36:34', 0.29, 'Location A', 15, 12, 3.78, 78.18, 5, 691.7, 5728.99, 76, 261, 958.42, 551.81, 987.42, 4.21, 'Product A', 'Brand X', 4.3, 932, 77, 0.08, 'Small', 7.53, 'Black', 'Metal', '2019-01-11 20:28:46', '2023-04-16 07:13:00', 364, 635, '20% Off', '2021-08-24 06:48:57', '2022-10-24 09:26:40', 'Low', 'Social Media', 'Returning Customers', 67043, 'City A', 'State X', 64985, 'City C', 'State Y', 87.36, 'Yes', 'Spring', 'No', 4, 'No', 'Medium', 97, 'Low', 216),
(347224, 43, 77, 'Other', 'High', 'Yes', 3, 'No', 'Single', 1, 'PhD', 'Self-Employed', '2020-08-12 15:04:46', 2761, 'Furniture', 7, 52.47, 0.07, 'Debit Card', 'Location D', 11, 'Thursday', 14, 4, 171.04, 'Monthly', '2021-06-13 04:50:34', 0.15, 'Location A', 47, 80, 9.45, 350.34, 8, 107.05, 3526.23, 76, 498, 930.2, 689.46, 388.1, 2.19, 'Product A', 'Brand Y', 4.5, 960, 64, 0.41, 'Large', 8.51, 'White', 'Wood', '2019-10-14 21:37:20', '2023-08-22 06:59:56', 30, 726, 'Flash Sale', '2021-04-02 12:09:21', '2022-07-05 11:10:25', 'Medium', 'Social Media', 'Returning Customers', 62751, 'City D', 'State Y', 24877, 'City A', 'State Z', 91.66, 'Yes', 'Fall', 'No', 9, 'No', 'High', 37, 'Medium', 192),
(788407, 44, 33, 'Other', 'Medium', 'Yes', 8, 'Yes', 'Divorced', 3, 'PhD', 'Employed', '2021-09-19 01:35:46', 2771, 'Furniture', 8, 175.74, 0.3, 'Credit Card', 'Location A', 17, 'Wednesday', 24, 11, 364.96, 'Daily', '2021-04-20 22:03:42', 0.08, 'Location C', 68, 2, 2.91, 185.72, 6, 560.52, 6448.9, 40, 165, 254.38, 619.49, 829.4, 9.24, 'Product C', 'Brand Y', 4.8, 147, 9, 0.16, 'Large', 8.77, 'Blue', 'Metal', '2019-10-09 07:39:21', '2022-05-31 12:52:43', 99, 27, 'Buy One Get One Free', '2021-08-14 09:34:22', '2022-06-18 13:24:44', 'Low', 'In-store', 'Returning Customers', 38995, 'City C', 'State X', 96315, 'City C', 'State Y', 92.02, 'No', 'Winter', 'No', 3, 'Yes', 'Medium', 71, 'Medium', 183),
(353965, 45, 32, 'Female', 'High', 'No', 1, 'No', 'Single', 4, 'Master''s', 'Unemployed', '2021-10-14 11:15:13', 9134, 'Electronics', 4, 67.87, 0.07, 'Mobile Payment', 'Location A', 9, 'Wednesday', 4, 3, 247.3, 'Yearly', '2021-01-18 13:08:25', 0.46, 'Location A', 92, 92, 6.82, 24.32, 8, 525.11, 1723.41, 70, 420, 119.32, 151.2, 415.21, 2.12, 'Product B', 'Brand Y', 4.6, 314, 68, 0.45, 'Medium', 2.46, 'Red', 'Metal', '2019-04-22 06:09:12', '2022-03-29 01:19:13', 171, 687, 'Buy One Get One Free', '2021-02-24 03:55:54', '2022-09-20 10:49:24', 'Low', 'In-store', 'Returning Customers', 66432, 'City B', 'State Y', 61544, 'City B', 'State X', 83.61, 'No', 'Fall', 'Yes', 15, 'Yes', 'Medium', 68, 'Low', 206),
(793727, 46, 79, 'Female', 'High', 'Yes', 3, 'No', 'Married', 1, 'Master''s', 'Unemployed', '2020-03-22 16:40:10', 9560, 'Clothing', 6, 377.62, 0.27, 'Cash', 'Location B', 22, 'Monday', 24, 2, 364.83, 'Daily', '2021-05-04 13:04:12', 0.42, 'Location A', 80, 17, 8.28, 150.71, 8, 113.22, 6292.38, 5, 275, 780.08, 24.77, 138.65, 0.35, 'Product D', 'Brand X', 1.2, 626, 6, 0.28, 'Small', 0.53, 'Green', 'Glass', '2018-05-28 06:29:21', '2023-01-18 19:48:23', 189, 241, 'Flash Sale', '2021-09-04 08:01:14', '2022-12-16 00:17:52', 'Low', 'Online', 'Returning Customers', 49394, 'City C', 'State Z', 85895, 'City C', 'State Y', 10.77, 'No', 'Fall', 'No', 9, 'No', 'Medium', 13, 'Low', 70),
(638958, 47, 79, 'Male', 'Low', 'Yes', 5, 'No', 'Married', 0, 'PhD', 'Self-Employed', '2021-06-26 01:57:58', 8917, 'Furniture', 9, 797.62, 0.24, 'Cash', 'Location D', 3, 'Thursday', 31, 4, 168.61, 'Yearly', '2021-05-29 02:41:16', 0.15, 'Location B', 1, 30, 3.22, 180.9, 9, 581.05, 8230.32, 9, 464, 687.47, 944.38, 987.07, 2.02, 'Product D', 'Brand Y', 1.3, 412, 34, 0.04, 'Small', 1.52, 'Blue', 'Metal', '2019-10-23 12:53:32', '2022-04-24 01:46:09', 142, 502, 'Flash Sale', '2021-11-14 17:45:17', '2022-03-06 15:54:18', 'Low', 'In-store', 'New Customers', 64680, 'City D', 'State X', 80680, 'City A', 'State Y', 47.72, 'Yes', 'Fall', 'No', 11, 'No', 'Medium', 31, 'Medium', 209),
(765484, 48, 64, 'Male', 'Low', 'No', 3, 'Yes', 'Single', 0, 'PhD', 'Unemployed', '2020-07-16 08:00:45', 8087, 'Groceries', 8, 719.79, 0.13, 'Cash', 'Location B', 20, 'Friday', 47, 7, 399.38, 'Weekly', '2021-05-27 21:53:00', 0.13, 'Location A', 19, 50, 9.25, 459.58, 0, 350.27, 8729.63, 59, 196, 646.09, 339.8, 71.69, 6.48, 'Product B', 'Brand Z', 1.5, 928, 95, 0.38, 'Small', 4.46, 'Black', 'Glass', '2019-12-24 23:09:39', '2023-03-21 03:35:15', 234, 877, 'Flash Sale', '2021-04-08 20:52:06', '2022-11-15 05:52:17', 'Low', 'In-store', 'New Customers', 10997, 'City A', 'State X', 53852, 'City C', 'State X', 70.98, 'No', 'Spring', 'No', 13, 'Yes', 'High', 43, 'Low', 229),
(56524, 49, 79, 'Other', 'Low', 'No', 9, 'No', 'Married', 0, 'PhD', 'Self-Employed', '2021-10-15 20:32:41', 6803, 'Groceries', 6, 807.22, 0.46, 'Debit Card', 'Location C', 10, 'Tuesday', 14, 10, 95.48, 'Weekly', '2021-04-05 11:32:25', 0.25, 'Location C', 94, 17, 6.0, 272.65, 0, 979.78, 1558.77, 66, 51, 345.78, 214.71, 544.48, 0.44, 'Product B', 'Brand Z', 3.5, 101, 17, 0.06, 'Small', 1.18, 'White', 'Wood', '2018-09-20 04:21:49', '2022-08-22 01:19:22', 211, 444, '20% Off', '2021-05-01 12:09:56', '2022-12-03 21:08:23', 'Low', 'Social Media', 'Returning Customers', 43560, 'City A', 'State X', 73157, 'City D', 'State Y', 77.18, 'No', 'Spring', 'Yes', 15, 'Yes', 'High', 7, 'Low', 306),
(190282, 50, 68, 'Male', 'Medium', 'Yes', 0, 'No', 'Single', 1, 'PhD', 'Employed', '2021-10-18 12:34:53', 7111, 'Toys', 3, 810.19, 0.11, 'Mobile Payment', 'Location C', 20, 'Sunday', 44, 3, 425.46, 'Daily', '2021-08-19 21:06:45', 0.34, 'Location D', 25, 94, 6.35, 270.64, 7, 277.97, 429.84, 30, 444, 516.4, 228.62, 605.55, 2.13, 'Product A', 'Brand Z', 1.9, 187, 69, 0.1, 'Medium', 2.08, 'Blue', 'Metal', '2018-04-16 01:08:44', '2023-05-11 01:01:12', 180, 60, 'Buy One Get One Free', '2021-02-18 14:08:58', '2022-12-18 07:16:56', 'High', 'In-store', 'New Customers', 71882, 'City B', 'State Y', 57827, 'City C', 'State Z', 13.83, 'Yes', 'Winter', 'Yes', 15, 'No', 'High', 92, 'High', 237),
(676826, 51, 61, 'Female', 'Medium', 'Yes', 2, 'No', 'Divorced', 0, 'Master''s', 'Self-Employed', '2021-08-20 11:07:43', 3603, 'Toys', 4, 646.55, 0.18, 'Debit Card', 'Location A', 6, 'Monday', 25, 7, 80.52, 'Monthly', '2021-02-15 08:14:01', 0.35, 'Location A', 54, 55, 4.23, 454.29, 1, 874.34, 8147.34, 29, 318, 111.29, 831.76, 696.82, 2.49, 'Product D', 'Brand Y', 4.0, 37, 12, 0.22, 'Medium', 7.22, 'Green', 'Glass', '2019-01-11 22:49:41', '2022-03-08 15:45:10', 274, 885, 'Flash Sale', '2021-08-11 13:40:27', '2022-03-04 07:25:54', 'High', 'In-store', 'New Customers', 24662, 'City C', 'State Z', 10303, 'City D', 'State Y', 9.46, 'No', 'Spring', 'Yes', 10, 'Yes', 'High', 10, 'Medium', 300),
(70048, 52, 72, 'Male', 'Medium', 'Yes', 8, 'Yes', 'Married', 1, 'Master''s', 'Self-Employed', '2021-05-09 19:43:19', 8618, 'Electronics', 3, 422.91, 0.06, 'Credit Card', 'Location A', 11, 'Wednesday', 23, 4, 499.91, 'Weekly', '2021-10-08 17:49:04', 0.16, 'Location B', 23, 35, 4.3, 276.41, 3, 541.0, 7953.11, 30, 447, 644.05, 208.02, 833.51, 2.13, 'Product C', 'Brand X', 1.7, 823, 59, 0.2, 'Large', 7.19, 'Red', 'Wood', '2018-11-06 04:59:01', '2022-02-08 23:58:49', 63, 275, 'Flash Sale', '2021-08-30 02:00:13', '2022-01-04 03:56:40', 'High', 'In-store', 'Returning Customers', 90106, 'City B', 'State X', 69563, 'City D', 'State X', 85.41, 'Yes', 'Winter', 'Yes', 11, 'No', 'Medium', 22, 'Low', 203),
(906076, 53, 69, 'Male', 'High', 'Yes', 5, 'No', 'Married', 1, 'High School', 'Employed', '2020-02-03 18:52:19', 8973, 'Furniture', 1, 850.68, 0.15, 'Mobile Payment', 'Location B', 13, 'Sunday', 29, 4, 380.77, 'Yearly', '2021-05-15 20:39:23', 0.21, 'Location A', 7, 79, 1.97, 256.48, 9, 149.25, 566.77, 94, 328, 654.18, 519.78, 772.18, 6.36, 'Product B', 'Brand Y', 4.6, 123, 70, 0.32, 'Small', 0.8, 'Blue', 'Metal', '2018-12-22 07:01:16', '2022-07-09 03:15:11', 35, 567, '20% Off', '2021-06-20 04:01:57', '2022-11-29 10:47:35', 'Low', 'In-store', 'New Customers', 73957, 'City C', 'State Z', 32899, 'City A', 'State Y', 62.2, 'Yes', 'Winter', 'Yes', 0, 'Yes', 'Low', 47, 'High', 81),
(927481, 54, 74, 'Male', 'Low', 'No', 9, 'Yes', 'Divorced', 1, 'Bachelor''s', 'Self-Employed', '2021-03-16 20:46:16', 2834, 'Clothing', 9, 561.83, 0.18, 'Debit Card', 'Location D', 1, 'Saturday', 10, 11, 201.76, 'Weekly', '2021-08-02 12:35:37', 0.46, 'Location A', 98, 10, 2.81, 204.1, 9, 478.46, 1530.61, 6, 396, 929.23, 426.45, 330.11, 4.4, 'Product D', 'Brand Y', 1.6, 77, 38, 0.26, 'Small', 4.7, 'Red', 'Wood', '2018-08-09 05:00:39', '2023-09-27 13:13:43', 334, 943, 'Buy One Get One Free', '2021-11-01 12:50:58', '2022-12-25 12:18:34', 'Medium', 'Social Media', 'Returning Customers', 78757, 'City D', 'State X', 99542, 'City C', 'State Z', 75.94, 'Yes', 'Fall', 'Yes', 18, 'Yes', 'Low', 26, 'Medium', 67),
(199602, 55, 20, 'Male', 'High', 'No', 6, 'No', 'Single', 1, 'Bachelor''s', 'Retired', '2020-07-27 17:05:06', 6664, 'Clothing', 2, 226.54, 0.37, 'Debit Card', 'Location A', 15, 'Tuesday', 11, 8, 22.74, 'Weekly', '2021-07-29 16:58:32', 0.22, 'Location B', 66, 22, 1.66, 431.97, 7, 482.75, 5650.68, 35, 466, 747.64, 15.4, 178.9, 5.05, 'Product D', 'Brand X', 2.4, 639, 98, 0.15, 'Medium', 8.07, 'White', 'Wood', '2019-04-20 11:06:10', '2022-05-03 00:18:00', 99, 154, 'Buy One Get One Free', '2021-05-14 22:58:59', '2022-08-10 19:58:46', 'Medium', 'Online', 'Returning Customers', 55287, 'City C', 'State Y', 77520, 'City C', 'State X', 42.44, 'Yes', 'Winter', 'Yes', 11, 'Yes', 'High', 68, 'Medium', 216),
(609390, 56, 54, 'Female', 'Low', 'No', 1, 'Yes', 'Single', 0, 'Bachelor''s', 'Unemployed', '2021-12-27 02:48:18', 1095, 'Toys', 2, 528.3, 0.22, 'Debit Card', 'Location D', 23, 'Saturday', 46, 5, 210.12, 'Monthly', '2021-11-14 13:30:28', 0.08, 'Location A', 49, 2, 5.71, 411.23, 6, 296.55, 3988.94, 62, 171, 965.81, 210.18, 625.58, 3.66, 'Product A', 'Brand X', 2.5, 909, 18, 0.06, 'Large', 2.99, 'Black', 'Wood', '2019-04-10 15:46:37', '2023-06-12 02:28:32', 112, 809, 'Flash Sale', '2021-11-19 17:41:51', '2022-11-30 03:52:18', 'High', 'In-store', 'Returning Customers', 70894, 'City D', 'State X', 70257, 'City A', 'State X', 90.8, 'Yes', 'Fall', 'No', 10, 'No', 'High', 51, 'High', 141),
(250548, 57, 68, 'Other', 'Low', 'Yes', 8, 'No', 'Single', 3, 'High School', 'Retired', '2021-04-30 09:26:17', 4573, 'Electronics', 6, 520.44, 0.15, 'Credit Card', 'Location B', 3, 'Tuesday', 16, 6, 389.24, 'Yearly', '2021-05-13 09:08:08', 0.3, 'Location B', 49, 10, 5.29, 249.95, 7, 201.32, 7023.52, 10, 317, 914.36, 911.34, 733.02, 4.28, 'Product D', 'Brand Y', 3.3, 592, 88, 0.21, 'Large', 1.0, 'Black', 'Glass', '2018-10-02 12:17:59', '2023-11-26 10:51:52', 216, 155, 'Buy One Get One Free', '2021-07-10 15:33:16', '2022-07-11 22:38:14', 'Low', 'In-store', 'Returning Customers', 10347, 'City D', 'State Z', 16969, 'City B', 'State Z', 16.96, 'Yes', 'Spring', 'No', 10, 'Yes', 'High', 67, 'Medium', 218),
(841332, 58, 24, 'Other', 'Low', 'No', 2, 'No', 'Single', 1, 'Master''s', 'Unemployed', '2020-09-13 19:46:28', 4078, 'Furniture', 6, 293.39, 0.14, 'Cash', 'Location A', 14, 'Thursday', 22, 8, 297.64, 'Yearly', '2021-07-15 04:00:17', 0.27, 'Location A', 8, 1, 3.53, 158.09, 0, 717.16, 8234.11, 75, 67, 488.93, 431.86, 369.92, 9.49, 'Product C', 'Brand Y', 1.3, 187, 24, 0.28, 'Small', 3.86, 'Green', 'Metal', '2018-10-11 23:29:13', '2023-08-01 14:41:53', 9, 301, '20% Off', '2021-10-08 14:54:22', '2022-07-29 03:51:24', 'High', 'Online', 'Returning Customers', 39795, 'City B', 'State Y', 47559, 'City A', 'State Z', 51.38, 'Yes', 'Spring', 'Yes', 13, 'Yes', 'Low', 26, 'High', 148),
(965251, 59, 38, 'Male', 'High', 'No', 6, 'No', 'Divorced', 0, 'Bachelor''s', 'Retired', '2021-06-29 05:37:10', 6108, 'Groceries', 2, 376.96, 0.15, 'Credit Card', 'Location C', 6, 'Thursday', 15, 11, 360.68, 'Weekly', '2021-02-18 05:25:12', 0.31, 'Location A', 56, 6, 2.05, 300.6, 4, 516.38, 7492.81, 74, 258, 742.7, 922.23, 880.43, 9.92, 'Product A', 'Brand Z', 3.3, 395, 42, 0.42, 'Medium', 1.03, 'Red', 'Glass', '2019-08-21 09:37:26', '2022-01-27 16:11:06', 35, 123, 'Buy One Get One Free', '2021-01-31 22:39:00', '2022-08-02 14:53:58', 'Low', 'Online', 'Returning Customers', 87812, 'City A', 'State Z', 85311, 'City A', 'State Z', 16.28, 'Yes', 'Spring', 'No', 3, 'Yes', 'Low', 0, 'High', 171),
(115377, 60, 26, 'Female', 'High', 'No', 6, 'No', 'Divorced', 2, 'PhD', 'Self-Employed', '2020-07-23 23:46:36', 83, 'Clothing', 5, 399.04, 0.34, 'Debit Card', 'Location B', 5, 'Sunday', 15, 6, 475.65, 'Monthly', '2021-08-22 03:37:43', 0.49, 'Location C', 45, 0, 2.76, 62.36, 4, 261.12, 8182.9, 6, 285, 54.96, 980.45, 280.07, 8.56, 'Product D', 'Brand Y', 5.0, 768, 1, 0.03, 'Large', 3.73, 'White', 'Glass', '2019-11-27 05:03:40', '2022-05-18 21:30:59', 196, 631, 'Flash Sale', '2021-10-22 09:57:38', '2022-08-05 00:33:21', 'Medium', 'Online', 'New Customers', 98831, 'City B', 'State Y', 13142, 'City C', 'State Z', 75.38, 'No', 'Fall', 'No', 19, 'Yes', 'Low', 57, 'High', 274),
(826251, 61, 56, 'Female', 'Medium', 'No', 3, 'Yes', 'Divorced', 3, 'PhD', 'Employed', '2021-06-29 15:15:34', 9609, 'Toys', 1, 328.0, 0.44, 'Mobile Payment', 'Location C', 15, 'Saturday', 28, 8, 422.91, 'Weekly', '2021-11-23 17:27:21', 0.25, 'Location A', 82, 92, 1.9, 42.39, 5, 720.97, 7578.38, 43, 92, 275.91, 587.16, 354.48, 7.11, 'Product D', 'Brand X', 2.3, 195, 74, 0.4, 'Large', 4.66, 'Red', 'Plastic', '2018-07-28 04:44:14', '2022-08-23 06:46:35', 6, 632, 'Flash Sale', '2021-07-13 12:54:09', '2022-08-10 17:44:17', 'Medium', 'Social Media', 'Returning Customers', 74012, 'City D', 'State Z', 48851, 'City B', 'State Z', 13.62, 'No', 'Fall', 'Yes', 12, 'No', 'High', 66, 'High', 158),
(474880, 62, 35, 'Female', 'High', 'No', 5, 'Yes', 'Divorced', 3, 'PhD', 'Unemployed', '2021-08-28 04:55:00', 3188, 'Toys', 5, 190.8, 0.22, 'Mobile Payment', 'Location A', 8, 'Wednesday', 26, 10, 223.42, 'Yearly', '2021-08-09 00:41:15', 0.39, 'Location D', 68, 52, 8.92, 418.52, 6, 214.13, 5935.52, 31, 197, 837.37, 178.78, 912.9, 1.51, 'Product C', 'Brand X', 1.6, 490, 78, 0.46, 'Medium', 2.43, 'Red', 'Plastic', '2018-04-16 09:00:38', '2022-02-17 22:29:44', 224, 801, '20% Off', '2021-09-26 20:16:56', '2022-12-19 07:10:07', 'Medium', 'Online', 'New Customers', 49612, 'City B', 'State X', 93785, 'City B', 'State Y', 67.36, 'Yes', 'Summer', 'Yes', 7, 'Yes', 'Medium', 74, 'Medium', 160),
(463311, 63, 21, 'Male', 'High', 'Yes', 2, 'No', 'Divorced', 2, 'Bachelor''s', 'Self-Employed', '2021-04-14 09:05:24', 7581, 'Groceries', 7, 656.4, 0.34, 'Mobile Payment', 'Location C', 21, 'Tuesday', 3, 8, 475.59, 'Yearly', '2021-02-01 18:43:21', 0.25, 'Location D', 24, 98, 7.79, 98.36, 3, 986.82, 8290.39, 21, 269, 356.39, 736.4, 914.65, 7.59, 'Product B', 'Brand Y', 1.2, 753, 54, 0.05, 'Small', 9.17, 'Red', 'Glass', '2019-01-27 22:26:05', '2022-09-25 06:10:07', 233, 207, 'Flash Sale', '2021-07-03 13:28:23', '2022-01-15 17:42:04', 'High', 'In-store', 'New Customers', 59175, 'City D', 'State X', 46261, 'City B', 'State Z', 81.24, 'Yes', 'Spring', 'No', 8, 'Yes', 'Low', 30, 'Medium', 234),
(762617, 64, 42, 'Male', 'Medium', 'Yes', 2, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Retired', '2021-04-25 08:04:47', 921, 'Clothing', 2, 796.37, 0.33, 'Cash', 'Location C', 7, 'Wednesday', 30, 10, 340.58, 'Monthly', '2021-07-08 10:44:31', 0.27, 'Location C', 79, 48, 2.66, 424.97, 2, 830.47, 3950.34, 53, 434, 102.01, 620.17, 896.57, 6.77, 'Product A', 'Brand X', 4.5, 196, 4, 0.05, 'Small', 5.66, 'White', 'Glass', '2019-10-24 08:21:43', '2023-03-12 10:01:43', 276, 66, '20% Off', '2021-12-13 03:47:59', '2022-05-21 05:10:54', 'Medium', 'In-store', 'Returning Customers', 10545, 'City D', 'State Z', 81817, 'City C', 'State Y', 15.21, 'No', 'Fall', 'No', 4, 'Yes', 'Medium', 89, 'Medium', 280),
(950120, 65, 77, 'Female', 'Low', 'No', 1, 'No', 'Divorced', 4, 'High School', 'Employed', '2021-11-26 19:49:02', 7151, 'Groceries', 9, 282.33, 0.28, 'Debit Card', 'Location A', 10, 'Monday', 30, 3, 76.57, 'Daily', '2021-01-08 03:12:29', 0.32, 'Location A', 89, 14, 3.64, 477.54, 0, 403.13, 2347.82, 92, 339, 744.5, 374.31, 419.02, 8.03, 'Product A', 'Brand Y', 1.0, 673, 14, 0.43, 'Medium', 0.32, 'Green', 'Wood', '2019-01-03 18:56:12', '2023-06-05 18:01:16', 326, 388, 'Flash Sale', '2021-11-11 08:57:42', '2022-09-24 19:09:12', 'High', 'In-store', 'Returning Customers', 42205, 'City B', 'State Y', 51473, 'City D', 'State Y', 8.24, 'Yes', 'Summer', 'No', 6, 'Yes', 'Medium', 36, 'Low', 84),
(698299, 66, 31, 'Male', 'Low', 'No', 9, 'Yes', 'Married', 4, 'Bachelor''s', 'Unemployed', '2021-02-02 16:52:49', 6224, 'Groceries', 2, 992.41, 0.03, 'Debit Card', 'Location C', 20, 'Tuesday', 35, 2, 104.12, 'Monthly', '2021-01-23 13:46:58', 0.24, 'Location A', 94, 34, 5.7, 438.15, 5, 916.89, 8007.38, 68, 231, 361.36, 213.21, 324.37, 3.61, 'Product A', 'Brand X', 3.6, 19, 14, 0.09, 'Medium', 9.57, 'Black', 'Wood', '2018-09-01 06:37:20', '2023-09-13 02:08:30', 223, 305, 'Flash Sale', '2021-07-08 12:47:05', '2022-05-18 17:33:53', 'Low', 'Social Media', 'New Customers', 59026, 'City C', 'State Z', 29877, 'City C', 'State Z', 17.04, 'No', 'Fall', 'No', 15, 'No', 'Medium', 84, 'Low', 349),
(665356, 67, 67, 'Other', 'High', 'Yes', 7, 'Yes', 'Married', 2, 'PhD', 'Employed', '2021-01-06 13:38:44', 5134, 'Toys', 5, 885.04, 0.16, 'Cash', 'Location C', 11, 'Friday', 13, 6, 238.32, 'Yearly', '2021-12-20 08:00:19', 0.37, 'Location A', 92, 20, 7.6, 162.58, 8, 693.34, 2245.16, 17, 191, 945.35, 520.58, 717.02, 2.76, 'Product B', 'Brand Z', 3.1, 165, 3, 0.4, 'Small', 4.55, 'White', 'Metal', '2019-02-04 10:47:41', '2022-11-25 00:36:25', 177, 689, 'Flash Sale', '2021-12-31 18:17:24', '2022-06-01 09:36:45', 'High', 'In-store', 'Returning Customers', 63036, 'City C', 'State X', 15186, 'City D', 'State X', 74.2, 'No', 'Spring', 'Yes', 3, 'Yes', 'Medium', 68, 'Low', 56),
(918300, 68, 75, 'Other', 'Medium', 'No', 0, 'No', 'Married', 0, 'Bachelor''s', 'Retired', '2020-06-28 19:20:03', 288, 'Clothing', 1, 714.73, 0.2, 'Debit Card', 'Location B', 5, 'Monday', 6, 6, 296.79, 'Monthly', '2021-01-04 03:59:32', 0.24, 'Location B', 56, 41, 5.75, 354.49, 5, 173.68, 1968.28, 13, 306, 12.95, 525.02, 964.71, 6.3, 'Product D', 'Brand Z', 4.1, 90, 11, 0.17, 'Medium', 1.47, 'Red', 'Plastic', '2018-02-06 11:03:38', '2022-08-06 08:16:23', 335, 52, 'Flash Sale', '2021-08-03 00:01:48', '2022-09-21 13:32:07', 'Medium', 'Social Media', 'New Customers', 60429, 'City C', 'State X', 47637, 'City D', 'State X', 51.71, 'No', 'Spring', 'Yes', 5, 'No', 'Low', 30, 'Medium', 8),
(882162, 69, 26, 'Male', 'High', 'Yes', 5, 'No', 'Single', 4, 'High School', 'Retired', '2020-08-06 07:45:12', 5934, 'Toys', 4, 115.54, 0.44, 'Cash', 'Location B', 13, 'Wednesday', 37, 2, 466.77, 'Yearly', '2021-05-01 15:09:15', 0.47, 'Location A', 6, 44, 5.18, 491.31, 0, 165.13, 2715.76, 38, 147, 831.94, 917.7, 282.62, 4.97, 'Product D', 'Brand Z', 1.5, 755, 17, 0.09, 'Medium', 6.13, 'Green', 'Plastic', '2019-09-03 12:10:10', '2022-04-01 07:54:21', 11, 707, '20% Off', '2021-06-19 21:38:04', '2022-06-24 22:13:15', 'Low', 'Online', 'Returning Customers', 26009, 'City A', 'State X', 73517, 'City B', 'State Y', 30.01, 'Yes', 'Summer', 'No', 0, 'No', 'Medium', 83, 'High', 169),
(618082, 70, 43, 'Other', 'Medium', 'No', 7, 'Yes', 'Single', 1, 'Master''s', 'Self-Employed', '2021-06-06 08:02:33', 5166, 'Groceries', 4, 24.05, 0.4, 'Mobile Payment', 'Location D', 6, 'Tuesday', 13, 8, 402.25, 'Weekly', '2021-04-27 23:25:36', 0.13, 'Location A', 30, 97, 3.2, 414.53, 5, 416.4, 885.22, 2, 384, 90.53, 991.4, 786.11, 3.37, 'Product C', 'Brand Y', 3.5, 630, 56, 0.35, 'Large', 0.76, 'Green', 'Plastic', '2018-04-02 06:09:07', '2023-12-04 16:54:31', 254, 647, 'Flash Sale', '2021-11-23 15:49:55', '2022-12-01 10:28:53', 'High', 'In-store', 'New Customers', 88376, 'City A', 'State Y', 44782, 'City C', 'State X', 91.49, 'No', 'Summer', 'Yes', 14, 'Yes', 'Medium', 98, 'Medium', 224),
(404135, 71, 70, 'Other', 'Low', 'Yes', 9, 'Yes', 'Divorced', 0, 'High School', 'Self-Employed', '2021-07-19 04:42:57', 616, 'Electronics', 5, 418.45, 0.35, 'Credit Card', 'Location A', 8, 'Saturday', 8, 12, 461.58, 'Yearly', '2021-09-03 04:39:26', 0.16, 'Location A', 58, 82, 5.73, 170.94, 3, 60.89, 8398.68, 33, 130, 503.83, 365.71, 361.32, 3.87, 'Product D', 'Brand X', 3.1, 67, 73, 0.26, 'Large', 4.69, 'White', 'Metal', '2019-11-10 16:44:03', '2022-04-16 04:16:38', 67, 568, 'Buy One Get One Free', '2021-02-25 20:15:04', '2022-05-27 14:44:10', 'Low', 'Online', 'Returning Customers', 51383, 'City B', 'State X', 29311, 'City D', 'State Y', 31.11, 'Yes', 'Spring', 'No', 18, 'No', 'High', 71, 'Low', 39),
(808093, 72, 19, 'Male', 'High', 'Yes', 0, 'No', 'Married', 2, 'PhD', 'Retired', '2021-01-04 01:59:07', 7791, 'Groceries', 7, 643.99, 0.07, 'Mobile Payment', 'Location C', 12, 'Friday', 4, 3, 142.44, 'Daily', '2021-06-01 13:33:46', 0.31, 'Location C', 4, 58, 3.7, 54.92, 2, 156.77, 8076.04, 42, 151, 653.5, 793.97, 49.6, 9.44, 'Product C', 'Brand Z', 2.9, 979, 30, 0.22, 'Small', 1.81, 'Red', 'Plastic', '2019-07-03 08:17:45', '2022-07-19 14:09:45', 94, 302, 'Flash Sale', '2021-03-06 10:56:45', '2022-11-03 07:23:37', 'Low', 'Online', 'New Customers', 64436, 'City D', 'State Y', 23632, 'City B', 'State Y', 14.49, 'No', 'Winter', 'No', 1, 'No', 'Medium', 60, 'High', 285),
(301633, 73, 37, 'Female', 'Low', 'No', 4, 'Yes', 'Single', 4, 'Bachelor''s', 'Retired', '2020-08-27 04:13:17', 8727, 'Groceries', 8, 629.13, 0.48, 'Credit Card', 'Location A', 19, 'Monday', 10, 3, 470.47, 'Yearly', '2021-07-26 11:58:59', 0.34, 'Location A', 87, 93, 9.4, 386.44, 5, 570.38, 3604.71, 40, 310, 923.93, 962.81, 114.24, 9.77, 'Product B', 'Brand Z', 4.4, 740, 82, 0.12, 'Medium', 9.56, 'Black', 'Wood', '2019-07-14 21:11:00', '2022-12-19 18:23:27', 203, 251, 'Flash Sale', '2021-02-08 22:54:05', '2022-02-06 07:35:39', 'Medium', 'Social Media', 'Returning Customers', 19184, 'City A', 'State Z', 76892, 'City C', 'State Y', 62.12, 'No', 'Summer', 'Yes', 6, 'No', 'Low', 71, 'Low', 186),
(80236, 74, 45, 'Other', 'Medium', 'Yes', 2, 'Yes', 'Single', 4, 'Master''s', 'Self-Employed', '2021-08-26 20:05:13', 4881, 'Toys', 8, 10.18, 0.06, 'Credit Card', 'Location D', 22, 'Thursday', 7, 3, 199.54, 'Daily', '2021-10-05 19:13:53', 0.31, 'Location A', 48, 41, 3.46, 234.2, 9, 290.48, 1072.21, 33, 216, 97.6, 215.7, 922.89, 1.37, 'Product D', 'Brand Y', 2.3, 771, 27, 0.28, 'Medium', 2.16, 'Green', 'Glass', '2018-04-10 20:04:47', '2023-06-28 23:51:17', 255, 674, 'Flash Sale', '2021-09-02 16:18:33', '2022-02-06 01:50:47', 'Low', 'In-store', 'Returning Customers', 14576, 'City C', 'State X', 52230, 'City D', 'State Z', 31.14, 'Yes', 'Spring', 'Yes', 18, 'Yes', 'Low', 64, 'High', 202),
(932583, 75, 64, 'Male', 'High', 'Yes', 3, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Retired', '2021-08-30 04:36:00', 4186, 'Clothing', 3, 839.66, 0.24, 'Credit Card', 'Location D', 21, 'Saturday', 12, 6, 96.89, 'Daily', '2021-02-13 00:29:05', 0.32, 'Location D', 74, 43, 6.84, 449.3, 8, 693.63, 3574.21, 43, 458, 253.67, 747.01, 325.05, 3.94, 'Product C', 'Brand Z', 4.7, 359, 48, 0.15, 'Small', 9.77, 'Red', 'Plastic', '2019-08-10 23:29:10', '2022-09-28 05:26:41', 264, 54, '20% Off', '2021-06-27 14:07:41', '2022-01-06 10:18:42', 'Low', 'In-store', 'New Customers', 72244, 'City C', 'State Y', 68310, 'City A', 'State X', 68.03, 'No', 'Spring', 'Yes', 17, 'Yes', 'Low', 13, 'Low', 194),
(998223, 76, 77, 'Male', 'Low', 'Yes', 5, 'Yes', 'Divorced', 1, 'Bachelor''s', 'Retired', '2020-12-09 16:32:21', 6054, 'Furniture', 2, 210.56, 0.38, 'Mobile Payment', 'Location C', 10, 'Thursday', 19, 5, 464.58, 'Weekly', '2021-10-09 17:57:51', 0.1, 'Location D', 11, 91, 4.0, 377.48, 4, 301.83, 5243.37, 69, 110, 632.65, 153.98, 465.99, 8.29, 'Product A', 'Brand Y', 4.6, 171, 68, 0.17, 'Large', 8.32, 'White', 'Glass', '2019-02-12 11:48:28', '2022-09-16 15:09:35', 260, 296, 'Buy One Get One Free', '2021-09-09 12:55:43', '2022-11-11 11:04:11', 'Low', 'In-store', 'New Customers', 78941, 'City B', 'State Z', 85269, 'City D', 'State Z', 7.11, 'Yes', 'Fall', 'No', 2, 'No', 'Medium', 34, 'High', 28),
(780035, 77, 24, 'Other', 'High', 'No', 8, 'Yes', 'Single', 3, 'Bachelor''s', 'Retired', '2021-12-16 07:06:15', 1675, 'Toys', 3, 778.71, 0.4, 'Mobile Payment', 'Location A', 1, 'Sunday', 49, 10, 82.73, 'Yearly', '2021-05-22 11:39:40', 0.38, 'Location C', 11, 46, 1.82, 104.47, 3, 11.81, 3047.47, 50, 161, 293.12, 834.96, 151.78, 0.29, 'Product A', 'Brand Z', 4.4, 686, 84, 0.23, 'Small', 3.31, 'White', 'Metal', '2019-08-05 10:54:38', '2023-11-19 04:55:04', 69, 748, '20% Off', '2021-08-19 11:01:34', '2022-12-27 16:03:34', 'High', 'Social Media', 'Returning Customers', 14018, 'City C', 'State X', 84503, 'City B', 'State X', 31.24, 'Yes', 'Winter', 'No', 6, 'Yes', 'High', 77, 'High', 29),
(333702, 78, 61, 'Other', 'Medium', 'No', 0, 'Yes', 'Divorced', 4, 'Bachelor''s', 'Employed', '2021-06-12 12:22:52', 6825, 'Furniture', 7, 204.16, 0.25, 'Mobile Payment', 'Location D', 4, 'Sunday', 50, 9, 276.73, 'Daily', '2021-01-22 18:16:43', 0.16, 'Location B', 5, 78, 4.96, 473.39, 9, 762.56, 1612.8, 21, 208, 553.23, 168.73, 705.63, 4.4, 'Product B', 'Brand Y', 4.8, 128, 17, 0.27, 'Large', 5.51, 'White', 'Wood', '2019-03-22 12:25:47', '2022-07-15 04:18:05', 252, 806, '20% Off', '2021-10-02 03:45:53', '2022-01-25 13:41:54', 'High', 'Online', 'New Customers', 37334, 'City C', 'State X', 40441, 'City B', 'State Y', 71.11, 'Yes', 'Winter', 'Yes', 4, 'No', 'Low', 82, 'High', 167),
(155620, 79, 78, 'Female', 'High', 'No', 3, 'Yes', 'Divorced', 3, 'Master''s', 'Retired', '2021-11-12 08:53:21', 5553, 'Furniture', 5, 875.72, 0.3, 'Credit Card', 'Location C', 5, 'Tuesday', 39, 4, 172.39, 'Yearly', '2021-02-04 12:28:36', 0.34, 'Location D', 33, 32, 7.12, 100.51, 0, 475.51, 7474.38, 56, 38, 550.81, 368.71, 757.45, 5.15, 'Product C', 'Brand Z', 2.2, 527, 44, 0.33, 'Small', 2.38, 'Red', 'Wood', '2019-01-05 07:27:25', '2022-05-05 05:39:08', 349, 354, 'Flash Sale', '2021-09-28 12:50:05', '2022-05-23 07:35:36', 'Medium', 'In-store', 'Returning Customers', 24625, 'City D', 'State X', 99033, 'City B', 'State Z', 29.21, 'No', 'Winter', 'No', 13, 'Yes', 'High', 80, 'Medium', 82),
(826235, 80, 25, 'Other', 'High', 'No', 6, 'No', 'Divorced', 1, 'Bachelor''s', 'Retired', '2021-06-04 01:52:28', 931, 'Groceries', 2, 565.83, 0.11, 'Debit Card', 'Location D', 8, 'Thursday', 29, 4, 184.88, 'Weekly', '2021-06-29 13:30:18', 0.43, 'Location A', 13, 36, 9.23, 493.69, 5, 309.59, 5801.79, 34, 424, 885.0, 444.38, 725.27, 5.99, 'Product B', 'Brand X', 1.5, 364, 75, 0.02, 'Small', 9.38, 'White', 'Metal', '2018-07-04 12:47:25', '2022-05-16 23:54:03', 263, 382, 'Flash Sale', '2021-08-13 19:41:12', '2022-05-02 20:40:34', 'High', 'Social Media', 'Returning Customers', 82567, 'City C', 'State Z', 26935, 'City A', 'State Z', 11.09, 'No', 'Winter', 'Yes', 10, 'No', 'Low', 36, 'Low', 354),
(571042, 81, 64, 'Other', 'High', 'No', 1, 'No', 'Married', 1, 'Bachelor''s', 'Self-Employed', '2021-10-28 00:40:46', 3064, 'Groceries', 2, 641.25, 0.07, 'Debit Card', 'Location B', 20, 'Saturday', 13, 10, 333.91, 'Weekly', '2021-12-09 02:07:05', 0.06, 'Location A', 45, 95, 6.22, 124.72, 7, 537.67, 8942.48, 32, 362, 542.18, 373.29, 60.66, 7.93, 'Product C', 'Brand X', 1.6, 193, 73, 0.36, 'Large', 7.07, 'White', 'Metal', '2019-10-19 03:34:10', '2023-03-01 21:44:00', 75, 209, 'Flash Sale', '2021-08-28 07:27:00', '2022-11-14 06:37:50', 'Low', 'Social Media', 'New Customers', 16272, 'City B', 'State X', 88996, 'City B', 'State Y', 88.54, 'Yes', 'Winter', 'No', 17, 'Yes', 'Medium', 2, 'Low', 290),
(822466, 82, 52, 'Other', 'Medium', 'Yes', 4, 'No', 'Married', 2, 'Master''s', 'Self-Employed', '2020-09-05 04:18:38', 9549, 'Furniture', 3, 700.06, 0.28, 'Credit Card', 'Location B', 16, 'Thursday', 10, 12, 97.24, 'Yearly', '2021-06-05 17:53:59', 0.12, 'Location A', 79, 54, 7.35, 440.34, 2, 18.63, 5823.9, 85, 68, 10.82, 211.16, 728.77, 1.85, 'Product A', 'Brand Y', 1.5, 674, 32, 0.28, 'Small', 2.89, 'Black', 'Wood', '2019-01-25 05:08:37', '2023-08-15 12:41:12', 180, 350, '20% Off', '2021-04-03 20:18:45', '2022-11-04 09:18:26', 'High', 'In-store', 'New Customers', 23663, 'City B', 'State Y', 69226, 'City A', 'State Z', 41.39, 'Yes', 'Spring', 'Yes', 1, 'No', 'Low', 69, 'High', 45),
(571703, 83, 31, 'Female', 'High', 'Yes', 1, 'Yes', 'Married', 2, 'High School', 'Unemployed', '2020-08-02 05:50:42', 856, 'Furniture', 3, 573.09, 0.37, 'Credit Card', 'Location D', 1, 'Wednesday', 41, 1, 405.22, 'Daily', '2021-10-01 11:07:47', 0.41, 'Location C', 93, 99, 3.01, 455.47, 6, 790.01, 3963.3, 85, 221, 351.62, 325.65, 407.82, 7.46, 'Product A', 'Brand Z', 3.1, 287, 81, 0.12, 'Medium', 3.57, 'Green', 'Plastic', '2019-05-06 08:33:06', '2023-01-06 00:05:02', 232, 459, 'Buy One Get One Free', '2021-10-04 22:29:25', '2022-05-30 07:13:01', 'High', 'Online', 'New Customers', 41100, 'City C', 'State Y', 14455, 'City B', 'State X', 65.3, 'Yes', 'Winter', 'No', 18, 'No', 'Medium', 58, 'Medium', 162),
(148376, 84, 34, 'Male', 'Medium', 'Yes', 0, 'Yes', 'Divorced', 2, 'PhD', 'Retired', '2020-03-21 15:30:10', 8854, 'Toys', 1, 416.13, 0.33, 'Mobile Payment', 'Location D', 15, 'Thursday', 20, 12, 445.33, 'Daily', '2021-07-14 17:19:59', 0.22, 'Location C', 48, 6, 9.21, 168.46, 7, 822.33, 8222.31, 16, 129, 629.88, 954.26, 129.99, 3.76, 'Product B', 'Brand Y', 1.8, 775, 50, 0.0, 'Medium', 5.25, 'Blue', 'Plastic', '2018-06-09 05:21:04', '2023-01-21 09:09:52', 264, 994, 'Buy One Get One Free', '2021-10-27 19:54:28', '2022-06-16 14:01:40', 'Medium', 'Social Media', 'Returning Customers', 47355, 'City A', 'State X', 98290, 'City A', 'State X', 97.08, 'Yes', 'Spring', 'Yes', 9, 'Yes', 'Medium', 45, 'High', 246),
(479531, 85, 53, 'Other', 'Low', 'No', 6, 'Yes', 'Single', 0, 'PhD', 'Employed', '2021-05-08 05:00:07', 7035, 'Furniture', 2, 839.22, 0.46, 'Cash', 'Location D', 21, 'Thursday', 29, 5, 46.52, 'Yearly', '2021-06-20 06:04:02', 0.34, 'Location D', 45, 62, 2.3, 311.58, 9, 142.25, 6246.35, 41, 361, 497.56, 675.3, 271.65, 3.97, 'Product D', 'Brand Z', 3.0, 113, 20, 0.46, 'Small', 8.42, 'Red', 'Glass', '2018-02-14 15:40:27', '2022-03-07 10:32:34', 250, 480, 'Buy One Get One Free', '2021-08-13 05:34:22', '2022-06-19 18:16:28', 'High', 'Online', 'Returning Customers', 86461, 'City B', 'State Z', 73566, 'City A', 'State Z', 33.1, 'Yes', 'Summer', 'No', 12, 'Yes', 'Low', 30, 'Low', 133),
(131341, 86, 67, 'Male', 'Low', 'No', 8, 'No', 'Married', 4, 'High School', 'Employed', '2021-04-13 00:56:59', 6919, 'Furniture', 2, 859.96, 0.04, 'Mobile Payment', 'Location B', 13, 'Wednesday', 24, 8, 236.3, 'Yearly', '2021-05-15 12:04:08', 0.37, 'Location C', 96, 13, 2.3, 216.45, 2, 544.72, 3408.86, 30, 140, 446.4, 435.66, 989.05, 1.81, 'Product B', 'Brand Z', 1.7, 811, 85, 0.1, 'Large', 1.07, 'Red', 'Wood', '2019-07-20 04:49:21', '2022-03-07 18:17:30', 353, 618, 'Buy One Get One Free', '2021-09-12 09:35:57', '2022-05-15 05:12:14', 'Low', 'Online', 'New Customers', 94018, 'City B', 'State Z', 76538, 'City B', 'State Z', 62.72, 'No', 'Spring', 'No', 17, 'Yes', 'Medium', 89, 'High', 123),
(904530, 87, 57, 'Other', 'Medium', 'Yes', 4, 'Yes', 'Married', 3, 'Bachelor''s', 'Unemployed', '2021-06-17 22:44:26', 2216, 'Electronics', 8, 28.36, 0.06, 'Cash', 'Location B', 11, 'Sunday', 7, 9, 74.04, 'Daily', '2021-05-24 23:07:58', 0.41, 'Location D', 82, 35, 1.51, 380.17, 7, 65.06, 1606.21, 1, 51, 663.24, 541.91, 302.57, 5.03, 'Product C', 'Brand Y', 1.3, 293, 79, 0.33, 'Large', 3.37, 'White', 'Metal', '2018-07-26 19:32:23', '2023-10-13 10:08:13', 242, 342, 'Buy One Get One Free', '2021-11-01 10:54:19', '2022-08-02 08:41:49', 'Low', 'Online', 'Returning Customers', 45889, 'City C', 'State Y', 12977, 'City C', 'State X', 29.08, 'Yes', 'Spring', 'No', 16, 'No', 'Medium', 94, 'Low', 37),
(80068, 88, 21, 'Male', 'Low', 'Yes', 7, 'Yes', 'Single', 4, 'Bachelor''s', 'Self-Employed', '2020-06-07 19:01:31', 5306, 'Groceries', 3, 276.04, 0.41, 'Cash', 'Location C', 5, 'Sunday', 46, 2, 55.09, 'Weekly', '2021-04-15 00:53:06', 0.02, 'Location C', 58, 34, 8.28, 389.79, 6, 329.09, 8955.67, 12, 453, 850.42, 939.01, 448.77, 7.03, 'Product B', 'Brand Y', 1.9, 849, 0, 0.13, 'Large', 4.04, 'Green', 'Plastic', '2019-08-20 02:16:28', '2022-12-06 00:36:42', 203, 769, 'Flash Sale', '2021-01-11 04:05:29', '2022-12-11 05:04:33', 'Medium', 'Social Media', 'Returning Customers', 61913, 'City A', 'State Y', 69918, 'City C', 'State X', 57.7, 'Yes', 'Spring', 'No', 8, 'Yes', 'Low', 38, 'Medium', 35),
(498405, 89, 19, 'Female', 'High', 'Yes', 8, 'Yes', 'Single', 4, 'High School', 'Self-Employed', '2020-11-21 12:04:39', 9299, 'Electronics', 8, 853.54, 0.07, 'Debit Card', 'Location D', 18, 'Tuesday', 24, 4, 370.98, 'Daily', '2021-08-14 03:51:00', 0.36, 'Location D', 8, 56, 7.08, 269.73, 9, 388.29, 5316.15, 33, 23, 392.83, 911.97, 757.75, 6.13, 'Product D', 'Brand Y', 1.6, 968, 15, 0.15, 'Large', 8.0, 'Green', 'Wood', '2018-04-25 13:05:57', '2023-09-07 02:59:53', 302, 278, '20% Off', '2021-10-01 03:48:02', '2022-02-23 18:55:48', 'High', 'Social Media', 'New Customers', 30431, 'City C', 'State X', 26283, 'City C', 'State Z', 39.32, 'Yes', 'Summer', 'Yes', 1, 'No', 'Low', 33, 'High', 208),
(254168, 90, 79, 'Male', 'Low', 'No', 1, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Employed', '2020-05-22 16:14:20', 3249, 'Electronics', 3, 908.65, 0.09, 'Credit Card', 'Location D', 2, 'Sunday', 25, 10, 367.02, 'Monthly', '2021-12-14 06:31:04', 0.37, 'Location A', 67, 8, 6.41, 421.87, 8, 203.94, 988.43, 95, 441, 641.31, 442.01, 422.85, 9.28, 'Product B', 'Brand Y', 4.7, 336, 24, 0.07, 'Medium', 2.4, 'White', 'Glass', '2019-01-04 14:45:50', '2023-02-21 02:11:22', 110, 241, '20% Off', '2021-04-07 17:44:09', '2022-04-10 08:45:34', 'Low', 'Social Media', 'Returning Customers', 73620, 'City C', 'State Y', 93181, 'City C', 'State X', 47.93, 'No', 'Spring', 'No', 14, 'Yes', 'High', 53, 'Medium', 308),
(100172, 91, 23, 'Female', 'High', 'Yes', 0, 'No', 'Single', 3, 'PhD', 'Employed', '2021-03-03 17:58:29', 5253, 'Groceries', 1, 80.12, 0.12, 'Credit Card', 'Location A', 2, 'Tuesday', 32, 2, 288.56, 'Weekly', '2021-01-02 17:08:54', 0.13, 'Location C', 89, 41, 1.69, 443.7, 6, 725.87, 8509.58, 25, 137, 570.04, 945.92, 624.89, 9.99, 'Product D', 'Brand Y', 2.3, 748, 70, 0.04, 'Large', 6.58, 'Blue', 'Metal', '2019-06-06 22:40:05', '2023-06-14 01:45:46', 199, 432, '20% Off', '2021-08-31 19:17:54', '2022-07-28 20:32:13', 'High', 'In-store', 'Returning Customers', 41040, 'City C', 'State Y', 62434, 'City A', 'State Y', 40.63, 'No', 'Winter', 'No', 12, 'No', 'Medium', 16, 'Low', 187),
(795563, 92, 71, 'Other', 'High', 'Yes', 9, 'Yes', 'Married', 4, 'Master''s', 'Employed', '2020-02-21 21:15:33', 8534, 'Toys', 8, 607.74, 0.5, 'Debit Card', 'Location B', 5, 'Saturday', 17, 11, 92.3, 'Daily', '2021-11-14 01:19:16', 0.2, 'Location C', 26, 27, 5.49, 12.18, 5, 263.35, 1340.42, 98, 86, 601.94, 838.67, 229.8, 0.98, 'Product B', 'Brand X', 2.1, 541, 5, 0.12, 'Medium', 0.8, 'Red', 'Glass', '2018-09-10 09:41:15', '2022-07-10 20:02:31', 36, 543, 'Buy One Get One Free', '2021-12-08 23:17:56', '2022-09-09 13:54:22', 'Medium', 'Social Media', 'New Customers', 56439, 'City D', 'State Z', 28273, 'City D', 'State Z', 21.45, 'No', 'Spring', 'Yes', 14, 'No', 'Medium', 49, 'Medium', 271),
(575073, 93, 59, 'Other', 'High', 'No', 2, 'Yes', 'Single', 4, 'High School', 'Self-Employed', '2020-01-12 17:54:32', 642, 'Electronics', 2, 314.24, 0.06, 'Cash', 'Location D', 21, 'Tuesday', 35, 5, 341.85, 'Monthly', '2021-10-24 00:48:02', 0.27, 'Location C', 78, 52, 5.97, 155.55, 7, 975.35, 725.25, 50, 23, 430.98, 606.65, 277.74, 4.18, 'Product A', 'Brand Z', 1.9, 429, 48, 0.09, 'Small', 4.31, 'Red', 'Plastic', '2019-05-24 14:38:31', '2023-05-15 22:15:34', 114, 684, 'Buy One Get One Free', '2021-02-08 15:45:36', '2022-08-19 02:33:11', 'Low', 'Social Media', 'New Customers', 36460, 'City A', 'State Z', 45715, 'City A', 'State Z', 93.3, 'No', 'Fall', 'Yes', 11, 'No', 'Low', 94, 'Medium', 25),
(122864, 94, 21, 'Male', 'Medium', 'Yes', 2, 'No', 'Single', 4, 'Bachelor''s', 'Employed', '2021-05-07 12:22:46', 3653, 'Furniture', 8, 972.47, 0.5, 'Debit Card', 'Location A', 6, 'Saturday', 43, 7, 23.0, 'Daily', '2021-05-05 14:07:27', 0.19, 'Location C', 93, 97, 7.2, 98.67, 5, 161.17, 658.01, 18, 451, 919.56, 556.18, 914.67, 7.59, 'Product D', 'Brand Y', 4.9, 750, 10, 0.33, 'Large', 3.29, 'Blue', 'Plastic', '2018-04-17 16:11:48', '2023-04-12 14:43:03', 310, 806, '20% Off', '2021-11-17 05:03:23', '2022-07-16 04:48:07', 'High', 'Social Media', 'Returning Customers', 98097, 'City C', 'State X', 26310, 'City D', 'State Z', 28.36, 'Yes', 'Fall', 'Yes', 5, 'Yes', 'High', 42, 'Medium', 344),
(325497, 95, 71, 'Female', 'High', 'Yes', 2, 'Yes', 'Single', 2, 'High School', 'Retired', '2020-01-29 14:56:06', 460, 'Electronics', 1, 679.18, 0.16, 'Debit Card', 'Location A', 13, 'Wednesday', 48, 6, 408.03, 'Daily', '2021-03-19 23:36:04', 0.1, 'Location A', 24, 2, 3.78, 50.83, 5, 995.3, 3570.18, 77, 445, 714.11, 497.85, 405.9, 3.45, 'Product C', 'Brand Z', 2.0, 65, 75, 0.4, 'Medium', 2.25, 'Green', 'Wood', '2018-07-11 11:37:58', '2023-01-11 12:57:57', 347, 134, 'Buy One Get One Free', '2021-06-16 09:43:36', '2022-09-24 13:32:50', 'Medium', 'Online', 'New Customers', 39789, 'City C', 'State X', 88008, 'City C', 'State X', 19.31, 'No', 'Fall', 'Yes', 4, 'Yes', 'Medium', 9, 'Low', 128),
(648235, 96, 46, 'Other', 'High', 'No', 1, 'Yes', 'Married', 1, 'Bachelor''s', 'Unemployed', '2020-10-01 20:41:37', 9847, 'Clothing', 6, 622.24, 0.27, 'Mobile Payment', 'Location D', 14, 'Thursday', 51, 9, 465.92, 'Monthly', '2021-05-21 06:37:42', 0.39, 'Location B', 96, 63, 6.41, 91.86, 3, 212.35, 507.56, 59, 358, 159.95, 579.52, 85.4, 2.15, 'Product B', 'Brand Y', 1.9, 205, 19, 0.38, 'Medium', 3.57, 'Green', 'Metal', '2019-09-22 14:58:45', '2023-03-02 11:40:00', 73, 273, '20% Off', '2021-07-04 01:28:42', '2022-11-09 17:55:53', 'High', 'In-store', 'Returning Customers', 95833, 'City B', 'State X', 16756, 'City D', 'State X', 30.69, 'Yes', 'Summer', 'No', 6, 'Yes', 'High', 38, 'Low', 106),
(920111, 97, 35, 'Other', 'Low', 'Yes', 2, 'Yes', 'Divorced', 0, 'PhD', 'Unemployed', '2021-04-01 08:15:19', 9870, 'Furniture', 3, 573.26, 0.33, 'Debit Card', 'Location A', 16, 'Tuesday', 15, 2, 241.06, 'Daily', '2021-07-11 23:27:24', 0.05, 'Location D', 88, 86, 3.27, 458.35, 7, 605.88, 8145.16, 85, 110, 773.35, 188.79, 671.4, 0.57, 'Product C', 'Brand X', 3.4, 808, 21, 0.49, 'Medium', 9.7, 'Black', 'Metal', '2019-04-24 10:47:27', '2023-01-24 18:48:58', 151, 344, '20% Off', '2021-04-12 00:07:48', '2022-12-18 02:38:10', 'High', 'In-store', 'New Customers', 92325, 'City A', 'State Y', 69766, 'City A', 'State Z', 10.69, 'No', 'Spring', 'Yes', 11, 'No', 'Medium', 54, 'Medium', 224),
(635301, 98, 43, 'Other', 'Medium', 'No', 4, 'No', 'Married', 1, 'Bachelor''s', 'Employed', '2021-03-06 06:35:40', 8929, 'Clothing', 2, 518.11, 0.11, 'Debit Card', 'Location C', 1, 'Thursday', 2, 3, 387.76, 'Yearly', '2021-08-28 22:44:17', 0.48, 'Location D', 80, 23, 2.0, 106.4, 6, 753.63, 4684.05, 97, 333, 943.21, 722.18, 364.49, 1.59, 'Product A', 'Brand Y', 3.7, 123, 67, 0.12, 'Small', 6.93, 'Green', 'Glass', '2018-08-08 11:24:58', '2022-11-02 13:56:37', 119, 139, 'Buy One Get One Free', '2021-03-24 09:49:00', '2022-07-07 07:34:22', 'Low', 'In-store', 'Returning Customers', 76043, 'City A', 'State Y', 52770, 'City B', 'State Z', 39.29, 'No', 'Spring', 'No', 10, 'No', 'Medium', 54, 'Low', 84),
(237697, 99, 61, 'Male', 'Low', 'Yes', 9, 'No', 'Married', 1, 'Master''s', 'Self-Employed', '2021-07-12 12:31:43', 9862, 'Groceries', 3, 463.11, 0.49, 'Debit Card', 'Location D', 22, 'Wednesday', 35, 9, 293.04, 'Weekly', '2021-02-27 09:31:34', 0.05, 'Location B', 55, 79, 3.81, 472.3, 7, 705.46, 8526.04, 93, 288, 71.79, 345.1, 24.0, 9.19, 'Product B', 'Brand X', 1.7, 214, 6, 0.39, 'Small', 7.73, 'White', 'Wood', '2018-08-27 02:36:10', '2023-07-18 11:17:57', 256, 733, '20% Off', '2021-11-04 02:16:28', '2022-12-14 01:28:38', 'High', 'In-store', 'Returning Customers', 34440, 'City B', 'State Z', 57429, 'City B', 'State Z', 14.92, 'No', 'Winter', 'No', 5, 'Yes', 'High', 17, 'Medium', 218),
(958485, 100, 51, 'Male', 'Low', 'Yes', 4, 'Yes', 'Married', 1, 'High School', 'Unemployed', '2021-04-22 18:40:10', 2213, 'Toys', 4, 570.42, 0.27, 'Cash', 'Location A', 4, 'Friday', 17, 6, 323.1, 'Weekly', '2021-12-02 07:30:26', 0.45, 'Location B', 57, 20, 2.9, 334.71, 6, 637.6, 7314.21, 65, 198, 736.78, 400.8, 778.55, 5.87, 'Product B', 'Brand Y', 1.4, 332, 68, 0.22, 'Small', 1.38, 'White', 'Metal', '2019-01-04 09:40:43', '2023-04-21 18:13:36', 143, 189, 'Buy One Get One Free', '2021-02-14 04:10:44', '2022-10-04 11:53:46', 'High', 'Social Media', 'Returning Customers', 40643, 'City A', 'State X', 22296, 'City C', 'State Y', 47.14, 'No', 'Winter', 'No', 13, 'No', 'Low', 81, 'Low', 55),
(46889, 101, 27, 'Female', 'Medium', 'Yes', 8, 'Yes', 'Single', 2, 'PhD', 'Unemployed', '2020-04-16 17:56:31', 8141, 'Clothing', 8, 963.53, 0.36, 'Cash', 'Location B', 5, 'Wednesday', 49, 10, 72.19, 'Daily', '2021-05-20 06:48:00', 0.28, 'Location A', 16, 69, 3.15, 170.41, 2, 433.61, 5220.63, 44, 413, 129.77, 618.15, 67.95, 8.92, 'Product C', 'Brand Z', 3.2, 603, 40, 0.29, 'Medium', 1.61, 'Blue', 'Plastic', '2019-02-25 16:16:04', '2022-06-16 17:34:32', 22, 94, 'Flash Sale', '2021-06-25 13:55:34', '2022-02-19 10:30:20', 'Low', 'Social Media', 'New Customers', 25576, 'City A', 'State Y', 58941, 'City C', 'State X', 46.42, 'Yes', 'Spring', 'No', 18, 'No', 'High', 63, 'High', 250),
(904765, 102, 79, 'Other', 'Medium', 'No', 1, 'No', 'Married', 2, 'PhD', 'Unemployed', '2020-01-03 19:38:44', 8947, 'Groceries', 8, 350.12, 0.24, 'Credit Card', 'Location C', 6, 'Wednesday', 51, 6, 344.39, 'Weekly', '2021-09-10 15:04:19', 0.07, 'Location B', 18, 86, 7.79, 495.39, 1, 196.19, 5346.65, 57, 431, 724.87, 29.9, 234.18, 8.62, 'Product B', 'Brand Y', 3.4, 751, 32, 0.08, 'Large', 0.35, 'Black', 'Metal', '2018-10-26 04:09:41', '2023-04-15 14:22:59', 362, 347, 'Flash Sale', '2021-05-09 14:04:57', '2022-07-10 11:38:39', 'High', 'Social Media', 'Returning Customers', 82395, 'City A', 'State X', 23739, 'City B', 'State X', 89.41, 'No', 'Spring', 'No', 3, 'Yes', 'Medium', 55, 'Medium', 26),
(994029, 103, 53, 'Male', 'High', 'Yes', 1, 'No', 'Divorced', 1, 'Bachelor''s', 'Retired', '2020-12-24 22:22:40', 5859, 'Furniture', 2, 163.01, 0.43, 'Mobile Payment', 'Location B', 21, 'Thursday', 43, 2, 304.19, 'Weekly', '2021-03-31 06:43:48', 0.19, 'Location C', 92, 48, 9.93, 123.69, 0, 758.92, 2641.15, 3, 273, 88.83, 737.59, 772.25, 1.7, 'Product B', 'Brand Z', 1.7, 837, 40, 0.28, 'Large', 8.61, 'Black', 'Metal', '2019-05-11 09:53:33', '2023-04-23 09:34:40', 236, 603, 'Flash Sale', '2021-11-19 08:35:28', '2022-11-02 09:00:58', 'Low', 'Online', 'New Customers', 53988, 'City D', 'State Y', 82286, 'City B', 'State Y', 3.99, 'No', 'Summer', 'Yes', 17, 'Yes', 'Low', 6, 'Low', 152),
(629684, 104, 31, 'Other', 'High', 'No', 2, 'Yes', 'Married', 1, 'PhD', 'Employed', '2021-03-29 13:34:48', 735, 'Furniture', 8, 859.73, 0.39, 'Credit Card', 'Location A', 19, 'Thursday', 8, 12, 91.87, 'Monthly', '2021-01-18 21:59:54', 0.12, 'Location A', 79, 6, 3.42, 85.13, 7, 697.98, 6897.4, 90, 104, 617.47, 822.19, 311.26, 8.89, 'Product D', 'Brand X', 3.6, 177, 32, 0.45, 'Large', 0.41, 'Blue', 'Glass', '2018-06-16 22:23:46', '2022-11-09 02:14:33', 232, 712, 'Buy One Get One Free', '2021-12-01 08:03:20', '2022-09-08 06:28:03', 'High', 'Social Media', 'Returning Customers', 17557, 'City B', 'State Z', 90086, 'City A', 'State Z', 4.43, 'Yes', 'Winter', 'Yes', 19, 'Yes', 'Low', 79, 'Low', 307),
(30566, 105, 48, 'Other', 'Low', 'Yes', 6, 'No', 'Single', 2, 'Bachelor''s', 'Employed', '2021-02-21 12:16:19', 881, 'Electronics', 4, 725.8, 0.27, 'Mobile Payment', 'Location A', 8, 'Friday', 52, 4, 104.31, 'Weekly', '2021-08-27 19:07:34', 0.48, 'Location B', 61, 2, 6.68, 430.8, 2, 197.95, 1209.72, 25, 289, 860.92, 653.91, 883.63, 7.24, 'Product B', 'Brand Y', 2.5, 15, 41, 0.41, 'Small', 0.51, 'Green', 'Wood', '2019-10-02 22:29:30', '2023-01-10 15:56:01', 86, 973, 'Flash Sale', '2021-11-18 02:34:32', '2022-05-29 16:56:50', 'Medium', 'Social Media', 'Returning Customers', 40037, 'City A', 'State X', 70663, 'City A', 'State Z', 37.5, 'No', 'Fall', 'No', 0, 'No', 'Low', 29, 'Low', 37),
(488920, 106, 65, 'Female', 'High', 'Yes', 7, 'No', 'Single', 2, 'Bachelor''s', 'Self-Employed', '2020-12-26 23:00:55', 1044, 'Groceries', 9, 505.65, 0.45, 'Cash', 'Location C', 0, 'Wednesday', 25, 8, 370.01, 'Daily', '2021-12-23 09:33:11', 0.13, 'Location D', 32, 33, 9.4, 180.49, 1, 387.66, 636.84, 35, 394, 575.9, 362.26, 660.04, 2.84, 'Product C', 'Brand X', 4.6, 558, 91, 0.27, 'Medium', 0.24, 'Green', 'Glass', '2018-09-16 21:54:31', '2022-11-24 09:50:40', 167, 568, '20% Off', '2021-12-13 12:27:39', '2022-08-23 12:56:42', 'Medium', 'Online', 'New Customers', 54445, 'City D', 'State X', 55937, 'City B', 'State Y', 13.1, 'Yes', 'Winter', 'No', 11, 'Yes', 'High', 78, 'Low', 77),
(518140, 107, 32, 'Other', 'Low', 'No', 1, 'Yes', 'Married', 0, 'Master''s', 'Self-Employed', '2021-09-08 10:26:19', 6049, 'Clothing', 2, 100.26, 0.12, 'Mobile Payment', 'Location B', 17, 'Sunday', 30, 11, 427.68, 'Daily', '2021-03-05 15:20:07', 0.01, 'Location A', 12, 5, 6.52, 243.63, 4, 120.95, 6155.07, 17, 441, 556.7, 173.05, 281.61, 4.6, 'Product A', 'Brand Y', 5.0, 839, 84, 0.22, 'Large', 5.51, 'White', 'Glass', '2018-07-02 20:56:33', '2022-11-14 02:03:19', 313, 757, '20% Off', '2021-10-10 10:56:08', '2022-07-12 22:52:18', 'Medium', 'Online', 'New Customers', 41707, 'City C', 'State Z', 18996, 'City D', 'State Y', 90.82, 'No', 'Spring', 'Yes', 8, 'No', 'Medium', 63, 'High', 25),
(176994, 108, 25, 'Male', 'Low', 'Yes', 8, 'No', 'Married', 1, 'Bachelor''s', 'Employed', '2021-07-18 16:32:55', 3833, 'Groceries', 9, 384.25, 0.34, 'Cash', 'Location D', 21, 'Monday', 43, 7, 47.73, 'Daily', '2021-02-08 07:40:26', 0.48, 'Location D', 27, 29, 7.21, 312.06, 0, 757.69, 6153.09, 57, 306, 848.3, 454.06, 619.46, 1.02, 'Product A', 'Brand Z', 4.3, 88, 74, 0.1, 'Small', 2.09, 'Black', 'Plastic', '2018-05-10 23:03:29', '2023-11-28 18:40:35', 1, 193, 'Flash Sale', '2021-05-28 06:37:08', '2022-05-18 10:16:32', 'Medium', 'Social Media', 'New Customers', 59599, 'City B', 'State Y', 14545, 'City A', 'State Z', 87.48, 'Yes', 'Fall', 'No', 5, 'No', 'Medium', 97, 'High', 5),
(309031, 109, 31, 'Other', 'High', 'No', 0, 'Yes', 'Married', 3, 'Bachelor''s', 'Employed', '2021-05-25 09:36:46', 5806, 'Groceries', 9, 427.34, 0.15, 'Cash', 'Location C', 13, 'Thursday', 5, 4, 374.45, 'Weekly', '2021-01-03 21:27:40', 0.49, 'Location A', 55, 20, 6.97, 459.13, 8, 195.16, 5661.27, 69, 420, 129.45, 136.63, 97.31, 6.02, 'Product C', 'Brand Y', 3.7, 610, 61, 0.44, 'Large', 9.23, 'Red', 'Wood', '2019-11-09 05:55:35', '2022-11-13 06:40:12', 77, 8, '20% Off', '2021-02-25 14:32:05', '2022-12-01 09:28:20', 'Medium', 'Online', 'Returning Customers', 57747, 'City B', 'State Y', 55019, 'City D', 'State X', 89.62, 'No', 'Winter', 'Yes', 15, 'No', 'Medium', 61, 'Low', 141),
(841820, 110, 40, 'Female', 'Low', 'No', 4, 'Yes', 'Divorced', 1, 'High School', 'Retired', '2021-02-17 03:58:22', 2457, 'Electronics', 1, 663.36, 0.45, 'Cash', 'Location A', 5, 'Monday', 19, 10, 204.44, 'Monthly', '2021-01-04 12:29:52', 0.3, 'Location D', 41, 43, 2.93, 30.8, 8, 798.11, 4805.93, 98, 28, 925.99, 792.93, 126.7, 8.11, 'Product A', 'Brand Y', 2.6, 588, 91, 0.32, 'Medium', 0.86, 'White', 'Metal', '2018-07-05 08:09:22', '2022-11-17 16:33:10', 86, 345, 'Buy One Get One Free', '2021-08-30 02:16:18', '2022-12-02 00:42:59', 'Low', 'Online', 'Returning Customers', 86630, 'City C', 'State X', 13533, 'City D', 'State Z', 44.31, 'No', 'Fall', 'No', 8, 'Yes', 'Medium', 3, 'High', 323),
(247684, 111, 77, 'Male', 'Low', 'No', 5, 'Yes', 'Divorced', 1, 'PhD', 'Unemployed', '2021-10-16 19:50:55', 7291, 'Clothing', 7, 392.31, 0.29, 'Mobile Payment', 'Location C', 2, 'Thursday', 13, 8, 372.06, 'Yearly', '2021-02-07 20:52:27', 0.21, 'Location A', 6, 96, 3.8, 228.68, 8, 512.33, 5237.66, 14, 62, 863.06, 82.34, 17.91, 9.99, 'Product C', 'Brand Z', 3.3, 490, 62, 0.29, 'Large', 2.67, 'Black', 'Wood', '2018-09-21 21:19:07', '2022-06-27 07:25:17', 232, 191, '20% Off', '2021-12-16 18:49:09', '2022-03-22 19:45:09', 'Low', 'Social Media', 'New Customers', 72249, 'City A', 'State X', 87890, 'City C', 'State Z', 32.49, 'No', 'Spring', 'No', 3, 'No', 'Low', 98, 'Low', 192),
(390867, 112, 74, 'Female', 'Medium', 'No', 8, 'Yes', 'Single', 1, 'Bachelor''s', 'Unemployed', '2021-09-09 20:54:42', 8010, 'Electronics', 6, 299.7, 0.28, 'Cash', 'Location B', 12, 'Thursday', 45, 3, 124.73, 'Daily', '2021-05-14 21:31:34', 0.21, 'Location B', 48, 41, 4.87, 22.81, 1, 307.87, 4604.31, 42, 6, 201.97, 761.45, 729.74, 5.86, 'Product C', 'Brand X', 4.5, 523, 91, 0.33, 'Large', 2.13, 'Red', 'Wood', '2019-04-01 07:15:13', '2023-11-25 11:31:12', 7, 94, '20% Off', '2021-03-19 07:09:05', '2022-09-25 02:18:52', 'Low', 'Social Media', 'Returning Customers', 84392, 'City C', 'State X', 76595, 'City D', 'State Z', 50.71, 'Yes', 'Spring', 'No', 11, 'No', 'High', 79, 'Medium', 355),
(271255, 113, 79, 'Male', 'Low', 'No', 8, 'No', 'Single', 0, 'Bachelor''s', 'Self-Employed', '2021-09-25 21:15:47', 6486, 'Toys', 9, 409.93, 0.1, 'Mobile Payment', 'Location C', 18, 'Tuesday', 13, 6, 212.24, 'Monthly', '2021-11-07 18:07:57', 0.08, 'Location D', 67, 74, 5.33, 311.97, 7, 919.43, 7110.64, 48, 451, 236.95, 621.96, 967.07, 0.57, 'Product A', 'Brand X', 3.0, 202, 27, 0.17, 'Small', 0.69, 'Blue', 'Metal', '2018-02-05 20:27:44', '2023-02-09 01:43:21', 158, 500, 'Flash Sale', '2021-01-02 14:22:10', '2022-01-17 15:25:33', 'Low', 'Social Media', 'Returning Customers', 39294, 'City A', 'State Y', 40442, 'City C', 'State Z', 17.35, 'No', 'Winter', 'No', 18, 'Yes', 'Medium', 80, 'Medium', 90),
(990418, 114, 57, 'Other', 'High', 'No', 4, 'Yes', 'Divorced', 0, 'Bachelor''s', 'Retired', '2020-12-08 06:16:39', 2593, 'Toys', 9, 100.86, 0.49, 'Cash', 'Location B', 20, 'Sunday', 35, 5, 254.34, 'Daily', '2021-08-15 20:56:56', 0.09, 'Location D', 59, 2, 7.94, 65.54, 6, 576.69, 1243.18, 69, 43, 965.99, 353.58, 86.9, 5.44, 'Product D', 'Brand Z', 2.7, 762, 74, 0.38, 'Large', 1.02, 'Green', 'Metal', '2018-11-30 14:20:56', '2023-09-17 00:03:58', 160, 138, '20% Off', '2021-07-03 22:29:00', '2022-03-12 08:20:43', 'Low', 'In-store', 'Returning Customers', 90808, 'City D', 'State X', 40106, 'City A', 'State X', 77.57, 'No', 'Fall', 'No', 4, 'No', 'High', 15, 'Low', 205),
(732408, 115, 38, 'Other', 'Medium', 'Yes', 0, 'No', 'Married', 1, 'Bachelor''s', 'Employed', '2020-02-02 15:03:17', 7307, 'Toys', 7, 62.47, 0.44, 'Mobile Payment', 'Location A', 4, 'Sunday', 33, 1, 129.88, 'Weekly', '2021-08-29 04:23:32', 0.08, 'Location C', 9, 72, 4.94, 161.25, 9, 342.56, 7283.92, 27, 211, 63.41, 890.47, 929.77, 3.55, 'Product D', 'Brand Z', 1.9, 355, 45, 0.02, 'Medium', 3.56, 'Green', 'Wood', '2019-01-02 22:21:40', '2023-02-10 22:47:23', 199, 725, '20% Off', '2021-02-19 15:37:00', '2022-07-17 14:30:58', 'Low', 'Social Media', 'New Customers', 46654, 'City A', 'State Z', 25824, 'City B', 'State Y', 71.38, 'Yes', 'Winter', 'No', 11, 'Yes', 'Medium', 34, 'High', 241),
(203021, 116, 33, 'Female', 'Low', 'No', 7, 'No', 'Married', 2, 'High School', 'Employed', '2020-10-27 23:27:57', 4103, 'Electronics', 4, 718.62, 0.1, 'Credit Card', 'Location B', 6, 'Friday', 30, 6, 180.34, 'Monthly', '2021-06-16 05:37:36', 0.19, 'Location A', 2, 41, 7.19, 267.38, 9, 828.47, 1721.44, 77, 23, 192.73, 65.38, 304.94, 6.14, 'Product C', 'Brand Y', 3.0, 596, 90, 0.45, 'Large', 7.44, 'Red', 'Wood', '2019-10-15 05:40:16', '2022-07-29 04:01:14', 270, 265, 'Flash Sale', '2021-02-21 10:49:08', '2022-08-25 16:34:38', 'Low', 'Social Media', 'New Customers', 90881, 'City B', 'State Z', 71067, 'City D', 'State Z', 39.55, 'No', 'Fall', 'No', 11, 'No', 'High', 69, 'Low', 182),
(180229, 117, 62, 'Other', 'High', 'Yes', 0, 'Yes', 'Single', 4, 'Master''s', 'Employed', '2021-05-31 09:42:16', 7077, 'Groceries', 8, 589.1, 0.29, 'Mobile Payment', 'Location D', 18, 'Wednesday', 10, 10, 16.79, 'Monthly', '2021-11-05 21:49:40', 0.35, 'Location B', 22, 6, 7.5, 473.89, 7, 674.84, 174.13, 80, 391, 352.14, 963.74, 310.08, 3.43, 'Product A', 'Brand Z', 3.3, 502, 84, 0.2, 'Small', 9.95, 'Blue', 'Wood', '2018-10-05 09:11:35', '2022-04-06 07:49:49', 112, 29, '20% Off', '2021-10-16 09:55:44', '2022-01-30 15:52:20', 'Low', 'Social Media', 'New Customers', 51370, 'City C', 'State Z', 92097, 'City A', 'State X', 68.7, 'Yes', 'Spring', 'Yes', 11, 'Yes', 'Low', 11, 'High', 276),
(475371, 118, 35, 'Male', 'Medium', 'Yes', 0, 'Yes', 'Single', 0, 'Master''s', 'Unemployed', '2020-10-20 07:10:31', 3767, 'Furniture', 5, 237.01, 0.22, 'Cash', 'Location C', 17, 'Friday', 31, 11, 101.29, 'Monthly', '2021-03-14 12:06:22', 0.28, 'Location B', 2, 5, 1.22, 256.83, 0, 151.99, 4229.67, 37, 289, 101.26, 278.8, 909.9, 7.5, 'Product A', 'Brand Y', 3.8, 700, 67, 0.06, 'Small', 6.96, 'Green', 'Glass', '2018-11-30 10:54:27', '2023-05-15 00:45:08', 137, 329, 'Flash Sale', '2021-07-27 06:43:43', '2022-05-15 03:03:52', 'Low', 'In-store', 'New Customers', 76247, 'City C', 'State Y', 84175, 'City C', 'State Z', 43.13, 'Yes', 'Winter', 'Yes', 1, 'Yes', 'Medium', 13, 'Medium', 116),
(435937, 119, 64, 'Other', 'Medium', 'Yes', 2, 'No', 'Married', 2, 'High School', 'Employed', '2020-10-09 21:17:47', 258, 'Toys', 4, 272.0, 0.23, 'Debit Card', 'Location A', 11, 'Thursday', 4, 10, 434.91, 'Yearly', '2021-01-30 07:03:38', 0.11, 'Location C', 69, 13, 4.21, 374.98, 1, 880.66, 3894.32, 38, 333, 472.79, 191.1, 496.81, 0.47, 'Product A', 'Brand Z', 3.2, 205, 95, 0.03, 'Medium', 2.13, 'Black', 'Metal', '2019-04-22 10:30:03', '2022-10-21 10:46:51', 137, 473, '20% Off', '2021-03-14 04:23:50', '2022-05-01 06:52:40', 'High', 'In-store', 'Returning Customers', 37177, 'City D', 'State Y', 29308, 'City D', 'State Z', 70.72, 'Yes', 'Winter', 'No', 6, 'Yes', 'High', 45, 'Medium', 267),
(979242, 120, 70, 'Male', 'Medium', 'Yes', 6, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Employed', '2021-08-04 10:51:20', 5052, 'Groceries', 9, 590.66, 0.07, 'Cash', 'Location A', 22, 'Friday', 34, 8, 275.99, 'Monthly', '2021-02-13 08:02:41', 0.41, 'Location A', 55, 70, 9.13, 284.12, 7, 143.68, 7388.3, 81, 38, 842.43, 35.31, 389.3, 4.87, 'Product D', 'Brand X', 1.9, 103, 87, 0.33, 'Medium', 3.8, 'Red', 'Plastic', '2019-07-08 13:14:45', '2022-10-29 22:08:51', 250, 859, 'Buy One Get One Free', '2021-05-11 22:34:16', '2022-09-16 02:21:20', 'Medium', 'In-store', 'Returning Customers', 69001, 'City B', 'State X', 33308, 'City C', 'State Y', 54.57, 'Yes', 'Spring', 'Yes', 1, 'No', 'Medium', 10, 'High', 339),
(25795, 121, 41, 'Other', 'High', 'No', 0, 'No', 'Single', 2, 'Bachelor''s', 'Unemployed', '2020-08-26 06:32:20', 6295, 'Clothing', 7, 672.36, 0.37, 'Mobile Payment', 'Location D', 4, 'Wednesday', 51, 11, 225.58, 'Daily', '2021-08-26 22:21:00', 0.2, 'Location B', 29, 23, 5.62, 79.04, 1, 609.16, 4997.96, 86, 159, 790.88, 17.99, 983.73, 3.21, 'Product B', 'Brand X', 3.7, 820, 23, 0.31, 'Small', 4.02, 'Blue', 'Plastic', '2019-10-02 01:53:46', '2023-03-30 14:35:48', 150, 989, 'Flash Sale', '2021-04-17 03:22:47', '2022-10-07 20:36:57', 'Low', 'Online', 'Returning Customers', 23240, 'City D', 'State X', 28691, 'City D', 'State Y', 46.91, 'No', 'Spring', 'No', 16, 'No', 'Low', 99, 'Low', 84),
(853979, 122, 43, 'Female', 'Medium', 'No', 4, 'Yes', 'Divorced', 4, 'High School', 'Employed', '2021-10-15 03:58:48', 7392, 'Toys', 9, 178.54, 0.24, 'Mobile Payment', 'Location B', 17, 'Thursday', 39, 9, 336.88, 'Weekly', '2021-09-30 19:05:12', 0.5, 'Location D', 28, 40, 3.8, 410.01, 9, 308.62, 9705.93, 63, 12, 374.87, 673.08, 258.98, 5.03, 'Product D', 'Brand X', 1.3, 13, 5, 0.5, 'Small', 2.26, 'Black', 'Plastic', '2019-08-08 17:44:20', '2022-08-04 20:08:35', 154, 776, 'Flash Sale', '2021-04-11 03:34:48', '2022-08-31 23:34:12', 'High', 'In-store', 'Returning Customers', 97988, 'City C', 'State Z', 70884, 'City A', 'State Y', 95.51, 'Yes', 'Winter', 'No', 7, 'No', 'Medium', 90, 'Low', 6),
(897417, 123, 42, 'Male', 'High', 'Yes', 7, 'Yes', 'Single', 1, 'High School', 'Employed', '2021-04-02 02:04:02', 5392, 'Clothing', 2, 305.23, 0.05, 'Credit Card', 'Location B', 19, 'Sunday', 43, 12, 165.95, 'Weekly', '2021-01-15 16:44:35', 0.4, 'Location A', 43, 3, 8.21, 142.25, 9, 968.85, 2626.98, 60, 227, 76.28, 148.85, 814.59, 6.2, 'Product D', 'Brand Y', 3.3, 928, 78, 0.43, 'Small', 8.09, 'Black', 'Plastic', '2018-08-29 10:18:02', '2022-11-04 10:27:38', 276, 718, 'Buy One Get One Free', '2021-02-21 14:28:55', '2022-06-28 18:36:10', 'Low', 'Online', 'Returning Customers', 55966, 'City B', 'State Y', 17373, 'City C', 'State Y', 68.91, 'No', 'Fall', 'Yes', 12, 'No', 'Low', 35, 'Low', 15),
(328716, 124, 77, 'Male', 'Low', 'No', 5, 'No', 'Married', 2, 'Master''s', 'Employed', '2021-10-30 21:40:28', 7113, 'Toys', 5, 173.8, 0.25, 'Mobile Payment', 'Location A', 16, 'Thursday', 48, 8, 221.89, 'Monthly', '2021-08-03 03:14:26', 0.03, 'Location D', 19, 86, 4.63, 415.94, 3, 689.52, 360.57, 54, 476, 653.37, 588.08, 156.22, 5.68, 'Product A', 'Brand X', 3.2, 649, 40, 0.26, 'Medium', 3.56, 'White', 'Glass', '2018-06-21 21:58:32', '2023-10-16 13:59:11', 59, 187, '20% Off', '2021-05-09 15:43:19', '2022-01-27 20:17:29', 'High', 'Online', 'New Customers', 80279, 'City C', 'State Z', 13435, 'City A', 'State Z', 91.25, 'No', 'Spring', 'No', 12, 'Yes', 'Medium', 90, 'Medium', 159),
(67538, 125, 77, 'Other', 'Low', 'Yes', 5, 'No', 'Married', 2, 'High School', 'Employed', '2020-07-08 21:15:40', 8757, 'Groceries', 2, 573.35, 0.39, 'Cash', 'Location B', 21, 'Wednesday', 22, 1, 337.99, 'Monthly', '2021-12-13 05:28:39', 0.15, 'Location C', 59, 90, 8.3, 458.78, 6, 834.84, 2062.32, 7, 354, 435.64, 601.37, 680.03, 3.07, 'Product B', 'Brand Y', 1.7, 474, 6, 0.19, 'Small', 7.88, 'Green', 'Metal', '2018-05-12 03:58:44', '2023-08-18 17:38:42', 360, 748, 'Buy One Get One Free', '2021-02-07 09:03:22', '2022-10-09 22:49:55', 'High', 'Online', 'New Customers', 61138, 'City A', 'State X', 45418, 'City A', 'State X', 54.06, 'No', 'Spring', 'Yes', 6, 'No', 'Medium', 21, 'Low', 349),
(83949, 126, 77, 'Other', 'High', 'No', 8, 'No', 'Married', 0, 'Master''s', 'Retired', '2021-02-11 23:34:50', 7061, 'Furniture', 6, 272.17, 0.41, 'Credit Card', 'Location A', 15, 'Saturday', 1, 7, 467.85, 'Weekly', '2021-09-05 12:08:26', 0.34, 'Location A', 92, 42, 4.93, 147.66, 0, 435.26, 6712.84, 9, 482, 618.32, 288.67, 889.26, 3.95, 'Product D', 'Brand Z', 4.4, 679, 83, 0.18, 'Large', 6.02, 'Red', 'Glass', '2018-09-07 07:10:55', '2023-01-06 08:10:33', 359, 837, 'Buy One Get One Free', '2021-07-30 15:24:44', '2022-11-22 22:22:09', 'High', 'In-store', 'New Customers', 66719, 'City A', 'State X', 90077, 'City C', 'State Z', 71.44, 'No', 'Summer', 'Yes', 12, 'No', 'Low', 88, 'Low', 168),
(572637, 127, 62, 'Male', 'Low', 'No', 3, 'No', 'Divorced', 3, 'High School', 'Retired', '2021-05-30 07:10:36', 8348, 'Toys', 5, 915.09, 0.0, 'Credit Card', 'Location C', 9, 'Tuesday', 49, 6, 51.27, 'Daily', '2021-11-05 01:19:51', 0.17, 'Location B', 58, 39, 2.09, 232.54, 7, 914.31, 8498.19, 77, 498, 21.74, 784.92, 40.56, 3.19, 'Product B', 'Brand Z', 4.3, 253, 54, 0.02, 'Medium', 9.4, 'Black', 'Metal', '2018-08-23 00:56:23', '2023-06-19 08:30:42', 110, 419, 'Flash Sale', '2021-09-17 03:09:04', '2022-09-22 20:31:28', 'Medium', 'Social Media', 'New Customers', 15736, 'City D', 'State Z', 35522, 'City C', 'State X', 21.98, 'Yes', 'Winter', 'No', 8, 'Yes', 'Medium', 33, 'Medium', 228),
(237227, 128, 58, 'Male', 'Low', 'Yes', 8, 'No', 'Single', 4, 'Bachelor''s', 'Employed', '2021-02-11 19:18:34', 2900, 'Clothing', 8, 816.23, 0.41, 'Mobile Payment', 'Location C', 18, 'Thursday', 5, 9, 497.0, 'Monthly', '2021-05-27 23:54:31', 0.07, 'Location A', 51, 43, 5.79, 443.52, 4, 470.67, 7941.47, 6, 27, 468.33, 734.23, 944.65, 8.78, 'Product D', 'Brand Y', 4.5, 223, 65, 0.42, 'Medium', 6.02, 'Blue', 'Glass', '2019-10-30 08:37:32', '2023-04-23 09:13:09', 242, 296, 'Buy One Get One Free', '2021-07-31 23:33:26', '2022-08-19 19:55:01', 'Low', 'Social Media', 'New Customers', 95408, 'City D', 'State Y', 27097, 'City A', 'State Z', 77.98, 'Yes', 'Winter', 'No', 9, 'Yes', 'Medium', 36, 'High', 306),
(759134, 129, 46, 'Female', 'High', 'Yes', 9, 'No', 'Married', 2, 'Bachelor''s', 'Unemployed', '2021-12-13 03:34:30', 8378, 'Clothing', 3, 569.78, 0.04, 'Debit Card', 'Location D', 6, 'Thursday', 33, 6, 223.03, 'Yearly', '2021-02-26 16:22:27', 0.36, 'Location A', 66, 46, 1.15, 365.9, 2, 63.88, 3875.14, 68, 481, 772.09, 474.49, 716.44, 2.32, 'Product C', 'Brand Y', 4.7, 203, 60, 0.18, 'Medium', 4.52, 'Blue', 'Plastic', '2018-06-28 15:10:09', '2023-06-15 00:51:37', 52, 258, 'Flash Sale', '2021-04-19 15:15:12', '2022-09-27 23:55:46', 'Medium', 'Social Media', 'New Customers', 35890, 'City A', 'State Y', 32784, 'City B', 'State Y', 84.81, 'Yes', 'Spring', 'Yes', 6, 'Yes', 'Medium', 77, 'High', 131),
(726061, 130, 32, 'Male', 'Low', 'No', 5, 'No', 'Single', 3, 'Master''s', 'Retired', '2021-08-10 13:15:02', 2913, 'Toys', 9, 632.12, 0.11, 'Mobile Payment', 'Location B', 15, 'Friday', 45, 1, 462.51, 'Daily', '2021-03-09 18:43:51', 0.0, 'Location B', 53, 92, 5.68, 66.68, 2, 130.09, 149.47, 37, 101, 143.16, 676.38, 224.27, 9.74, 'Product D', 'Brand X', 2.8, 122, 11, 0.2, 'Small', 6.08, 'Green', 'Wood', '2019-02-04 18:57:38', '2023-10-07 18:15:05', 319, 100, '20% Off', '2021-09-06 05:40:56', '2022-11-08 14:33:14', 'Low', 'Social Media', 'Returning Customers', 19124, 'City B', 'State X', 71661, 'City C', 'State Y', 4.13, 'No', 'Winter', 'No', 12, 'Yes', 'Medium', 72, 'High', 60),
(834742, 131, 62, 'Other', 'High', 'Yes', 2, 'No', 'Single', 2, 'Master''s', 'Unemployed', '2020-04-24 22:53:08', 8768, 'Clothing', 3, 800.59, 0.38, 'Debit Card', 'Location A', 1, 'Tuesday', 42, 3, 498.54, 'Yearly', '2021-02-07 03:42:53', 0.19, 'Location D', 27, 30, 2.57, 468.85, 9, 137.23, 9076.38, 94, 339, 632.1, 178.01, 543.87, 7.57, 'Product B', 'Brand X', 4.3, 469, 86, 0.28, 'Large', 4.1, 'Black', 'Glass', '2018-12-05 00:50:50', '2022-06-03 12:44:42', 312, 745, 'Buy One Get One Free', '2021-03-17 16:08:44', '2022-04-01 19:43:05', 'High', 'Social Media', 'Returning Customers', 49009, 'City A', 'State Z', 91892, 'City C', 'State Y', 80.4, 'No', 'Winter', 'No', 8, 'Yes', 'Low', 17, 'High', 178),
(367249, 132, 18, 'Female', 'Medium', 'No', 8, 'Yes', 'Married', 3, 'Master''s', 'Self-Employed', '2021-12-15 05:13:20', 2574, 'Groceries', 4, 709.52, 0.33, 'Cash', 'Location B', 13, 'Saturday', 11, 3, 172.31, 'Yearly', '2021-06-08 12:40:39', 0.0, 'Location C', 85, 78, 6.07, 367.16, 7, 551.31, 2443.46, 76, 43, 477.95, 729.62, 898.39, 5.58, 'Product D', 'Brand X', 1.5, 622, 92, 0.02, 'Small', 6.7, 'White', 'Wood', '2018-01-21 06:53:32', '2022-02-08 23:43:50', 275, 238, 'Flash Sale', '2021-04-17 23:36:16', '2022-08-20 07:53:31', 'High', 'In-store', 'New Customers', 52282, 'City C', 'State X', 77627, 'City A', 'State Y', 83.53, 'Yes', 'Spring', 'Yes', 17, 'No', 'Low', 1, 'High', 202),
(49296, 133, 42, 'Male', 'Low', 'Yes', 8, 'No', 'Single', 1, 'PhD', 'Employed', '2020-04-04 04:51:10', 7152, 'Groceries', 8, 132.28, 0.17, 'Cash', 'Location B', 22, 'Wednesday', 46, 5, 150.12, 'Monthly', '2021-10-27 01:27:24', 0.21, 'Location C', 42, 82, 2.87, 119.74, 3, 479.58, 8586.01, 36, 166, 327.06, 414.05, 693.9, 9.27, 'Product A', 'Brand X', 2.2, 969, 70, 0.23, 'Medium', 1.66, 'White', 'Metal', '2019-05-27 11:21:51', '2023-03-09 01:20:13', 323, 850, 'Flash Sale', '2021-09-23 11:20:57', '2022-11-26 17:32:39', 'High', 'Social Media', 'New Customers', 54241, 'City A', 'State X', 50249, 'City D', 'State Z', 44.54, 'No', 'Fall', 'No', 11, 'No', 'Medium', 18, 'Medium', 28),
(606870, 134, 24, 'Female', 'Low', 'Yes', 7, 'Yes', 'Married', 0, 'High School', 'Employed', '2021-02-13 15:31:28', 83, 'Electronics', 4, 116.2, 0.12, 'Cash', 'Location C', 5, 'Tuesday', 34, 3, 449.78, 'Weekly', '2021-07-24 13:45:38', 0.15, 'Location D', 15, 19, 3.86, 35.9, 5, 721.8, 2013.73, 69, 82, 197.21, 597.71, 26.77, 9.71, 'Product C', 'Brand X', 1.4, 278, 41, 0.09, 'Large', 1.24, 'Blue', 'Plastic', '2019-10-08 15:09:47', '2023-08-02 21:43:56', 100, 739, 'Buy One Get One Free', '2021-05-15 16:48:13', '2022-11-02 04:34:21', 'Low', 'Social Media', 'Returning Customers', 32155, 'City A', 'State Y', 81767, 'City A', 'State Z', 38.28, 'No', 'Fall', 'No', 0, 'Yes', 'Low', 73, 'High', 342),
(624617, 135, 26, 'Male', 'High', 'Yes', 3, 'Yes', 'Divorced', 4, 'High School', 'Unemployed', '2021-03-09 04:28:26', 100, 'Toys', 4, 629.45, 0.44, 'Mobile Payment', 'Location C', 9, 'Saturday', 23, 1, 227.3, 'Weekly', '2021-03-30 12:25:35', 0.12, 'Location A', 23, 56, 6.54, 292.14, 9, 425.25, 612.5, 2, 161, 900.19, 911.85, 420.62, 2.23, 'Product D', 'Brand Y', 2.4, 521, 87, 0.35, 'Large', 6.68, 'Red', 'Wood', '2018-09-23 05:24:09', '2023-02-17 15:50:47', 210, 613, '20% Off', '2021-11-27 20:03:08', '2022-03-13 02:31:15', 'Low', 'Social Media', 'Returning Customers', 85307, 'City B', 'State X', 65950, 'City A', 'State Z', 16.65, 'No', 'Summer', 'Yes', 3, 'No', 'Medium', 63, 'Medium', 80),
(457729, 136, 41, 'Male', 'Low', 'No', 0, 'Yes', 'Single', 2, 'Master''s', 'Retired', '2020-12-25 08:33:19', 5647, 'Toys', 8, 175.27, 0.28, 'Debit Card', 'Location A', 22, 'Wednesday', 20, 6, 78.82, 'Weekly', '2021-06-06 20:22:34', 0.06, 'Location C', 12, 22, 9.2, 143.37, 9, 27.87, 1385.39, 46, 63, 864.15, 42.12, 920.53, 3.1, 'Product A', 'Brand Z', 1.7, 675, 75, 0.3, 'Large', 1.78, 'Black', 'Wood', '2018-12-03 15:51:03', '2023-02-12 18:14:51', 341, 26, '20% Off', '2021-09-03 14:15:35', '2022-06-23 05:53:48', 'Medium', 'Online', 'New Customers', 28201, 'City A', 'State X', 41439, 'City B', 'State X', 8.45, 'No', 'Fall', 'No', 12, 'No', 'Medium', 55, 'Low', 217),
(250710, 137, 18, 'Female', 'Low', 'No', 5, 'Yes', 'Married', 2, 'Master''s', 'Self-Employed', '2020-08-12 19:56:31', 6698, 'Furniture', 6, 685.53, 0.37, 'Cash', 'Location D', 21, 'Tuesday', 38, 11, 31.24, 'Yearly', '2021-04-04 23:17:19', 0.34, 'Location A', 47, 56, 5.74, 204.14, 9, 21.84, 8410.8, 43, 46, 847.87, 613.43, 718.02, 5.33, 'Product B', 'Brand X', 2.5, 276, 71, 0.46, 'Medium', 8.99, 'Green', 'Plastic', '2018-11-20 21:00:20', '2023-08-20 11:28:56', 332, 81, 'Buy One Get One Free', '2021-12-07 23:46:28', '2022-07-27 07:08:52', 'High', 'Online', 'Returning Customers', 95389, 'City B', 'State X', 53248, 'City C', 'State Y', 81.4, 'Yes', 'Spring', 'Yes', 19, 'Yes', 'Low', 95, 'Medium', 343),
(307058, 138, 61, 'Female', 'High', 'Yes', 6, 'Yes', 'Divorced', 1, 'PhD', 'Retired', '2020-06-05 00:28:56', 9463, 'Toys', 9, 987.76, 0.1, 'Credit Card', 'Location C', 11, 'Saturday', 47, 7, 264.93, 'Monthly', '2021-09-28 17:43:17', 0.01, 'Location A', 83, 50, 4.38, 464.73, 5, 959.31, 3108.89, 99, 435, 117.33, 696.32, 387.7, 9.68, 'Product A', 'Brand Y', 1.9, 580, 90, 0.02, 'Medium', 6.05, 'Black', 'Plastic', '2018-01-12 16:06:56', '2023-09-02 10:31:15', 212, 825, 'Buy One Get One Free', '2021-05-20 05:18:31', '2022-03-14 04:17:00', 'Medium', 'In-store', 'Returning Customers', 49849, 'City B', 'State Z', 31866, 'City A', 'State Y', 10.88, 'No', 'Spring', 'No', 11, 'Yes', 'Low', 17, 'Medium', 43),
(433382, 139, 25, 'Male', 'Medium', 'No', 1, 'No', 'Single', 3, 'PhD', 'Unemployed', '2020-10-28 14:12:08', 8637, 'Toys', 5, 367.28, 0.39, 'Mobile Payment', 'Location C', 0, 'Thursday', 11, 11, 359.19, 'Daily', '2021-08-17 22:36:33', 0.23, 'Location D', 79, 37, 1.9, 315.54, 4, 845.64, 1296.73, 56, 152, 578.76, 164.08, 826.6, 9.01, 'Product C', 'Brand Y', 2.6, 956, 43, 0.34, 'Small', 6.83, 'Red', 'Wood', '2019-02-11 04:08:43', '2022-07-29 05:58:30', 357, 365, 'Buy One Get One Free', '2021-09-21 03:51:01', '2022-05-17 21:46:44', 'Low', 'Online', 'New Customers', 29639, 'City C', 'State Z', 60522, 'City C', 'State Z', 30.91, 'Yes', 'Summer', 'No', 8, 'Yes', 'Low', 28, 'High', 171),
(870865, 140, 41, 'Other', 'Low', 'No', 4, 'Yes', 'Single', 0, 'Master''s', 'Self-Employed', '2021-07-31 23:18:41', 8464, 'Clothing', 7, 833.18, 0.28, 'Debit Card', 'Location D', 23, 'Saturday', 41, 1, 202.09, 'Yearly', '2021-04-07 23:38:57', 0.03, 'Location D', 56, 96, 3.68, 135.26, 2, 581.33, 8677.05, 45, 245, 394.65, 785.46, 179.2, 6.06, 'Product A', 'Brand X', 4.5, 267, 33, 0.05, 'Medium', 9.29, 'Green', 'Wood', '2018-11-08 04:09:04', '2023-07-25 02:25:14', 157, 973, 'Buy One Get One Free', '2021-06-30 09:26:27', '2022-08-23 01:55:59', 'Medium', 'In-store', 'New Customers', 35497, 'City B', 'State X', 30086, 'City A', 'State Z', 52.47, 'Yes', 'Fall', 'No', 4, 'Yes', 'High', 54, 'High', 203),
(616037, 141, 28, 'Male', 'Low', 'No', 3, 'No', 'Single', 0, 'PhD', 'Unemployed', '2021-02-14 13:23:19', 4823, 'Electronics', 2, 618.24, 0.4, 'Debit Card', 'Location D', 20, 'Tuesday', 11, 5, 22.85, 'Daily', '2021-02-17 17:47:25', 0.33, 'Location C', 68, 84, 4.26, 121.5, 3, 196.81, 5471.47, 86, 46, 915.22, 961.48, 321.3, 9.89, 'Product A', 'Brand Z', 4.1, 236, 11, 0.11, 'Large', 2.06, 'White', 'Metal', '2019-06-14 04:03:55', '2022-05-23 15:28:01', 132, 574, 'Flash Sale', '2021-10-18 09:04:50', '2022-02-11 03:51:17', 'Low', 'Social Media', 'New Customers', 31564, 'City D', 'State Z', 64277, 'City D', 'State Y', 4.57, 'Yes', 'Winter', 'Yes', 7, 'No', 'Medium', 67, 'High', 344),
(207902, 142, 68, 'Female', 'Medium', 'No', 0, 'No', 'Divorced', 4, 'PhD', 'Retired', '2021-04-02 05:06:45', 5413, 'Toys', 7, 81.6, 0.3, 'Cash', 'Location B', 20, 'Tuesday', 7, 11, 221.23, 'Weekly', '2021-10-28 14:48:44', 0.01, 'Location C', 17, 38, 4.36, 447.76, 8, 577.86, 3905.72, 55, 352, 19.62, 335.74, 17.66, 0.33, 'Product D', 'Brand X', 1.5, 558, 25, 0.1, 'Medium', 7.82, 'Red', 'Plastic', '2018-01-22 16:53:11', '2022-10-16 04:10:51', 294, 392, 'Flash Sale', '2021-12-04 22:22:14', '2022-01-25 18:57:34', 'Low', 'In-store', 'Returning Customers', 80810, 'City A', 'State Y', 81332, 'City C', 'State Y', 21.2, 'No', 'Fall', 'Yes', 1, 'No', 'High', 41, 'Medium', 204),
(707622, 143, 34, 'Other', 'Low', 'Yes', 0, 'Yes', 'Married', 1, 'Master''s', 'Self-Employed', '2021-03-04 06:38:38', 7782, 'Electronics', 1, 326.04, 0.37, 'Cash', 'Location A', 23, 'Sunday', 11, 12, 43.86, 'Weekly', '2021-01-14 04:58:09', 0.47, 'Location B', 46, 99, 1.17, 186.33, 5, 962.72, 7071.93, 40, 345, 682.88, 272.76, 425.63, 5.29, 'Product D', 'Brand Y', 3.9, 833, 93, 0.48, 'Large', 9.35, 'Blue', 'Glass', '2019-12-07 11:42:32', '2023-05-01 01:01:46', 137, 68, 'Buy One Get One Free', '2021-04-17 14:47:27', '2022-03-27 23:59:40', 'High', 'Social Media', 'New Customers', 45173, 'City C', 'State X', 24669, 'City B', 'State X', 97.39, 'Yes', 'Spring', 'No', 12, 'Yes', 'Medium', 45, 'Low', 347),
(855532, 144, 25, 'Other', 'High', 'Yes', 8, 'No', 'Married', 3, 'Master''s', 'Self-Employed', '2020-02-13 08:54:43', 9466, 'Toys', 6, 386.6, 0.5, 'Credit Card', 'Location A', 12, 'Saturday', 40, 4, 205.92, 'Yearly', '2021-07-20 06:36:21', 0.36, 'Location C', 15, 39, 3.8, 10.31, 4, 21.41, 9621.38, 48, 16, 834.35, 602.07, 782.51, 9.67, 'Product A', 'Brand X', 1.1, 566, 54, 0.48, 'Large', 1.54, 'Blue', 'Wood', '2018-01-16 04:17:21', '2023-07-20 00:44:15', 229, 283, 'Flash Sale', '2021-02-11 17:05:23', '2022-08-23 04:39:50', 'High', 'Social Media', 'New Customers', 65308, 'City A', 'State X', 19562, 'City B', 'State Z', 29.08, 'No', 'Fall', 'No', 3, 'Yes', 'Medium', 73, 'Medium', 169),
(622830, 145, 52, 'Other', 'High', 'No', 7, 'No', 'Married', 0, 'PhD', 'Self-Employed', '2020-03-11 09:33:41', 3697, 'Groceries', 7, 843.12, 0.21, 'Mobile Payment', 'Location C', 20, 'Thursday', 31, 6, 10.07, 'Weekly', '2021-12-06 10:52:04', 0.37, 'Location B', 45, 73, 6.07, 151.33, 0, 928.25, 4172.37, 35, 201, 267.44, 656.98, 289.06, 3.97, 'Product B', 'Brand Z', 4.9, 903, 72, 0.42, 'Medium', 9.65, 'Blue', 'Metal', '2019-09-30 10:28:34', '2022-08-14 21:10:43', 346, 508, 'Buy One Get One Free', '2021-06-28 17:52:51', '2022-03-16 00:15:33', 'High', 'Social Media', 'New Customers', 44578, 'City C', 'State Z', 26082, 'City D', 'State Z', 1.08, 'Yes', 'Summer', 'Yes', 11, 'No', 'Low', 12, 'High', 344),
(566489, 146, 52, 'Male', 'Low', 'No', 2, 'No', 'Married', 3, 'PhD', 'Unemployed', '2020-09-24 08:56:19', 3946, 'Furniture', 1, 366.63, 0.08, 'Cash', 'Location C', 19, 'Tuesday', 11, 7, 407.54, 'Monthly', '2021-02-17 02:49:39', 0.07, 'Location A', 48, 24, 2.18, 359.12, 6, 877.23, 9067.69, 97, 77, 543.61, 674.86, 482.31, 3.86, 'Product C', 'Brand Y', 1.8, 256, 63, 0.05, 'Small', 8.28, 'Black', 'Glass', '2019-10-25 00:07:03', '2023-08-20 12:49:51', 246, 891, 'Flash Sale', '2021-01-01 14:52:20', '2022-05-12 16:37:07', 'Medium', 'Social Media', 'Returning Customers', 54359, 'City A', 'State X', 29978, 'City C', 'State Y', 37.74, 'Yes', 'Spring', 'Yes', 2, 'Yes', 'Low', 88, 'High', 238),
(289767, 147, 50, 'Female', 'Medium', 'No', 0, 'Yes', 'Married', 2, 'Bachelor''s', 'Self-Employed', '2021-11-06 07:35:42', 8594, 'Furniture', 4, 212.82, 0.32, 'Debit Card', 'Location B', 10, 'Thursday', 8, 4, 123.93, 'Daily', '2021-07-31 18:55:19', 0.08, 'Location C', 15, 34, 1.19, 396.77, 8, 535.81, 3110.05, 13, 476, 128.13, 64.31, 64.01, 3.47, 'Product A', 'Brand Y', 4.6, 994, 66, 0.25, 'Small', 7.76, 'Green', 'Metal', '2019-12-28 04:53:23', '2022-06-15 02:41:15', 47, 739, 'Buy One Get One Free', '2021-04-21 23:25:49', '2022-04-08 13:26:04', 'Low', 'In-store', 'New Customers', 67790, 'City A', 'State X', 58599, 'City C', 'State Z', 90.21, 'No', 'Summer', 'No', 7, 'No', 'High', 41, 'High', 350),
(558959, 148, 76, 'Other', 'High', 'No', 8, 'Yes', 'Married', 1, 'Master''s', 'Unemployed', '2020-03-06 21:43:38', 1877, 'Clothing', 6, 349.41, 0.18, 'Mobile Payment', 'Location C', 16, 'Saturday', 9, 10, 466.23, 'Weekly', '2021-07-03 19:50:22', 0.1, 'Location C', 91, 78, 6.54, 47.95, 0, 252.95, 6876.95, 10, 63, 233.88, 107.87, 230.26, 1.57, 'Product A', 'Brand Z', 3.6, 191, 46, 0.08, 'Medium', 8.03, 'Green', 'Wood', '2019-08-16 17:31:17', '2023-02-04 14:27:17', 190, 577, '20% Off', '2021-06-09 05:36:09', '2022-05-08 17:31:45', 'Medium', 'Online', 'New Customers', 94201, 'City B', 'State X', 37042, 'City A', 'State Z', 72.92, 'Yes', 'Summer', 'Yes', 7, 'Yes', 'Medium', 13, 'Medium', 61),
(408007, 149, 22, 'Male', 'Low', 'No', 2, 'No', 'Married', 1, 'Master''s', 'Self-Employed', '2021-08-27 05:45:17', 1082, 'Clothing', 5, 844.21, 0.07, 'Cash', 'Location A', 11, 'Tuesday', 2, 2, 463.92, 'Monthly', '2021-10-03 11:14:12', 0.47, 'Location B', 32, 43, 9.65, 416.19, 1, 605.9, 9505.89, 38, 372, 108.01, 50.96, 407.67, 6.06, 'Product B', 'Brand Z', 1.8, 685, 47, 0.35, 'Medium', 1.33, 'Green', 'Metal', '2019-10-15 19:36:11', '2023-12-11 23:57:51', 338, 849, 'Buy One Get One Free', '2021-03-01 02:37:48', '2022-12-11 11:35:46', 'Medium', 'In-store', 'New Customers', 52494, 'City A', 'State X', 30935, 'City A', 'State X', 99.74, 'Yes', 'Spring', 'No', 5, 'Yes', 'Medium', 94, 'Low', 83);

-- ============================================================
-- DATABASE 3 : retail_2nf  (Second Normal Form)
-- Changes from 1NF:
--   Partial dependencies removed — attributes that depend on
--   only one entity are moved into dedicated tables.
--   Tables: customers, products, promotions, stores, transactions
-- =========================================================
CREATE DATABASE retail_2nf;
USE retail_2nf;

-- customers: all attributes that depend solely on customer_id
CREATE TABLE customers (
    customer_id               INT PRIMARY KEY,
    age                       INT,
    gender                    VARCHAR(20),
    income_bracket            ENUM('High','Medium','Low'),
    loyalty_program           ENUM('Yes','No'),
    membership_years          INT,
    churned                   ENUM('Yes','No'),
    marital_status            VARCHAR(20),
    number_of_children        INT,
    education_level           VARCHAR(30),
    occupation                VARCHAR(30),
    avg_purchase_value        DECIMAL(10,2),
    purchase_frequency        VARCHAR(20),
    last_purchase_date        DATETIME,
    avg_discount_used         DECIMAL(5,2),
    preferred_store           VARCHAR(30),
    online_purchases          INT,
    in_store_purchases        INT,
    avg_items_per_transaction DECIMAL(10,2),
    avg_transaction_value     DECIMAL(10,2),
    total_returned_items      INT,
    total_returned_value      DECIMAL(10,2),
    total_sales               DECIMAL(10,2),
    total_transactions        INT,
    total_items_purchased     INT,
    total_discounts_received  DECIMAL(10,2),
    avg_spent_per_category    DECIMAL(10,2),
    max_single_purchase_value DECIMAL(10,2),
    min_single_purchase_value DECIMAL(10,2),
    customer_zip_code         VARCHAR(20),
    customer_city             VARCHAR(50),
    customer_state            VARCHAR(50),
    customer_support_calls    INT,
    email_subscriptions       ENUM('Yes','No'),
    app_usage                 VARCHAR(20),
    website_visits            INT,
    social_media_engagement   VARCHAR(20),
    days_since_last_purchase  INT
);

INSERT INTO customers (customer_id, age, gender, income_bracket, loyalty_program, membership_years, churned, marital_status, number_of_children, education_level, occupation, avg_purchase_value, purchase_frequency, last_purchase_date, avg_discount_used, preferred_store, online_purchases, in_store_purchases, avg_items_per_transaction, avg_transaction_value, total_returned_items, total_returned_value, total_sales, total_transactions, total_items_purchased, total_discounts_received, avg_spent_per_category, max_single_purchase_value, min_single_purchase_value, customer_zip_code, customer_city, customer_state, customer_support_calls, email_subscriptions, app_usage, website_visits, social_media_engagement, days_since_last_purchase) VALUES
(1, 56, 'Other', 'High', 'No', 0, 'No', 'Divorced', 3, 'Bachelor''s', 'Self-Employed', 411.13, 'Weekly', '2021-09-11 04:22:38', 0.02, 'Location A', 55, 86, 8.64, 171.83, 0, 750.4, 563.16, 69, 367, 415.01, 114.28, 679.25, 0.28, 37848, 'City D', 'State Y', 5, 'No', 'High', 30, 'High', 40),
(2, 69, 'Female', 'Medium', 'No', 2, 'No', 'Married', 2, 'PhD', 'Unemployed', 268.71, 'Daily', '2021-05-16 12:01:16', 0.33, 'Location C', 48, 2, 9.6, 20.18, 4, 551.6, 7554.57, 8, 475, 801.79, 305.95, 491.56, 4.65, 44896, 'City A', 'State X', 6, 'No', 'High', 40, 'Medium', 338),
(3, 46, 'Female', 'Low', 'No', 5, 'No', 'Married', 3, 'Bachelor''s', 'Self-Employed', 246.79, 'Weekly', '2021-02-07 16:47:48', 0.47, 'Location B', 16, 45, 1.55, 55.17, 0, 629.19, 7564.14, 73, 138, 264.31, 426.7, 938.26, 7.3, 11816, 'City B', 'State X', 2, 'Yes', 'Low', 89, 'Medium', 61),
(4, 32, 'Female', 'Low', 'No', 0, 'No', 'Divorced', 2, 'Master''s', 'Employed', 178.92, 'Weekly', '2021-12-30 23:48:26', 0.41, 'Location B', 50, 47, 1.78, 15.79, 3, 346.67, 8125.92, 20, 158, 192.93, 689.58, 644.31, 7.31, 78604, 'City A', 'State Y', 12, 'No', 'Low', 12, 'Low', 42),
(5, 60, 'Female', 'Low', 'Yes', 7, 'Yes', 'Divorced', 2, 'Bachelor''s', 'Employed', 214.06, 'Yearly', '2021-11-02 11:48:25', 0.22, 'Location B', 48, 42, 9.38, 240.03, 2, 979.91, 114.32, 83, 263, 497.26, 715.86, 162.86, 1.92, 17760, 'City B', 'State Z', 3, 'No', 'Medium', 31, 'Low', 242),
(6, 25, 'Other', 'Medium', 'Yes', 4, 'Yes', 'Divorced', 0, 'Bachelor''s', 'Unemployed', 498.08, 'Weekly', '2021-09-22 18:23:28', 0.09, 'Location C', 3, 6, 5.36, 52.14, 9, 654.76, 3372.17, 52, 324, 903.91, 34.78, 304.16, 4.52, 54549, 'City D', 'State Z', 4, 'Yes', 'Medium', 80, 'High', 147),
(7, 78, 'Male', 'High', 'No', 0, 'No', 'Single', 2, 'Master''s', 'Retired', 486.99, 'Monthly', '2021-08-08 21:30:47', 0.0, 'Location B', 40, 84, 3.24, 49.28, 7, 874.15, 1322.64, 58, 76, 911.93, 186.46, 132.03, 4.87, 76235, 'City D', 'State X', 16, 'No', 'Medium', 9, 'High', 191),
(8, 38, 'Other', 'Low', 'Yes', 2, 'No', 'Married', 1, 'Master''s', 'Employed', 188.97, 'Monthly', '2021-12-31 23:40:55', 0.15, 'Location D', 57, 4, 5.48, 11.62, 3, 761.87, 1716.65, 86, 129, 171.27, 805.17, 836.72, 2.76, 52863, 'City B', 'State Y', 1, 'No', 'Medium', 23, 'Medium', 127),
(9, 56, 'Female', 'Low', 'No', 0, 'No', 'Single', 4, 'PhD', 'Self-Employed', 95.89, 'Daily', '2021-04-16 23:26:21', 0.38, 'Location D', 61, 88, 2.3, 383.94, 3, 717.51, 1358.62, 88, 270, 827.61, 360.27, 888.73, 4.79, 65537, 'City C', 'State Y', 0, 'No', 'Medium', 43, 'Medium', 68),
(10, 75, 'Male', 'Medium', 'No', 3, 'No', 'Married', 2, 'High School', 'Self-Employed', 428.36, 'Yearly', '2021-08-17 06:19:23', 0.49, 'Location A', 25, 6, 8.82, 134.85, 3, 642.23, 6757.7, 74, 70, 74.83, 908.07, 547.2, 7.7, 43331, 'City C', 'State X', 0, 'No', 'Medium', 57, 'High', 309),
(11, 36, 'Female', 'Low', 'No', 1, 'No', 'Divorced', 1, 'Bachelor''s', 'Retired', 85.82, 'Yearly', '2021-11-13 12:11:26', 0.18, 'Location D', 13, 2, 4.2, 414.24, 1, 490.88, 8484.33, 71, 127, 866.01, 353.94, 131.98, 2.21, 11562, 'City C', 'State Z', 9, 'No', 'High', 98, 'Medium', 328),
(12, 40, 'Female', 'High', 'No', 2, 'No', 'Single', 0, 'High School', 'Employed', 89.15, 'Daily', '2021-09-11 12:30:17', 0.32, 'Location A', 69, 50, 6.32, 445.87, 4, 10.79, 999.17, 29, 274, 590.86, 66.03, 561.37, 5.25, 93685, 'City A', 'State X', 3, 'No', 'High', 62, 'Medium', 230),
(13, 28, 'Other', 'Medium', 'Yes', 7, 'No', 'Single', 2, 'Master''s', 'Unemployed', 45.89, 'Weekly', '2021-05-03 01:51:33', 0.14, 'Location C', 26, 55, 9.58, 141.05, 7, 167.54, 923.13, 65, 390, 661.85, 476.26, 174.23, 7.55, 32141, 'City D', 'State Y', 9, 'No', 'Medium', 22, 'High', 242),
(14, 28, 'Male', 'Low', 'No', 6, 'Yes', 'Single', 3, 'Master''s', 'Employed', 286.02, 'Yearly', '2021-01-04 14:49:44', 0.3, 'Location C', 95, 81, 8.49, 235.89, 2, 6.54, 4678.45, 11, 52, 240.58, 908.69, 144.89, 6.25, 80781, 'City C', 'State Y', 16, 'No', 'High', 54, 'Low', 86),
(15, 41, 'Male', 'Medium', 'No', 7, 'No', 'Divorced', 3, 'PhD', 'Employed', 483.34, 'Daily', '2021-01-11 23:09:33', 0.4, 'Location B', 51, 26, 8.04, 474.91, 1, 670.06, 2768.37, 3, 18, 726.34, 46.8, 869.97, 6.22, 70478, 'City D', 'State Z', 4, 'Yes', 'High', 35, 'Low', 303),
(16, 70, 'Male', 'Medium', 'No', 9, 'Yes', 'Divorced', 4, 'High School', 'Retired', 438.19, 'Yearly', '2021-03-15 22:02:13', 0.2, 'Location C', 93, 7, 2.37, 375.92, 6, 46.09, 3992.83, 79, 69, 914.16, 878.53, 310.36, 1.85, 46924, 'City A', 'State Z', 6, 'No', 'Low', 63, 'High', 257),
(17, 53, 'Female', 'Medium', 'Yes', 9, 'Yes', 'Divorced', 1, 'Bachelor''s', 'Retired', 41.16, 'Weekly', '2021-11-09 03:08:19', 0.14, 'Location B', 78, 79, 5.06, 344.59, 0, 972.17, 6936.3, 38, 17, 752.52, 509.73, 533.66, 2.74, 40401, 'City D', 'State Z', 15, 'No', 'Low', 10, 'Medium', 69),
(18, 57, 'Male', 'Low', 'No', 6, 'No', 'Divorced', 0, 'High School', 'Employed', 346.51, 'Yearly', '2021-06-16 18:54:43', 0.07, 'Location C', 49, 17, 7.71, 49.8, 3, 991.62, 5689.28, 13, 63, 729.5, 456.12, 317.32, 9.2, 52762, 'City D', 'State X', 0, 'Yes', 'High', 21, 'Medium', 93),
(19, 41, 'Other', 'Medium', 'No', 9, 'Yes', 'Divorced', 0, 'Bachelor''s', 'Employed', 49.85, 'Weekly', '2021-12-05 12:42:18', 0.03, 'Location D', 53, 96, 4.31, 280.97, 0, 60.55, 3654.8, 66, 258, 976.45, 295.19, 413.9, 8.28, 38197, 'City A', 'State X', 3, 'Yes', 'High', 45, 'Medium', 341),
(20, 20, 'Male', 'Low', 'No', 7, 'No', 'Single', 3, 'PhD', 'Unemployed', 431.04, 'Weekly', '2021-07-29 15:58:29', 0.1, 'Location D', 90, 36, 2.9, 138.55, 5, 567.8, 7551.92, 75, 41, 385.76, 948.55, 426.86, 7.48, 47478, 'City D', 'State Y', 8, 'No', 'High', 65, 'Low', 233),
(21, 39, 'Female', 'High', 'Yes', 9, 'Yes', 'Divorced', 0, 'PhD', 'Employed', 312.25, 'Daily', '2021-12-05 04:22:35', 0.32, 'Location D', 26, 76, 3.06, 107.81, 9, 811.28, 9174.37, 23, 478, 242.87, 796.38, 615.03, 5.25, 74500, 'City D', 'State Y', 4, 'Yes', 'High', 27, 'High', 185),
(22, 70, 'Male', 'High', 'No', 8, 'No', 'Divorced', 0, 'Bachelor''s', 'Employed', 291.88, 'Weekly', '2021-05-02 04:02:48', 0.13, 'Location D', 3, 38, 4.36, 75.13, 8, 305.77, 533.97, 83, 57, 452.71, 897.34, 861.32, 7.32, 69058, 'City C', 'State Z', 5, 'Yes', 'Medium', 76, 'Medium', 192),
(23, 19, 'Other', 'Low', 'No', 1, 'No', 'Divorced', 1, 'High School', 'Unemployed', 128.13, 'Yearly', '2021-12-08 12:06:34', 0.27, 'Location A', 30, 99, 5.7, 336.76, 3, 234.8, 8820.87, 61, 273, 984.42, 562.15, 744.39, 4.3, 58301, 'City A', 'State Z', 10, 'Yes', 'High', 43, 'Medium', 260),
(24, 41, 'Male', 'Low', 'Yes', 8, 'No', 'Single', 0, 'High School', 'Retired', 403.68, 'Daily', '2021-08-25 11:39:25', 0.06, 'Location C', 32, 36, 7.42, 248.58, 9, 796.04, 5456.91, 66, 372, 218.42, 892.43, 378.52, 1.61, 21585, 'City C', 'State Z', 3, 'Yes', 'Low', 0, 'Medium', 306),
(25, 61, 'Female', 'Medium', 'No', 9, 'Yes', 'Single', 4, 'PhD', 'Unemployed', 51.8, 'Weekly', '2021-12-14 07:01:56', 0.34, 'Location B', 69, 60, 9.41, 172.2, 2, 947.01, 1568.09, 81, 24, 96.81, 430.51, 794.22, 1.42, 80677, 'City A', 'State Z', 15, 'Yes', 'Medium', 50, 'Medium', 278),
(26, 47, 'Male', 'High', 'No', 4, 'Yes', 'Single', 0, 'High School', 'Retired', 194.16, 'Yearly', '2021-05-19 01:31:16', 0.06, 'Location B', 42, 94, 1.88, 374.84, 3, 79.14, 1639.63, 50, 213, 395.49, 539.79, 381.46, 8.51, 79310, 'City D', 'State Z', 6, 'No', 'High', 88, 'Low', 205),
(27, 55, 'Other', 'Low', 'No', 8, 'Yes', 'Married', 3, 'High School', 'Self-Employed', 42.64, 'Weekly', '2021-04-24 14:21:34', 0.07, 'Location C', 58, 17, 6.8, 70.51, 9, 343.02, 292.69, 91, 52, 786.2, 104.57, 628.14, 4.82, 63089, 'City A', 'State X', 2, 'No', 'Medium', 16, 'High', 242),
(28, 19, 'Other', 'Low', 'Yes', 0, 'No', 'Married', 4, 'PhD', 'Self-Employed', 181.27, 'Monthly', '2021-06-26 04:42:46', 0.5, 'Location D', 91, 67, 9.27, 17.7, 1, 138.14, 2909.77, 81, 322, 546.48, 168.83, 900.06, 4.68, 64368, 'City C', 'State Z', 4, 'Yes', 'Low', 27, 'Low', 119),
(29, 77, 'Male', 'Low', 'No', 7, 'No', 'Single', 1, 'Bachelor''s', 'Retired', 78.13, 'Daily', '2021-03-10 18:14:41', 0.34, 'Location B', 42, 47, 6.73, 473.87, 8, 96.61, 1459.27, 8, 354, 921.71, 940.9, 214.97, 4.8, 49343, 'City C', 'State Z', 3, 'Yes', 'Medium', 68, 'Low', 284),
(30, 38, 'Female', 'Low', 'Yes', 5, 'No', 'Divorced', 2, 'High School', 'Unemployed', 181.81, 'Weekly', '2021-11-04 23:39:10', 0.48, 'Location C', 30, 81, 6.07, 278.66, 1, 579.21, 2767.61, 93, 252, 875.62, 160.62, 587.34, 7.83, 66903, 'City C', 'State Y', 0, 'Yes', 'Low', 42, 'Medium', 39),
(31, 50, 'Male', 'Low', 'Yes', 4, 'Yes', 'Married', 4, 'PhD', 'Self-Employed', 160.34, 'Monthly', '2021-05-18 05:17:41', 0.06, 'Location B', 8, 54, 1.38, 118.2, 5, 309.29, 3464.48, 23, 448, 892.7, 700.18, 361.75, 9.31, 67111, 'City C', 'State Y', 8, 'No', 'Low', 40, 'Low', 173),
(32, 29, 'Other', 'Medium', 'No', 3, 'No', 'Married', 0, 'Bachelor''s', 'Employed', 14.02, 'Daily', '2021-08-05 02:36:32', 0.15, 'Location B', 99, 7, 4.58, 182.56, 4, 360.44, 5059.33, 68, 290, 472.77, 200.52, 860.59, 8.57, 61623, 'City D', 'State X', 16, 'No', 'High', 50, 'Medium', 223),
(33, 75, 'Other', 'High', 'No', 9, 'Yes', 'Single', 0, 'High School', 'Self-Employed', 357.02, 'Weekly', '2021-02-27 18:54:13', 0.41, 'Location D', 48, 61, 3.82, 136.95, 4, 991.22, 6662.93, 75, 431, 726.46, 451.1, 812.88, 4.42, 33297, 'City B', 'State Z', 15, 'No', 'Low', 99, 'Low', 16),
(34, 39, 'Female', 'High', 'Yes', 0, 'Yes', 'Divorced', 0, 'Master''s', 'Unemployed', 481.38, 'Yearly', '2021-07-06 13:17:09', 0.06, 'Location D', 41, 72, 8.74, 415.71, 6, 323.2, 9816.39, 11, 296, 381.69, 321.45, 493.08, 4.55, 26320, 'City D', 'State X', 7, 'No', 'Low', 91, 'High', 358),
(35, 78, 'Other', 'Low', 'No', 1, 'No', 'Single', 3, 'Bachelor''s', 'Employed', 411.66, 'Daily', '2021-06-08 16:30:47', 0.04, 'Location B', 84, 37, 2.86, 245.76, 8, 340.0, 4831.51, 55, 98, 597.08, 448.33, 255.5, 3.76, 94542, 'City A', 'State Y', 17, 'Yes', 'Low', 7, 'High', 162),
(36, 61, 'Other', 'Low', 'Yes', 0, 'Yes', 'Married', 4, 'Bachelor''s', 'Self-Employed', 467.08, 'Weekly', '2021-06-15 08:09:18', 0.14, 'Location B', 68, 80, 3.21, 11.47, 0, 96.78, 7063.64, 23, 189, 87.51, 201.0, 395.98, 6.96, 28124, 'City D', 'State X', 19, 'Yes', 'High', 90, 'High', 274),
(37, 42, 'Male', 'Low', 'No', 3, 'Yes', 'Married', 3, 'High School', 'Retired', 389.46, 'Yearly', '2021-03-20 22:05:07', 0.18, 'Location C', 70, 92, 7.36, 415.77, 0, 154.3, 3387.4, 28, 179, 371.2, 28.91, 419.97, 9.83, 32593, 'City B', 'State Y', 2, 'Yes', 'Low', 79, 'High', 164),
(38, 66, 'Other', 'High', 'No', 0, 'Yes', 'Married', 1, 'PhD', 'Employed', 254.4, 'Yearly', '2021-06-22 18:16:10', 0.13, 'Location B', 22, 95, 4.02, 197.03, 2, 761.03, 4817.8, 75, 289, 405.26, 659.53, 348.73, 2.14, 55973, 'City B', 'State Z', 11, 'No', 'High', 63, 'Low', 196),
(39, 44, 'Male', 'Medium', 'No', 4, 'Yes', 'Divorced', 2, 'High School', 'Unemployed', 31.62, 'Monthly', '2021-08-15 16:23:40', 0.11, 'Location B', 97, 77, 8.66, 310.0, 2, 928.32, 5974.24, 71, 370, 318.75, 713.85, 89.07, 9.2, 62306, 'City D', 'State Y', 10, 'No', 'High', 91, 'Medium', 164),
(40, 76, 'Other', 'High', 'Yes', 6, 'No', 'Single', 4, 'Master''s', 'Retired', 28.56, 'Daily', '2021-10-31 05:40:56', 0.2, 'Location A', 68, 7, 6.73, 123.55, 3, 261.36, 9021.37, 60, 281, 533.8, 121.39, 333.03, 0.71, 26972, 'City C', 'State X', 19, 'Yes', 'Medium', 7, 'Low', 362),
(41, 59, 'Male', 'High', 'No', 2, 'No', 'Married', 2, 'PhD', 'Employed', 217.44, 'Yearly', '2021-05-18 07:01:22', 0.11, 'Location B', 47, 91, 6.36, 21.8, 7, 244.95, 9144.04, 36, 321, 40.19, 317.76, 24.52, 5.64, 17351, 'City D', 'State Y', 11, 'Yes', 'Medium', 50, 'High', 172),
(42, 45, 'Male', 'High', 'Yes', 4, 'Yes', 'Married', 2, 'Master''s', 'Self-Employed', 324.08, 'Monthly', '2021-02-26 12:36:34', 0.29, 'Location A', 15, 12, 3.78, 78.18, 5, 691.7, 5728.99, 76, 261, 958.42, 551.81, 987.42, 4.21, 67043, 'City A', 'State X', 4, 'No', 'Medium', 97, 'Low', 216),
(43, 77, 'Other', 'High', 'Yes', 3, 'No', 'Single', 1, 'PhD', 'Self-Employed', 171.04, 'Monthly', '2021-06-13 04:50:34', 0.15, 'Location A', 47, 80, 9.45, 350.34, 8, 107.05, 3526.23, 76, 498, 930.2, 689.46, 388.1, 2.19, 62751, 'City D', 'State Y', 9, 'No', 'High', 37, 'Medium', 192),
(44, 33, 'Other', 'Medium', 'Yes', 8, 'Yes', 'Divorced', 3, 'PhD', 'Employed', 364.96, 'Daily', '2021-04-20 22:03:42', 0.08, 'Location C', 68, 2, 2.91, 185.72, 6, 560.52, 6448.9, 40, 165, 254.38, 619.49, 829.4, 9.24, 38995, 'City C', 'State X', 3, 'Yes', 'Medium', 71, 'Medium', 183),
(45, 32, 'Female', 'High', 'No', 1, 'No', 'Single', 4, 'Master''s', 'Unemployed', 247.3, 'Yearly', '2021-01-18 13:08:25', 0.46, 'Location A', 92, 92, 6.82, 24.32, 8, 525.11, 1723.41, 70, 420, 119.32, 151.2, 415.21, 2.12, 66432, 'City B', 'State Y', 15, 'Yes', 'Medium', 68, 'Low', 206),
(46, 79, 'Female', 'High', 'Yes', 3, 'No', 'Married', 1, 'Master''s', 'Unemployed', 364.83, 'Daily', '2021-05-04 13:04:12', 0.42, 'Location A', 80, 17, 8.28, 150.71, 8, 113.22, 6292.38, 5, 275, 780.08, 24.77, 138.65, 0.35, 49394, 'City C', 'State Z', 9, 'No', 'Medium', 13, 'Low', 70),
(47, 79, 'Male', 'Low', 'Yes', 5, 'No', 'Married', 0, 'PhD', 'Self-Employed', 168.61, 'Yearly', '2021-05-29 02:41:16', 0.15, 'Location B', 1, 30, 3.22, 180.9, 9, 581.05, 8230.32, 9, 464, 687.47, 944.38, 987.07, 2.02, 64680, 'City D', 'State X', 11, 'No', 'Medium', 31, 'Medium', 209),
(48, 64, 'Male', 'Low', 'No', 3, 'Yes', 'Single', 0, 'PhD', 'Unemployed', 399.38, 'Weekly', '2021-05-27 21:53:00', 0.13, 'Location A', 19, 50, 9.25, 459.58, 0, 350.27, 8729.63, 59, 196, 646.09, 339.8, 71.69, 6.48, 10997, 'City A', 'State X', 13, 'Yes', 'High', 43, 'Low', 229),
(49, 79, 'Other', 'Low', 'No', 9, 'No', 'Married', 0, 'PhD', 'Self-Employed', 95.48, 'Weekly', '2021-04-05 11:32:25', 0.25, 'Location C', 94, 17, 6.0, 272.65, 0, 979.78, 1558.77, 66, 51, 345.78, 214.71, 544.48, 0.44, 43560, 'City A', 'State X', 15, 'Yes', 'High', 7, 'Low', 306),
(50, 68, 'Male', 'Medium', 'Yes', 0, 'No', 'Single', 1, 'PhD', 'Employed', 425.46, 'Daily', '2021-08-19 21:06:45', 0.34, 'Location D', 25, 94, 6.35, 270.64, 7, 277.97, 429.84, 30, 444, 516.4, 228.62, 605.55, 2.13, 71882, 'City B', 'State Y', 15, 'No', 'High', 92, 'High', 237),
(51, 61, 'Female', 'Medium', 'Yes', 2, 'No', 'Divorced', 0, 'Master''s', 'Self-Employed', 80.52, 'Monthly', '2021-02-15 08:14:01', 0.35, 'Location A', 54, 55, 4.23, 454.29, 1, 874.34, 8147.34, 29, 318, 111.29, 831.76, 696.82, 2.49, 24662, 'City C', 'State Z', 10, 'Yes', 'High', 10, 'Medium', 300),
(52, 72, 'Male', 'Medium', 'Yes', 8, 'Yes', 'Married', 1, 'Master''s', 'Self-Employed', 499.91, 'Weekly', '2021-10-08 17:49:04', 0.16, 'Location B', 23, 35, 4.3, 276.41, 3, 541.0, 7953.11, 30, 447, 644.05, 208.02, 833.51, 2.13, 90106, 'City B', 'State X', 11, 'No', 'Medium', 22, 'Low', 203),
(53, 69, 'Male', 'High', 'Yes', 5, 'No', 'Married', 1, 'High School', 'Employed', 380.77, 'Yearly', '2021-05-15 20:39:23', 0.21, 'Location A', 7, 79, 1.97, 256.48, 9, 149.25, 566.77, 94, 328, 654.18, 519.78, 772.18, 6.36, 73957, 'City C', 'State Z', 0, 'Yes', 'Low', 47, 'High', 81),
(54, 74, 'Male', 'Low', 'No', 9, 'Yes', 'Divorced', 1, 'Bachelor''s', 'Self-Employed', 201.76, 'Weekly', '2021-08-02 12:35:37', 0.46, 'Location A', 98, 10, 2.81, 204.1, 9, 478.46, 1530.61, 6, 396, 929.23, 426.45, 330.11, 4.4, 78757, 'City D', 'State X', 18, 'Yes', 'Low', 26, 'Medium', 67),
(55, 20, 'Male', 'High', 'No', 6, 'No', 'Single', 1, 'Bachelor''s', 'Retired', 22.74, 'Weekly', '2021-07-29 16:58:32', 0.22, 'Location B', 66, 22, 1.66, 431.97, 7, 482.75, 5650.68, 35, 466, 747.64, 15.4, 178.9, 5.05, 55287, 'City C', 'State Y', 11, 'Yes', 'High', 68, 'Medium', 216),
(56, 54, 'Female', 'Low', 'No', 1, 'Yes', 'Single', 0, 'Bachelor''s', 'Unemployed', 210.12, 'Monthly', '2021-11-14 13:30:28', 0.08, 'Location A', 49, 2, 5.71, 411.23, 6, 296.55, 3988.94, 62, 171, 965.81, 210.18, 625.58, 3.66, 70894, 'City D', 'State X', 10, 'No', 'High', 51, 'High', 141),
(57, 68, 'Other', 'Low', 'Yes', 8, 'No', 'Single', 3, 'High School', 'Retired', 389.24, 'Yearly', '2021-05-13 09:08:08', 0.3, 'Location B', 49, 10, 5.29, 249.95, 7, 201.32, 7023.52, 10, 317, 914.36, 911.34, 733.02, 4.28, 10347, 'City D', 'State Z', 10, 'Yes', 'High', 67, 'Medium', 218),
(58, 24, 'Other', 'Low', 'No', 2, 'No', 'Single', 1, 'Master''s', 'Unemployed', 297.64, 'Yearly', '2021-07-15 04:00:17', 0.27, 'Location A', 8, 1, 3.53, 158.09, 0, 717.16, 8234.11, 75, 67, 488.93, 431.86, 369.92, 9.49, 39795, 'City B', 'State Y', 13, 'Yes', 'Low', 26, 'High', 148),
(59, 38, 'Male', 'High', 'No', 6, 'No', 'Divorced', 0, 'Bachelor''s', 'Retired', 360.68, 'Weekly', '2021-02-18 05:25:12', 0.31, 'Location A', 56, 6, 2.05, 300.6, 4, 516.38, 7492.81, 74, 258, 742.7, 922.23, 880.43, 9.92, 87812, 'City A', 'State Z', 3, 'Yes', 'Low', 0, 'High', 171),
(60, 26, 'Female', 'High', 'No', 6, 'No', 'Divorced', 2, 'PhD', 'Self-Employed', 475.65, 'Monthly', '2021-08-22 03:37:43', 0.49, 'Location C', 45, 0, 2.76, 62.36, 4, 261.12, 8182.9, 6, 285, 54.96, 980.45, 280.07, 8.56, 98831, 'City B', 'State Y', 19, 'Yes', 'Low', 57, 'High', 274),
(61, 56, 'Female', 'Medium', 'No', 3, 'Yes', 'Divorced', 3, 'PhD', 'Employed', 422.91, 'Weekly', '2021-11-23 17:27:21', 0.25, 'Location A', 82, 92, 1.9, 42.39, 5, 720.97, 7578.38, 43, 92, 275.91, 587.16, 354.48, 7.11, 74012, 'City D', 'State Z', 12, 'No', 'High', 66, 'High', 158),
(62, 35, 'Female', 'High', 'No', 5, 'Yes', 'Divorced', 3, 'PhD', 'Unemployed', 223.42, 'Yearly', '2021-08-09 00:41:15', 0.39, 'Location D', 68, 52, 8.92, 418.52, 6, 214.13, 5935.52, 31, 197, 837.37, 178.78, 912.9, 1.51, 49612, 'City B', 'State X', 7, 'Yes', 'Medium', 74, 'Medium', 160),
(63, 21, 'Male', 'High', 'Yes', 2, 'No', 'Divorced', 2, 'Bachelor''s', 'Self-Employed', 475.59, 'Yearly', '2021-02-01 18:43:21', 0.25, 'Location D', 24, 98, 7.79, 98.36, 3, 986.82, 8290.39, 21, 269, 356.39, 736.4, 914.65, 7.59, 59175, 'City D', 'State X', 8, 'Yes', 'Low', 30, 'Medium', 234),
(64, 42, 'Male', 'Medium', 'Yes', 2, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Retired', 340.58, 'Monthly', '2021-07-08 10:44:31', 0.27, 'Location C', 79, 48, 2.66, 424.97, 2, 830.47, 3950.34, 53, 434, 102.01, 620.17, 896.57, 6.77, 10545, 'City D', 'State Z', 4, 'Yes', 'Medium', 89, 'Medium', 280),
(65, 77, 'Female', 'Low', 'No', 1, 'No', 'Divorced', 4, 'High School', 'Employed', 76.57, 'Daily', '2021-01-08 03:12:29', 0.32, 'Location A', 89, 14, 3.64, 477.54, 0, 403.13, 2347.82, 92, 339, 744.5, 374.31, 419.02, 8.03, 42205, 'City B', 'State Y', 6, 'Yes', 'Medium', 36, 'Low', 84),
(66, 31, 'Male', 'Low', 'No', 9, 'Yes', 'Married', 4, 'Bachelor''s', 'Unemployed', 104.12, 'Monthly', '2021-01-23 13:46:58', 0.24, 'Location A', 94, 34, 5.7, 438.15, 5, 916.89, 8007.38, 68, 231, 361.36, 213.21, 324.37, 3.61, 59026, 'City C', 'State Z', 15, 'No', 'Medium', 84, 'Low', 349),
(67, 67, 'Other', 'High', 'Yes', 7, 'Yes', 'Married', 2, 'PhD', 'Employed', 238.32, 'Yearly', '2021-12-20 08:00:19', 0.37, 'Location A', 92, 20, 7.6, 162.58, 8, 693.34, 2245.16, 17, 191, 945.35, 520.58, 717.02, 2.76, 63036, 'City C', 'State X', 3, 'Yes', 'Medium', 68, 'Low', 56),
(68, 75, 'Other', 'Medium', 'No', 0, 'No', 'Married', 0, 'Bachelor''s', 'Retired', 296.79, 'Monthly', '2021-01-04 03:59:32', 0.24, 'Location B', 56, 41, 5.75, 354.49, 5, 173.68, 1968.28, 13, 306, 12.95, 525.02, 964.71, 6.3, 60429, 'City C', 'State X', 5, 'No', 'Low', 30, 'Medium', 8),
(69, 26, 'Male', 'High', 'Yes', 5, 'No', 'Single', 4, 'High School', 'Retired', 466.77, 'Yearly', '2021-05-01 15:09:15', 0.47, 'Location A', 6, 44, 5.18, 491.31, 0, 165.13, 2715.76, 38, 147, 831.94, 917.7, 282.62, 4.97, 26009, 'City A', 'State X', 0, 'No', 'Medium', 83, 'High', 169),
(70, 43, 'Other', 'Medium', 'No', 7, 'Yes', 'Single', 1, 'Master''s', 'Self-Employed', 402.25, 'Weekly', '2021-04-27 23:25:36', 0.13, 'Location A', 30, 97, 3.2, 414.53, 5, 416.4, 885.22, 2, 384, 90.53, 991.4, 786.11, 3.37, 88376, 'City A', 'State Y', 14, 'Yes', 'Medium', 98, 'Medium', 224),
(71, 70, 'Other', 'Low', 'Yes', 9, 'Yes', 'Divorced', 0, 'High School', 'Self-Employed', 461.58, 'Yearly', '2021-09-03 04:39:26', 0.16, 'Location A', 58, 82, 5.73, 170.94, 3, 60.89, 8398.68, 33, 130, 503.83, 365.71, 361.32, 3.87, 51383, 'City B', 'State X', 18, 'No', 'High', 71, 'Low', 39),
(72, 19, 'Male', 'High', 'Yes', 0, 'No', 'Married', 2, 'PhD', 'Retired', 142.44, 'Daily', '2021-06-01 13:33:46', 0.31, 'Location C', 4, 58, 3.7, 54.92, 2, 156.77, 8076.04, 42, 151, 653.5, 793.97, 49.6, 9.44, 64436, 'City D', 'State Y', 1, 'No', 'Medium', 60, 'High', 285),
(73, 37, 'Female', 'Low', 'No', 4, 'Yes', 'Single', 4, 'Bachelor''s', 'Retired', 470.47, 'Yearly', '2021-07-26 11:58:59', 0.34, 'Location A', 87, 93, 9.4, 386.44, 5, 570.38, 3604.71, 40, 310, 923.93, 962.81, 114.24, 9.77, 19184, 'City A', 'State Z', 6, 'No', 'Low', 71, 'Low', 186),
(74, 45, 'Other', 'Medium', 'Yes', 2, 'Yes', 'Single', 4, 'Master''s', 'Self-Employed', 199.54, 'Daily', '2021-10-05 19:13:53', 0.31, 'Location A', 48, 41, 3.46, 234.2, 9, 290.48, 1072.21, 33, 216, 97.6, 215.7, 922.89, 1.37, 14576, 'City C', 'State X', 18, 'Yes', 'Low', 64, 'High', 202),
(75, 64, 'Male', 'High', 'Yes', 3, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Retired', 96.89, 'Daily', '2021-02-13 00:29:05', 0.32, 'Location D', 74, 43, 6.84, 449.3, 8, 693.63, 3574.21, 43, 458, 253.67, 747.01, 325.05, 3.94, 72244, 'City C', 'State Y', 17, 'Yes', 'Low', 13, 'Low', 194),
(76, 77, 'Male', 'Low', 'Yes', 5, 'Yes', 'Divorced', 1, 'Bachelor''s', 'Retired', 464.58, 'Weekly', '2021-10-09 17:57:51', 0.1, 'Location D', 11, 91, 4.0, 377.48, 4, 301.83, 5243.37, 69, 110, 632.65, 153.98, 465.99, 8.29, 78941, 'City B', 'State Z', 2, 'No', 'Medium', 34, 'High', 28),
(77, 24, 'Other', 'High', 'No', 8, 'Yes', 'Single', 3, 'Bachelor''s', 'Retired', 82.73, 'Yearly', '2021-05-22 11:39:40', 0.38, 'Location C', 11, 46, 1.82, 104.47, 3, 11.81, 3047.47, 50, 161, 293.12, 834.96, 151.78, 0.29, 14018, 'City C', 'State X', 6, 'Yes', 'High', 77, 'High', 29),
(78, 61, 'Other', 'Medium', 'No', 0, 'Yes', 'Divorced', 4, 'Bachelor''s', 'Employed', 276.73, 'Daily', '2021-01-22 18:16:43', 0.16, 'Location B', 5, 78, 4.96, 473.39, 9, 762.56, 1612.8, 21, 208, 553.23, 168.73, 705.63, 4.4, 37334, 'City C', 'State X', 4, 'No', 'Low', 82, 'High', 167),
(79, 78, 'Female', 'High', 'No', 3, 'Yes', 'Divorced', 3, 'Master''s', 'Retired', 172.39, 'Yearly', '2021-02-04 12:28:36', 0.34, 'Location D', 33, 32, 7.12, 100.51, 0, 475.51, 7474.38, 56, 38, 550.81, 368.71, 757.45, 5.15, 24625, 'City D', 'State X', 13, 'Yes', 'High', 80, 'Medium', 82),
(80, 25, 'Other', 'High', 'No', 6, 'No', 'Divorced', 1, 'Bachelor''s', 'Retired', 184.88, 'Weekly', '2021-06-29 13:30:18', 0.43, 'Location A', 13, 36, 9.23, 493.69, 5, 309.59, 5801.79, 34, 424, 885.0, 444.38, 725.27, 5.99, 82567, 'City C', 'State Z', 10, 'No', 'Low', 36, 'Low', 354),
(81, 64, 'Other', 'High', 'No', 1, 'No', 'Married', 1, 'Bachelor''s', 'Self-Employed', 333.91, 'Weekly', '2021-12-09 02:07:05', 0.06, 'Location A', 45, 95, 6.22, 124.72, 7, 537.67, 8942.48, 32, 362, 542.18, 373.29, 60.66, 7.93, 16272, 'City B', 'State X', 17, 'Yes', 'Medium', 2, 'Low', 290),
(82, 52, 'Other', 'Medium', 'Yes', 4, 'No', 'Married', 2, 'Master''s', 'Self-Employed', 97.24, 'Yearly', '2021-06-05 17:53:59', 0.12, 'Location A', 79, 54, 7.35, 440.34, 2, 18.63, 5823.9, 85, 68, 10.82, 211.16, 728.77, 1.85, 23663, 'City B', 'State Y', 1, 'No', 'Low', 69, 'High', 45),
(83, 31, 'Female', 'High', 'Yes', 1, 'Yes', 'Married', 2, 'High School', 'Unemployed', 405.22, 'Daily', '2021-10-01 11:07:47', 0.41, 'Location C', 93, 99, 3.01, 455.47, 6, 790.01, 3963.3, 85, 221, 351.62, 325.65, 407.82, 7.46, 41100, 'City C', 'State Y', 18, 'No', 'Medium', 58, 'Medium', 162),
(84, 34, 'Male', 'Medium', 'Yes', 0, 'Yes', 'Divorced', 2, 'PhD', 'Retired', 445.33, 'Daily', '2021-07-14 17:19:59', 0.22, 'Location C', 48, 6, 9.21, 168.46, 7, 822.33, 8222.31, 16, 129, 629.88, 954.26, 129.99, 3.76, 47355, 'City A', 'State X', 9, 'Yes', 'Medium', 45, 'High', 246),
(85, 53, 'Other', 'Low', 'No', 6, 'Yes', 'Single', 0, 'PhD', 'Employed', 46.52, 'Yearly', '2021-06-20 06:04:02', 0.34, 'Location D', 45, 62, 2.3, 311.58, 9, 142.25, 6246.35, 41, 361, 497.56, 675.3, 271.65, 3.97, 86461, 'City B', 'State Z', 12, 'Yes', 'Low', 30, 'Low', 133),
(86, 67, 'Male', 'Low', 'No', 8, 'No', 'Married', 4, 'High School', 'Employed', 236.3, 'Yearly', '2021-05-15 12:04:08', 0.37, 'Location C', 96, 13, 2.3, 216.45, 2, 544.72, 3408.86, 30, 140, 446.4, 435.66, 989.05, 1.81, 94018, 'City B', 'State Z', 17, 'Yes', 'Medium', 89, 'High', 123),
(87, 57, 'Other', 'Medium', 'Yes', 4, 'Yes', 'Married', 3, 'Bachelor''s', 'Unemployed', 74.04, 'Daily', '2021-05-24 23:07:58', 0.41, 'Location D', 82, 35, 1.51, 380.17, 7, 65.06, 1606.21, 1, 51, 663.24, 541.91, 302.57, 5.03, 45889, 'City C', 'State Y', 16, 'No', 'Medium', 94, 'Low', 37),
(88, 21, 'Male', 'Low', 'Yes', 7, 'Yes', 'Single', 4, 'Bachelor''s', 'Self-Employed', 55.09, 'Weekly', '2021-04-15 00:53:06', 0.02, 'Location C', 58, 34, 8.28, 389.79, 6, 329.09, 8955.67, 12, 453, 850.42, 939.01, 448.77, 7.03, 61913, 'City A', 'State Y', 8, 'Yes', 'Low', 38, 'Medium', 35),
(89, 19, 'Female', 'High', 'Yes', 8, 'Yes', 'Single', 4, 'High School', 'Self-Employed', 370.98, 'Daily', '2021-08-14 03:51:00', 0.36, 'Location D', 8, 56, 7.08, 269.73, 9, 388.29, 5316.15, 33, 23, 392.83, 911.97, 757.75, 6.13, 30431, 'City C', 'State X', 1, 'No', 'Low', 33, 'High', 208),
(90, 79, 'Male', 'Low', 'No', 1, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Employed', 367.02, 'Monthly', '2021-12-14 06:31:04', 0.37, 'Location A', 67, 8, 6.41, 421.87, 8, 203.94, 988.43, 95, 441, 641.31, 442.01, 422.85, 9.28, 73620, 'City C', 'State Y', 14, 'Yes', 'High', 53, 'Medium', 308),
(91, 23, 'Female', 'High', 'Yes', 0, 'No', 'Single', 3, 'PhD', 'Employed', 288.56, 'Weekly', '2021-01-02 17:08:54', 0.13, 'Location C', 89, 41, 1.69, 443.7, 6, 725.87, 8509.58, 25, 137, 570.04, 945.92, 624.89, 9.99, 41040, 'City C', 'State Y', 12, 'No', 'Medium', 16, 'Low', 187),
(92, 71, 'Other', 'High', 'Yes', 9, 'Yes', 'Married', 4, 'Master''s', 'Employed', 92.3, 'Daily', '2021-11-14 01:19:16', 0.2, 'Location C', 26, 27, 5.49, 12.18, 5, 263.35, 1340.42, 98, 86, 601.94, 838.67, 229.8, 0.98, 56439, 'City D', 'State Z', 14, 'No', 'Medium', 49, 'Medium', 271),
(93, 59, 'Other', 'High', 'No', 2, 'Yes', 'Single', 4, 'High School', 'Self-Employed', 341.85, 'Monthly', '2021-10-24 00:48:02', 0.27, 'Location C', 78, 52, 5.97, 155.55, 7, 975.35, 725.25, 50, 23, 430.98, 606.65, 277.74, 4.18, 36460, 'City A', 'State Z', 11, 'No', 'Low', 94, 'Medium', 25),
(94, 21, 'Male', 'Medium', 'Yes', 2, 'No', 'Single', 4, 'Bachelor''s', 'Employed', 23.0, 'Daily', '2021-05-05 14:07:27', 0.19, 'Location C', 93, 97, 7.2, 98.67, 5, 161.17, 658.01, 18, 451, 919.56, 556.18, 914.67, 7.59, 98097, 'City C', 'State X', 5, 'Yes', 'High', 42, 'Medium', 344),
(95, 71, 'Female', 'High', 'Yes', 2, 'Yes', 'Single', 2, 'High School', 'Retired', 408.03, 'Daily', '2021-03-19 23:36:04', 0.1, 'Location A', 24, 2, 3.78, 50.83, 5, 995.3, 3570.18, 77, 445, 714.11, 497.85, 405.9, 3.45, 39789, 'City C', 'State X', 4, 'Yes', 'Medium', 9, 'Low', 128),
(96, 46, 'Other', 'High', 'No', 1, 'Yes', 'Married', 1, 'Bachelor''s', 'Unemployed', 465.92, 'Monthly', '2021-05-21 06:37:42', 0.39, 'Location B', 96, 63, 6.41, 91.86, 3, 212.35, 507.56, 59, 358, 159.95, 579.52, 85.4, 2.15, 95833, 'City B', 'State X', 6, 'Yes', 'High', 38, 'Low', 106),
(97, 35, 'Other', 'Low', 'Yes', 2, 'Yes', 'Divorced', 0, 'PhD', 'Unemployed', 241.06, 'Daily', '2021-07-11 23:27:24', 0.05, 'Location D', 88, 86, 3.27, 458.35, 7, 605.88, 8145.16, 85, 110, 773.35, 188.79, 671.4, 0.57, 92325, 'City A', 'State Y', 11, 'No', 'Medium', 54, 'Medium', 224),
(98, 43, 'Other', 'Medium', 'No', 4, 'No', 'Married', 1, 'Bachelor''s', 'Employed', 387.76, 'Yearly', '2021-08-28 22:44:17', 0.48, 'Location D', 80, 23, 2.0, 106.4, 6, 753.63, 4684.05, 97, 333, 943.21, 722.18, 364.49, 1.59, 76043, 'City A', 'State Y', 10, 'No', 'Medium', 54, 'Low', 84),
(99, 61, 'Male', 'Low', 'Yes', 9, 'No', 'Married', 1, 'Master''s', 'Self-Employed', 293.04, 'Weekly', '2021-02-27 09:31:34', 0.05, 'Location B', 55, 79, 3.81, 472.3, 7, 705.46, 8526.04, 93, 288, 71.79, 345.1, 24.0, 9.19, 34440, 'City B', 'State Z', 5, 'Yes', 'High', 17, 'Medium', 218),
(100, 51, 'Male', 'Low', 'Yes', 4, 'Yes', 'Married', 1, 'High School', 'Unemployed', 323.1, 'Weekly', '2021-12-02 07:30:26', 0.45, 'Location B', 57, 20, 2.9, 334.71, 6, 637.6, 7314.21, 65, 198, 736.78, 400.8, 778.55, 5.87, 40643, 'City A', 'State X', 13, 'No', 'Low', 81, 'Low', 55),
(101, 27, 'Female', 'Medium', 'Yes', 8, 'Yes', 'Single', 2, 'PhD', 'Unemployed', 72.19, 'Daily', '2021-05-20 06:48:00', 0.28, 'Location A', 16, 69, 3.15, 170.41, 2, 433.61, 5220.63, 44, 413, 129.77, 618.15, 67.95, 8.92, 25576, 'City A', 'State Y', 18, 'No', 'High', 63, 'High', 250),
(102, 79, 'Other', 'Medium', 'No', 1, 'No', 'Married', 2, 'PhD', 'Unemployed', 344.39, 'Weekly', '2021-09-10 15:04:19', 0.07, 'Location B', 18, 86, 7.79, 495.39, 1, 196.19, 5346.65, 57, 431, 724.87, 29.9, 234.18, 8.62, 82395, 'City A', 'State X', 3, 'Yes', 'Medium', 55, 'Medium', 26),
(103, 53, 'Male', 'High', 'Yes', 1, 'No', 'Divorced', 1, 'Bachelor''s', 'Retired', 304.19, 'Weekly', '2021-03-31 06:43:48', 0.19, 'Location C', 92, 48, 9.93, 123.69, 0, 758.92, 2641.15, 3, 273, 88.83, 737.59, 772.25, 1.7, 53988, 'City D', 'State Y', 17, 'Yes', 'Low', 6, 'Low', 152),
(104, 31, 'Other', 'High', 'No', 2, 'Yes', 'Married', 1, 'PhD', 'Employed', 91.87, 'Monthly', '2021-01-18 21:59:54', 0.12, 'Location A', 79, 6, 3.42, 85.13, 7, 697.98, 6897.4, 90, 104, 617.47, 822.19, 311.26, 8.89, 17557, 'City B', 'State Z', 19, 'Yes', 'Low', 79, 'Low', 307),
(105, 48, 'Other', 'Low', 'Yes', 6, 'No', 'Single', 2, 'Bachelor''s', 'Employed', 104.31, 'Weekly', '2021-08-27 19:07:34', 0.48, 'Location B', 61, 2, 6.68, 430.8, 2, 197.95, 1209.72, 25, 289, 860.92, 653.91, 883.63, 7.24, 40037, 'City A', 'State X', 0, 'No', 'Low', 29, 'Low', 37),
(106, 65, 'Female', 'High', 'Yes', 7, 'No', 'Single', 2, 'Bachelor''s', 'Self-Employed', 370.01, 'Daily', '2021-12-23 09:33:11', 0.13, 'Location D', 32, 33, 9.4, 180.49, 1, 387.66, 636.84, 35, 394, 575.9, 362.26, 660.04, 2.84, 54445, 'City D', 'State X', 11, 'Yes', 'High', 78, 'Low', 77),
(107, 32, 'Other', 'Low', 'No', 1, 'Yes', 'Married', 0, 'Master''s', 'Self-Employed', 427.68, 'Daily', '2021-03-05 15:20:07', 0.01, 'Location A', 12, 5, 6.52, 243.63, 4, 120.95, 6155.07, 17, 441, 556.7, 173.05, 281.61, 4.6, 41707, 'City C', 'State Z', 8, 'No', 'Medium', 63, 'High', 25),
(108, 25, 'Male', 'Low', 'Yes', 8, 'No', 'Married', 1, 'Bachelor''s', 'Employed', 47.73, 'Daily', '2021-02-08 07:40:26', 0.48, 'Location D', 27, 29, 7.21, 312.06, 0, 757.69, 6153.09, 57, 306, 848.3, 454.06, 619.46, 1.02, 59599, 'City B', 'State Y', 5, 'No', 'Medium', 97, 'High', 5),
(109, 31, 'Other', 'High', 'No', 0, 'Yes', 'Married', 3, 'Bachelor''s', 'Employed', 374.45, 'Weekly', '2021-01-03 21:27:40', 0.49, 'Location A', 55, 20, 6.97, 459.13, 8, 195.16, 5661.27, 69, 420, 129.45, 136.63, 97.31, 6.02, 57747, 'City B', 'State Y', 15, 'No', 'Medium', 61, 'Low', 141),
(110, 40, 'Female', 'Low', 'No', 4, 'Yes', 'Divorced', 1, 'High School', 'Retired', 204.44, 'Monthly', '2021-01-04 12:29:52', 0.3, 'Location D', 41, 43, 2.93, 30.8, 8, 798.11, 4805.93, 98, 28, 925.99, 792.93, 126.7, 8.11, 86630, 'City C', 'State X', 8, 'Yes', 'Medium', 3, 'High', 323),
(111, 77, 'Male', 'Low', 'No', 5, 'Yes', 'Divorced', 1, 'PhD', 'Unemployed', 372.06, 'Yearly', '2021-02-07 20:52:27', 0.21, 'Location A', 6, 96, 3.8, 228.68, 8, 512.33, 5237.66, 14, 62, 863.06, 82.34, 17.91, 9.99, 72249, 'City A', 'State X', 3, 'No', 'Low', 98, 'Low', 192),
(112, 74, 'Female', 'Medium', 'No', 8, 'Yes', 'Single', 1, 'Bachelor''s', 'Unemployed', 124.73, 'Daily', '2021-05-14 21:31:34', 0.21, 'Location B', 48, 41, 4.87, 22.81, 1, 307.87, 4604.31, 42, 6, 201.97, 761.45, 729.74, 5.86, 84392, 'City C', 'State X', 11, 'No', 'High', 79, 'Medium', 355),
(113, 79, 'Male', 'Low', 'No', 8, 'No', 'Single', 0, 'Bachelor''s', 'Self-Employed', 212.24, 'Monthly', '2021-11-07 18:07:57', 0.08, 'Location D', 67, 74, 5.33, 311.97, 7, 919.43, 7110.64, 48, 451, 236.95, 621.96, 967.07, 0.57, 39294, 'City A', 'State Y', 18, 'Yes', 'Medium', 80, 'Medium', 90),
(114, 57, 'Other', 'High', 'No', 4, 'Yes', 'Divorced', 0, 'Bachelor''s', 'Retired', 254.34, 'Daily', '2021-08-15 20:56:56', 0.09, 'Location D', 59, 2, 7.94, 65.54, 6, 576.69, 1243.18, 69, 43, 965.99, 353.58, 86.9, 5.44, 90808, 'City D', 'State X', 4, 'No', 'High', 15, 'Low', 205),
(115, 38, 'Other', 'Medium', 'Yes', 0, 'No', 'Married', 1, 'Bachelor''s', 'Employed', 129.88, 'Weekly', '2021-08-29 04:23:32', 0.08, 'Location C', 9, 72, 4.94, 161.25, 9, 342.56, 7283.92, 27, 211, 63.41, 890.47, 929.77, 3.55, 46654, 'City A', 'State Z', 11, 'Yes', 'Medium', 34, 'High', 241),
(116, 33, 'Female', 'Low', 'No', 7, 'No', 'Married', 2, 'High School', 'Employed', 180.34, 'Monthly', '2021-06-16 05:37:36', 0.19, 'Location A', 2, 41, 7.19, 267.38, 9, 828.47, 1721.44, 77, 23, 192.73, 65.38, 304.94, 6.14, 90881, 'City B', 'State Z', 11, 'No', 'High', 69, 'Low', 182),
(117, 62, 'Other', 'High', 'Yes', 0, 'Yes', 'Single', 4, 'Master''s', 'Employed', 16.79, 'Monthly', '2021-11-05 21:49:40', 0.35, 'Location B', 22, 6, 7.5, 473.89, 7, 674.84, 174.13, 80, 391, 352.14, 963.74, 310.08, 3.43, 51370, 'City C', 'State Z', 11, 'Yes', 'Low', 11, 'High', 276),
(118, 35, 'Male', 'Medium', 'Yes', 0, 'Yes', 'Single', 0, 'Master''s', 'Unemployed', 101.29, 'Monthly', '2021-03-14 12:06:22', 0.28, 'Location B', 2, 5, 1.22, 256.83, 0, 151.99, 4229.67, 37, 289, 101.26, 278.8, 909.9, 7.5, 76247, 'City C', 'State Y', 1, 'Yes', 'Medium', 13, 'Medium', 116),
(119, 64, 'Other', 'Medium', 'Yes', 2, 'No', 'Married', 2, 'High School', 'Employed', 434.91, 'Yearly', '2021-01-30 07:03:38', 0.11, 'Location C', 69, 13, 4.21, 374.98, 1, 880.66, 3894.32, 38, 333, 472.79, 191.1, 496.81, 0.47, 37177, 'City D', 'State Y', 6, 'Yes', 'High', 45, 'Medium', 267),
(120, 70, 'Male', 'Medium', 'Yes', 6, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Employed', 275.99, 'Monthly', '2021-02-13 08:02:41', 0.41, 'Location A', 55, 70, 9.13, 284.12, 7, 143.68, 7388.3, 81, 38, 842.43, 35.31, 389.3, 4.87, 69001, 'City B', 'State X', 1, 'No', 'Medium', 10, 'High', 339),
(121, 41, 'Other', 'High', 'No', 0, 'No', 'Single', 2, 'Bachelor''s', 'Unemployed', 225.58, 'Daily', '2021-08-26 22:21:00', 0.2, 'Location B', 29, 23, 5.62, 79.04, 1, 609.16, 4997.96, 86, 159, 790.88, 17.99, 983.73, 3.21, 23240, 'City D', 'State X', 16, 'No', 'Low', 99, 'Low', 84),
(122, 43, 'Female', 'Medium', 'No', 4, 'Yes', 'Divorced', 4, 'High School', 'Employed', 336.88, 'Weekly', '2021-09-30 19:05:12', 0.5, 'Location D', 28, 40, 3.8, 410.01, 9, 308.62, 9705.93, 63, 12, 374.87, 673.08, 258.98, 5.03, 97988, 'City C', 'State Z', 7, 'No', 'Medium', 90, 'Low', 6),
(123, 42, 'Male', 'High', 'Yes', 7, 'Yes', 'Single', 1, 'High School', 'Employed', 165.95, 'Weekly', '2021-01-15 16:44:35', 0.4, 'Location A', 43, 3, 8.21, 142.25, 9, 968.85, 2626.98, 60, 227, 76.28, 148.85, 814.59, 6.2, 55966, 'City B', 'State Y', 12, 'No', 'Low', 35, 'Low', 15),
(124, 77, 'Male', 'Low', 'No', 5, 'No', 'Married', 2, 'Master''s', 'Employed', 221.89, 'Monthly', '2021-08-03 03:14:26', 0.03, 'Location D', 19, 86, 4.63, 415.94, 3, 689.52, 360.57, 54, 476, 653.37, 588.08, 156.22, 5.68, 80279, 'City C', 'State Z', 12, 'Yes', 'Medium', 90, 'Medium', 159),
(125, 77, 'Other', 'Low', 'Yes', 5, 'No', 'Married', 2, 'High School', 'Employed', 337.99, 'Monthly', '2021-12-13 05:28:39', 0.15, 'Location C', 59, 90, 8.3, 458.78, 6, 834.84, 2062.32, 7, 354, 435.64, 601.37, 680.03, 3.07, 61138, 'City A', 'State X', 6, 'No', 'Medium', 21, 'Low', 349),
(126, 77, 'Other', 'High', 'No', 8, 'No', 'Married', 0, 'Master''s', 'Retired', 467.85, 'Weekly', '2021-09-05 12:08:26', 0.34, 'Location A', 92, 42, 4.93, 147.66, 0, 435.26, 6712.84, 9, 482, 618.32, 288.67, 889.26, 3.95, 66719, 'City A', 'State X', 12, 'No', 'Low', 88, 'Low', 168),
(127, 62, 'Male', 'Low', 'No', 3, 'No', 'Divorced', 3, 'High School', 'Retired', 51.27, 'Daily', '2021-11-05 01:19:51', 0.17, 'Location B', 58, 39, 2.09, 232.54, 7, 914.31, 8498.19, 77, 498, 21.74, 784.92, 40.56, 3.19, 15736, 'City D', 'State Z', 8, 'Yes', 'Medium', 33, 'Medium', 228),
(128, 58, 'Male', 'Low', 'Yes', 8, 'No', 'Single', 4, 'Bachelor''s', 'Employed', 497.0, 'Monthly', '2021-05-27 23:54:31', 0.07, 'Location A', 51, 43, 5.79, 443.52, 4, 470.67, 7941.47, 6, 27, 468.33, 734.23, 944.65, 8.78, 95408, 'City D', 'State Y', 9, 'Yes', 'Medium', 36, 'High', 306),
(129, 46, 'Female', 'High', 'Yes', 9, 'No', 'Married', 2, 'Bachelor''s', 'Unemployed', 223.03, 'Yearly', '2021-02-26 16:22:27', 0.36, 'Location A', 66, 46, 1.15, 365.9, 2, 63.88, 3875.14, 68, 481, 772.09, 474.49, 716.44, 2.32, 35890, 'City A', 'State Y', 6, 'Yes', 'Medium', 77, 'High', 131),
(130, 32, 'Male', 'Low', 'No', 5, 'No', 'Single', 3, 'Master''s', 'Retired', 462.51, 'Daily', '2021-03-09 18:43:51', 0.0, 'Location B', 53, 92, 5.68, 66.68, 2, 130.09, 149.47, 37, 101, 143.16, 676.38, 224.27, 9.74, 19124, 'City B', 'State X', 12, 'Yes', 'Medium', 72, 'High', 60),
(131, 62, 'Other', 'High', 'Yes', 2, 'No', 'Single', 2, 'Master''s', 'Unemployed', 498.54, 'Yearly', '2021-02-07 03:42:53', 0.19, 'Location D', 27, 30, 2.57, 468.85, 9, 137.23, 9076.38, 94, 339, 632.1, 178.01, 543.87, 7.57, 49009, 'City A', 'State Z', 8, 'Yes', 'Low', 17, 'High', 178),
(132, 18, 'Female', 'Medium', 'No', 8, 'Yes', 'Married', 3, 'Master''s', 'Self-Employed', 172.31, 'Yearly', '2021-06-08 12:40:39', 0.0, 'Location C', 85, 78, 6.07, 367.16, 7, 551.31, 2443.46, 76, 43, 477.95, 729.62, 898.39, 5.58, 52282, 'City C', 'State X', 17, 'No', 'Low', 1, 'High', 202),
(133, 42, 'Male', 'Low', 'Yes', 8, 'No', 'Single', 1, 'PhD', 'Employed', 150.12, 'Monthly', '2021-10-27 01:27:24', 0.21, 'Location C', 42, 82, 2.87, 119.74, 3, 479.58, 8586.01, 36, 166, 327.06, 414.05, 693.9, 9.27, 54241, 'City A', 'State X', 11, 'No', 'Medium', 18, 'Medium', 28),
(134, 24, 'Female', 'Low', 'Yes', 7, 'Yes', 'Married', 0, 'High School', 'Employed', 449.78, 'Weekly', '2021-07-24 13:45:38', 0.15, 'Location D', 15, 19, 3.86, 35.9, 5, 721.8, 2013.73, 69, 82, 197.21, 597.71, 26.77, 9.71, 32155, 'City A', 'State Y', 0, 'Yes', 'Low', 73, 'High', 342),
(135, 26, 'Male', 'High', 'Yes', 3, 'Yes', 'Divorced', 4, 'High School', 'Unemployed', 227.3, 'Weekly', '2021-03-30 12:25:35', 0.12, 'Location A', 23, 56, 6.54, 292.14, 9, 425.25, 612.5, 2, 161, 900.19, 911.85, 420.62, 2.23, 85307, 'City B', 'State X', 3, 'No', 'Medium', 63, 'Medium', 80),
(136, 41, 'Male', 'Low', 'No', 0, 'Yes', 'Single', 2, 'Master''s', 'Retired', 78.82, 'Weekly', '2021-06-06 20:22:34', 0.06, 'Location C', 12, 22, 9.2, 143.37, 9, 27.87, 1385.39, 46, 63, 864.15, 42.12, 920.53, 3.1, 28201, 'City A', 'State X', 12, 'No', 'Medium', 55, 'Low', 217),
(137, 18, 'Female', 'Low', 'No', 5, 'Yes', 'Married', 2, 'Master''s', 'Self-Employed', 31.24, 'Yearly', '2021-04-04 23:17:19', 0.34, 'Location A', 47, 56, 5.74, 204.14, 9, 21.84, 8410.8, 43, 46, 847.87, 613.43, 718.02, 5.33, 95389, 'City B', 'State X', 19, 'Yes', 'Low', 95, 'Medium', 343),
(138, 61, 'Female', 'High', 'Yes', 6, 'Yes', 'Divorced', 1, 'PhD', 'Retired', 264.93, 'Monthly', '2021-09-28 17:43:17', 0.01, 'Location A', 83, 50, 4.38, 464.73, 5, 959.31, 3108.89, 99, 435, 117.33, 696.32, 387.7, 9.68, 49849, 'City B', 'State Z', 11, 'Yes', 'Low', 17, 'Medium', 43),
(139, 25, 'Male', 'Medium', 'No', 1, 'No', 'Single', 3, 'PhD', 'Unemployed', 359.19, 'Daily', '2021-08-17 22:36:33', 0.23, 'Location D', 79, 37, 1.9, 315.54, 4, 845.64, 1296.73, 56, 152, 578.76, 164.08, 826.6, 9.01, 29639, 'City C', 'State Z', 8, 'Yes', 'Low', 28, 'High', 171),
(140, 41, 'Other', 'Low', 'No', 4, 'Yes', 'Single', 0, 'Master''s', 'Self-Employed', 202.09, 'Yearly', '2021-04-07 23:38:57', 0.03, 'Location D', 56, 96, 3.68, 135.26, 2, 581.33, 8677.05, 45, 245, 394.65, 785.46, 179.2, 6.06, 35497, 'City B', 'State X', 4, 'Yes', 'High', 54, 'High', 203),
(141, 28, 'Male', 'Low', 'No', 3, 'No', 'Single', 0, 'PhD', 'Unemployed', 22.85, 'Daily', '2021-02-17 17:47:25', 0.33, 'Location C', 68, 84, 4.26, 121.5, 3, 196.81, 5471.47, 86, 46, 915.22, 961.48, 321.3, 9.89, 31564, 'City D', 'State Z', 7, 'No', 'Medium', 67, 'High', 344),
(142, 68, 'Female', 'Medium', 'No', 0, 'No', 'Divorced', 4, 'PhD', 'Retired', 221.23, 'Weekly', '2021-10-28 14:48:44', 0.01, 'Location C', 17, 38, 4.36, 447.76, 8, 577.86, 3905.72, 55, 352, 19.62, 335.74, 17.66, 0.33, 80810, 'City A', 'State Y', 1, 'No', 'High', 41, 'Medium', 204),
(143, 34, 'Other', 'Low', 'Yes', 0, 'Yes', 'Married', 1, 'Master''s', 'Self-Employed', 43.86, 'Weekly', '2021-01-14 04:58:09', 0.47, 'Location B', 46, 99, 1.17, 186.33, 5, 962.72, 7071.93, 40, 345, 682.88, 272.76, 425.63, 5.29, 45173, 'City C', 'State X', 12, 'Yes', 'Medium', 45, 'Low', 347),
(144, 25, 'Other', 'High', 'Yes', 8, 'No', 'Married', 3, 'Master''s', 'Self-Employed', 205.92, 'Yearly', '2021-07-20 06:36:21', 0.36, 'Location C', 15, 39, 3.8, 10.31, 4, 21.41, 9621.38, 48, 16, 834.35, 602.07, 782.51, 9.67, 65308, 'City A', 'State X', 3, 'Yes', 'Medium', 73, 'Medium', 169),
(145, 52, 'Other', 'High', 'No', 7, 'No', 'Married', 0, 'PhD', 'Self-Employed', 10.07, 'Weekly', '2021-12-06 10:52:04', 0.37, 'Location B', 45, 73, 6.07, 151.33, 0, 928.25, 4172.37, 35, 201, 267.44, 656.98, 289.06, 3.97, 44578, 'City C', 'State Z', 11, 'No', 'Low', 12, 'High', 344),
(146, 52, 'Male', 'Low', 'No', 2, 'No', 'Married', 3, 'PhD', 'Unemployed', 407.54, 'Monthly', '2021-02-17 02:49:39', 0.07, 'Location A', 48, 24, 2.18, 359.12, 6, 877.23, 9067.69, 97, 77, 543.61, 674.86, 482.31, 3.86, 54359, 'City A', 'State X', 2, 'Yes', 'Low', 88, 'High', 238),
(147, 50, 'Female', 'Medium', 'No', 0, 'Yes', 'Married', 2, 'Bachelor''s', 'Self-Employed', 123.93, 'Daily', '2021-07-31 18:55:19', 0.08, 'Location C', 15, 34, 1.19, 396.77, 8, 535.81, 3110.05, 13, 476, 128.13, 64.31, 64.01, 3.47, 67790, 'City A', 'State X', 7, 'No', 'High', 41, 'High', 350),
(148, 76, 'Other', 'High', 'No', 8, 'Yes', 'Married', 1, 'Master''s', 'Unemployed', 466.23, 'Weekly', '2021-07-03 19:50:22', 0.1, 'Location C', 91, 78, 6.54, 47.95, 0, 252.95, 6876.95, 10, 63, 233.88, 107.87, 230.26, 1.57, 94201, 'City B', 'State X', 7, 'Yes', 'Medium', 13, 'Medium', 61),
(149, 22, 'Male', 'Low', 'No', 2, 'No', 'Married', 1, 'Master''s', 'Self-Employed', 463.92, 'Monthly', '2021-10-03 11:14:12', 0.47, 'Location B', 32, 43, 9.65, 416.19, 1, 605.9, 9505.89, 38, 372, 108.01, 50.96, 407.67, 6.06, 52494, 'City A', 'State X', 5, 'Yes', 'Medium', 94, 'Low', 83);

-- products: all attributes that depend solely on product_id
CREATE TABLE products (
    product_id               INT PRIMARY KEY,
    product_name             VARCHAR(30),
    product_brand            VARCHAR(30),
    product_category         VARCHAR(30),
    product_rating           DECIMAL(3,1),
    product_review_count     INT,
    product_stock            INT,
    product_return_rate      DECIMAL(5,2),
    product_size             VARCHAR(20),
    product_weight           DECIMAL(10,2),
    product_color            VARCHAR(30),
    product_material         VARCHAR(30),
    product_manufacture_date DATETIME,
    product_expiry_date      DATETIME,
    product_shelf_life       INT,
    unit_price               DECIMAL(10,2)
);

INSERT INTO products (product_id, product_name, product_brand, product_category, product_rating, product_review_count, product_stock, product_return_rate, product_size, product_weight, product_color, product_material, product_manufacture_date, product_expiry_date, product_shelf_life, unit_price) VALUES
(1480, 'Product D', 'Brand Y', 'Electronics', 2.5, 560, 48, 0.4, 'Small', 4.61, 'Red', 'Metal', '2019-08-04 01:47:01', '2022-05-28 14:54:02', 250, 49.72),
(1597, 'Product C', 'Brand X', 'Groceries', 4.7, 413, 80, 0.3, 'Medium', 0.84, 'Blue', 'Metal', '2019-10-23 19:59:17', '2022-12-19 08:04:41', 180, 817.76),
(5142, 'Product B', 'Brand X', 'Toys', 4.6, 312, 14, 0.08, 'Medium', 0.23, 'Green', 'Plastic', '2018-05-12 08:00:29', '2023-02-01 12:15:07', 131, 270.3),
(8447, 'Product A', 'Brand Z', 'Toys', 1.1, 110, 69, 0.09, 'Large', 4.37, 'Blue', 'Wood', '2019-11-15 16:17:29', '2023-02-05 11:46:57', 16, 547.84),
(6025, 'Product C', 'Brand X', 'Clothing', 3.8, 172, 25, 0.39, 'Small', 1.68, 'Red', 'Metal', '2019-08-27 02:58:19', '2023-10-05 08:13:07', 57, 785.29),
(1883, 'Product A', 'Brand Y', 'Clothing', 3.3, 678, 74, 0.38, 'Large', 0.26, 'Green', 'Glass', '2019-02-09 22:23:36', '2022-10-31 01:48:25', 89, 751.17),
(7781, 'Product D', 'Brand Y', 'Toys', 2.4, 434, 20, 0.09, 'Medium', 9.12, 'White', 'Plastic', '2018-12-14 12:35:24', '2023-11-04 17:03:25', 316, 340.07),
(8642, 'Product B', 'Brand Y', 'Groceries', 2.4, 868, 60, 0.26, 'Medium', 0.58, 'Blue', 'Wood', '2018-01-06 22:13:14', '2022-01-24 05:50:56', 360, 17.7),
(7193, 'Product B', 'Brand Z', 'Groceries', 4.4, 392, 45, 0.28, 'Medium', 6.52, 'Blue', 'Wood', '2018-12-25 09:49:50', '2022-10-04 03:00:26', 77, 458.85),
(7739, 'Product A', 'Brand X', 'Clothing', 3.6, 356, 61, 0.03, 'Large', 8.38, 'Red', 'Plastic', '2018-02-27 19:00:28', '2022-02-20 12:19:26', 10, 612.28),
(1804, 'Product B', 'Brand Y', 'Furniture', 3.8, 303, 22, 0.44, 'Small', 8.99, 'Green', 'Plastic', '2018-08-09 08:43:14', '2022-03-12 11:30:26', 359, 192.98),
(6986, 'Product B', 'Brand X', 'Electronics', 1.4, 88, 15, 0.3, 'Medium', 3.07, 'Blue', 'Glass', '2019-12-02 11:35:43', '2022-12-11 20:03:58', 70, 875.65),
(568, 'Product C', 'Brand Y', 'Clothing', 4.2, 141, 47, 0.36, 'Large', 7.57, 'Black', 'Plastic', '2019-07-24 18:30:24', '2023-10-31 08:14:56', 319, 671.26),
(1376, 'Product B', 'Brand X', 'Clothing', 3.8, 501, 40, 0.11, 'Medium', 0.91, 'Black', 'Glass', '2018-06-02 00:12:15', '2022-10-24 23:49:44', 234, 81.02),
(7339, 'Product A', 'Brand Z', 'Groceries', 2.8, 981, 49, 0.18, 'Large', 0.88, 'Green', 'Plastic', '2018-03-31 01:41:59', '2022-05-10 12:47:26', 307, 815.2),
(1149, 'Product D', 'Brand Y', 'Clothing', 1.6, 704, 43, 0.05, 'Medium', 1.49, 'Red', 'Glass', '2018-06-19 14:24:53', '2022-02-12 12:43:22', 133, 87.71),
(3009, 'Product C', 'Brand Z', 'Groceries', 1.6, 939, 28, 0.23, 'Small', 0.76, 'Blue', 'Wood', '2019-12-20 23:34:21', '2023-03-19 12:07:32', 120, 390.82),
(7414, 'Product C', 'Brand Y', 'Groceries', 3.5, 327, 6, 0.11, 'Small', 4.4, 'Blue', 'Wood', '2019-09-07 19:12:06', '2023-12-08 00:14:04', 330, 241.98),
(5266, 'Product B', 'Brand Y', 'Toys', 3.1, 705, 79, 0.03, 'Large', 2.22, 'Blue', 'Plastic', '2018-08-12 00:04:32', '2023-10-31 23:17:59', 350, 182.88),
(3281, 'Product B', 'Brand Z', 'Furniture', 2.5, 933, 56, 0.34, 'Large', 4.64, 'Blue', 'Metal', '2019-05-06 15:48:59', '2023-07-07 02:17:40', 349, 417.57),
(2012, 'Product C', 'Brand Y', 'Furniture', 1.9, 78, 90, 0.38, 'Large', 8.13, 'Blue', 'Metal', '2019-11-06 23:13:17', '2022-10-20 15:44:46', 54, 422.93),
(668, 'Product C', 'Brand X', 'Clothing', 2.7, 704, 67, 0.3, 'Large', 4.37, 'White', 'Wood', '2018-02-26 11:46:49', '2022-07-15 00:30:04', 218, 542.14),
(8715, 'Product C', 'Brand X', 'Toys', 4.9, 48, 10, 0.33, 'Small', 2.68, 'Green', 'Plastic', '2018-07-29 16:14:37', '2023-07-14 05:35:27', 150, 512.97),
(3445, 'Product A', 'Brand Y', 'Furniture', 2.4, 585, 17, 0.43, 'Medium', 2.81, 'Black', 'Glass', '2018-08-05 17:57:25', '2022-07-26 17:22:44', 140, 211.15),
(3311, 'Product A', 'Brand X', 'Electronics', 4.1, 884, 80, 0.47, 'Medium', 7.43, 'White', 'Glass', '2019-03-20 21:07:59', '2022-07-30 21:11:18', 345, 951.92),
(414, 'Product C', 'Brand Z', 'Toys', 3.0, 32, 66, 0.43, 'Medium', 0.88, 'Black', 'Plastic', '2018-10-03 19:03:23', '2022-06-09 13:43:36', 18, 687.35),
(5367, 'Product A', 'Brand Y', 'Electronics', 4.9, 329, 26, 0.08, 'Large', 1.63, 'Red', 'Wood', '2018-11-04 09:09:44', '2023-03-01 18:35:45', 276, 825.54),
(2614, 'Product C', 'Brand Y', 'Groceries', 4.4, 351, 93, 0.29, 'Small', 7.76, 'Blue', 'Metal', '2019-06-30 04:56:40', '2022-04-09 02:59:43', 280, 446.15),
(4642, 'Product C', 'Brand Y', 'Clothing', 2.9, 992, 81, 0.17, 'Large', 6.75, 'Black', 'Glass', '2018-05-27 19:33:06', '2023-05-16 01:43:05', 148, 833.11),
(3121, 'Product A', 'Brand X', 'Toys', 4.2, 486, 53, 0.48, 'Medium', 3.39, 'Green', 'Wood', '2018-05-24 10:35:11', '2023-01-22 09:39:31', 293, 101.91),
(2843, 'Product D', 'Brand X', 'Toys', 4.5, 312, 45, 0.03, 'Large', 5.97, 'Green', 'Wood', '2018-12-20 18:32:16', '2023-12-19 17:14:59', 157, 338.22),
(3338, 'Product A', 'Brand Y', 'Electronics', 1.4, 385, 84, 0.06, 'Large', 4.75, 'White', 'Glass', '2019-03-26 14:34:28', '2022-05-07 17:07:47', 265, 15.89),
(4854, 'Product D', 'Brand Y', 'Groceries', 4.3, 838, 13, 0.3, 'Medium', 9.59, 'Green', 'Plastic', '2019-09-13 07:55:07', '2023-03-11 19:06:32', 252, 134.44),
(8507, 'Product A', 'Brand X', 'Furniture', 1.0, 330, 2, 0.22, 'Medium', 6.75, 'Green', 'Plastic', '2019-09-19 10:14:11', '2022-12-02 10:27:26', 28, 728.02),
(1067, 'Product A', 'Brand X', 'Electronics', 3.5, 354, 72, 0.34, 'Medium', 8.85, 'Red', 'Plastic', '2018-01-07 03:47:49', '2023-05-29 07:17:37', 30, 129.03),
(8037, 'Product B', 'Brand X', 'Furniture', 3.1, 913, 43, 0.39, 'Medium', 0.99, 'Green', 'Metal', '2018-07-11 19:10:01', '2022-03-11 22:32:34', 23, 422.37),
(3340, 'Product D', 'Brand X', 'Groceries', 4.5, 31, 48, 0.35, 'Medium', 4.81, 'Red', 'Wood', '2018-02-27 15:56:22', '2022-02-03 04:00:14', 25, 113.69),
(4404, 'Product B', 'Brand Z', 'Electronics', 1.5, 528, 4, 0.25, 'Medium', 6.79, 'Red', 'Plastic', '2019-02-20 17:40:52', '2023-09-07 20:22:20', 121, 821.95),
(8280, 'Product D', 'Brand X', 'Electronics', 3.2, 133, 48, 0.34, 'Large', 2.86, 'Red', 'Wood', '2018-07-03 20:43:56', '2022-11-02 11:57:01', 209, 685.73),
(7704, 'Product C', 'Brand Z', 'Clothing', 4.7, 595, 99, 0.06, 'Small', 6.88, 'Blue', 'Wood', '2019-01-06 00:16:51', '2022-10-08 16:08:43', 84, 597.0),
(8199, 'Product D', 'Brand X', 'Electronics', 3.2, 690, 6, 0.17, 'Large', 2.79, 'Red', 'Metal', '2018-06-29 03:11:43', '2023-10-12 10:23:19', 323, 172.07),
(1992, 'Product A', 'Brand X', 'Groceries', 4.3, 932, 77, 0.08, 'Small', 7.53, 'Black', 'Metal', '2019-01-11 20:28:46', '2023-04-16 07:13:00', 364, 632.41),
(2761, 'Product A', 'Brand Y', 'Furniture', 4.5, 960, 64, 0.41, 'Large', 8.51, 'White', 'Wood', '2019-10-14 21:37:20', '2023-08-22 06:59:56', 30, 52.47),
(2771, 'Product C', 'Brand Y', 'Furniture', 4.8, 147, 9, 0.16, 'Large', 8.77, 'Blue', 'Metal', '2019-10-09 07:39:21', '2022-05-31 12:52:43', 99, 175.74),
(9134, 'Product B', 'Brand Y', 'Electronics', 4.6, 314, 68, 0.45, 'Medium', 2.46, 'Red', 'Metal', '2019-04-22 06:09:12', '2022-03-29 01:19:13', 171, 67.87),
(9560, 'Product D', 'Brand X', 'Clothing', 1.2, 626, 6, 0.28, 'Small', 0.53, 'Green', 'Glass', '2018-05-28 06:29:21', '2023-01-18 19:48:23', 189, 377.62),
(8917, 'Product D', 'Brand Y', 'Furniture', 1.3, 412, 34, 0.04, 'Small', 1.52, 'Blue', 'Metal', '2019-10-23 12:53:32', '2022-04-24 01:46:09', 142, 797.62),
(8087, 'Product B', 'Brand Z', 'Groceries', 1.5, 928, 95, 0.38, 'Small', 4.46, 'Black', 'Glass', '2019-12-24 23:09:39', '2023-03-21 03:35:15', 234, 719.79),
(6803, 'Product B', 'Brand Z', 'Groceries', 3.5, 101, 17, 0.06, 'Small', 1.18, 'White', 'Wood', '2018-09-20 04:21:49', '2022-08-22 01:19:22', 211, 807.22),
(7111, 'Product A', 'Brand Z', 'Toys', 1.9, 187, 69, 0.1, 'Medium', 2.08, 'Blue', 'Metal', '2018-04-16 01:08:44', '2023-05-11 01:01:12', 180, 810.19),
(3603, 'Product D', 'Brand Y', 'Toys', 4.0, 37, 12, 0.22, 'Medium', 7.22, 'Green', 'Glass', '2019-01-11 22:49:41', '2022-03-08 15:45:10', 274, 646.55),
(8618, 'Product C', 'Brand X', 'Electronics', 1.7, 823, 59, 0.2, 'Large', 7.19, 'Red', 'Wood', '2018-11-06 04:59:01', '2022-02-08 23:58:49', 63, 422.91),
(8973, 'Product B', 'Brand Y', 'Furniture', 4.6, 123, 70, 0.32, 'Small', 0.8, 'Blue', 'Metal', '2018-12-22 07:01:16', '2022-07-09 03:15:11', 35, 850.68),
(2834, 'Product D', 'Brand Y', 'Clothing', 1.6, 77, 38, 0.26, 'Small', 4.7, 'Red', 'Wood', '2018-08-09 05:00:39', '2023-09-27 13:13:43', 334, 561.83),
(6664, 'Product D', 'Brand X', 'Clothing', 2.4, 639, 98, 0.15, 'Medium', 8.07, 'White', 'Wood', '2019-04-20 11:06:10', '2022-05-03 00:18:00', 99, 226.54),
(1095, 'Product A', 'Brand X', 'Toys', 2.5, 909, 18, 0.06, 'Large', 2.99, 'Black', 'Wood', '2019-04-10 15:46:37', '2023-06-12 02:28:32', 112, 528.3),
(4573, 'Product D', 'Brand Y', 'Electronics', 3.3, 592, 88, 0.21, 'Large', 1.0, 'Black', 'Glass', '2018-10-02 12:17:59', '2023-11-26 10:51:52', 216, 520.44),
(4078, 'Product C', 'Brand Y', 'Furniture', 1.3, 187, 24, 0.28, 'Small', 3.86, 'Green', 'Metal', '2018-10-11 23:29:13', '2023-08-01 14:41:53', 9, 293.39),
(6108, 'Product A', 'Brand Z', 'Groceries', 3.3, 395, 42, 0.42, 'Medium', 1.03, 'Red', 'Glass', '2019-08-21 09:37:26', '2022-01-27 16:11:06', 35, 376.96),
(83, 'Product D', 'Brand Y', 'Clothing', 5.0, 768, 1, 0.03, 'Large', 3.73, 'White', 'Glass', '2019-11-27 05:03:40', '2022-05-18 21:30:59', 196, 399.04),
(9609, 'Product D', 'Brand X', 'Toys', 2.3, 195, 74, 0.4, 'Large', 4.66, 'Red', 'Plastic', '2018-07-28 04:44:14', '2022-08-23 06:46:35', 6, 328.0),
(3188, 'Product C', 'Brand X', 'Toys', 1.6, 490, 78, 0.46, 'Medium', 2.43, 'Red', 'Plastic', '2018-04-16 09:00:38', '2022-02-17 22:29:44', 224, 190.8),
(7581, 'Product B', 'Brand Y', 'Groceries', 1.2, 753, 54, 0.05, 'Small', 9.17, 'Red', 'Glass', '2019-01-27 22:26:05', '2022-09-25 06:10:07', 233, 656.4),
(921, 'Product A', 'Brand X', 'Clothing', 4.5, 196, 4, 0.05, 'Small', 5.66, 'White', 'Glass', '2019-10-24 08:21:43', '2023-03-12 10:01:43', 276, 796.37),
(7151, 'Product A', 'Brand Y', 'Groceries', 1.0, 673, 14, 0.43, 'Medium', 0.32, 'Green', 'Wood', '2019-01-03 18:56:12', '2023-06-05 18:01:16', 326, 282.33),
(6224, 'Product A', 'Brand X', 'Groceries', 3.6, 19, 14, 0.09, 'Medium', 9.57, 'Black', 'Wood', '2018-09-01 06:37:20', '2023-09-13 02:08:30', 223, 992.41),
(5134, 'Product B', 'Brand Z', 'Toys', 3.1, 165, 3, 0.4, 'Small', 4.55, 'White', 'Metal', '2019-02-04 10:47:41', '2022-11-25 00:36:25', 177, 885.04),
(288, 'Product D', 'Brand Z', 'Clothing', 4.1, 90, 11, 0.17, 'Medium', 1.47, 'Red', 'Plastic', '2018-02-06 11:03:38', '2022-08-06 08:16:23', 335, 714.73),
(5934, 'Product D', 'Brand Z', 'Toys', 1.5, 755, 17, 0.09, 'Medium', 6.13, 'Green', 'Plastic', '2019-09-03 12:10:10', '2022-04-01 07:54:21', 11, 115.54),
(5166, 'Product C', 'Brand Y', 'Groceries', 3.5, 630, 56, 0.35, 'Large', 0.76, 'Green', 'Plastic', '2018-04-02 06:09:07', '2023-12-04 16:54:31', 254, 24.05),
(616, 'Product D', 'Brand X', 'Electronics', 3.1, 67, 73, 0.26, 'Large', 4.69, 'White', 'Metal', '2019-11-10 16:44:03', '2022-04-16 04:16:38', 67, 418.45),
(7791, 'Product C', 'Brand Z', 'Groceries', 2.9, 979, 30, 0.22, 'Small', 1.81, 'Red', 'Plastic', '2019-07-03 08:17:45', '2022-07-19 14:09:45', 94, 643.99),
(8727, 'Product B', 'Brand Z', 'Groceries', 4.4, 740, 82, 0.12, 'Medium', 9.56, 'Black', 'Wood', '2019-07-14 21:11:00', '2022-12-19 18:23:27', 203, 629.13),
(4881, 'Product D', 'Brand Y', 'Toys', 2.3, 771, 27, 0.28, 'Medium', 2.16, 'Green', 'Glass', '2018-04-10 20:04:47', '2023-06-28 23:51:17', 255, 10.18),
(4186, 'Product C', 'Brand Z', 'Clothing', 4.7, 359, 48, 0.15, 'Small', 9.77, 'Red', 'Plastic', '2019-08-10 23:29:10', '2022-09-28 05:26:41', 264, 839.66),
(6054, 'Product A', 'Brand Y', 'Furniture', 4.6, 171, 68, 0.17, 'Large', 8.32, 'White', 'Glass', '2019-02-12 11:48:28', '2022-09-16 15:09:35', 260, 210.56),
(1675, 'Product A', 'Brand Z', 'Toys', 4.4, 686, 84, 0.23, 'Small', 3.31, 'White', 'Metal', '2019-08-05 10:54:38', '2023-11-19 04:55:04', 69, 778.71),
(6825, 'Product B', 'Brand Y', 'Furniture', 4.8, 128, 17, 0.27, 'Large', 5.51, 'White', 'Wood', '2019-03-22 12:25:47', '2022-07-15 04:18:05', 252, 204.16),
(5553, 'Product C', 'Brand Z', 'Furniture', 2.2, 527, 44, 0.33, 'Small', 2.38, 'Red', 'Wood', '2019-01-05 07:27:25', '2022-05-05 05:39:08', 349, 875.72),
(931, 'Product B', 'Brand X', 'Groceries', 1.5, 364, 75, 0.02, 'Small', 9.38, 'White', 'Metal', '2018-07-04 12:47:25', '2022-05-16 23:54:03', 263, 565.83),
(3064, 'Product C', 'Brand X', 'Groceries', 1.6, 193, 73, 0.36, 'Large', 7.07, 'White', 'Metal', '2019-10-19 03:34:10', '2023-03-01 21:44:00', 75, 641.25),
(9549, 'Product A', 'Brand Y', 'Furniture', 1.5, 674, 32, 0.28, 'Small', 2.89, 'Black', 'Wood', '2019-01-25 05:08:37', '2023-08-15 12:41:12', 180, 700.06),
(856, 'Product A', 'Brand Z', 'Furniture', 3.1, 287, 81, 0.12, 'Medium', 3.57, 'Green', 'Plastic', '2019-05-06 08:33:06', '2023-01-06 00:05:02', 232, 573.09),
(8854, 'Product B', 'Brand Y', 'Toys', 1.8, 775, 50, 0.0, 'Medium', 5.25, 'Blue', 'Plastic', '2018-06-09 05:21:04', '2023-01-21 09:09:52', 264, 416.13),
(7035, 'Product D', 'Brand Z', 'Furniture', 3.0, 113, 20, 0.46, 'Small', 8.42, 'Red', 'Glass', '2018-02-14 15:40:27', '2022-03-07 10:32:34', 250, 839.22),
(6919, 'Product B', 'Brand Z', 'Furniture', 1.7, 811, 85, 0.1, 'Large', 1.07, 'Red', 'Wood', '2019-07-20 04:49:21', '2022-03-07 18:17:30', 353, 859.96),
(2216, 'Product C', 'Brand Y', 'Electronics', 1.3, 293, 79, 0.33, 'Large', 3.37, 'White', 'Metal', '2018-07-26 19:32:23', '2023-10-13 10:08:13', 242, 28.36),
(5306, 'Product B', 'Brand Y', 'Groceries', 1.9, 849, 0, 0.13, 'Large', 4.04, 'Green', 'Plastic', '2019-08-20 02:16:28', '2022-12-06 00:36:42', 203, 276.04),
(9299, 'Product D', 'Brand Y', 'Electronics', 1.6, 968, 15, 0.15, 'Large', 8.0, 'Green', 'Wood', '2018-04-25 13:05:57', '2023-09-07 02:59:53', 302, 853.54),
(3249, 'Product B', 'Brand Y', 'Electronics', 4.7, 336, 24, 0.07, 'Medium', 2.4, 'White', 'Glass', '2019-01-04 14:45:50', '2023-02-21 02:11:22', 110, 908.65),
(5253, 'Product D', 'Brand Y', 'Groceries', 2.3, 748, 70, 0.04, 'Large', 6.58, 'Blue', 'Metal', '2019-06-06 22:40:05', '2023-06-14 01:45:46', 199, 80.12),
(8534, 'Product B', 'Brand X', 'Toys', 2.1, 541, 5, 0.12, 'Medium', 0.8, 'Red', 'Glass', '2018-09-10 09:41:15', '2022-07-10 20:02:31', 36, 607.74),
(642, 'Product A', 'Brand Z', 'Electronics', 1.9, 429, 48, 0.09, 'Small', 4.31, 'Red', 'Plastic', '2019-05-24 14:38:31', '2023-05-15 22:15:34', 114, 314.24),
(3653, 'Product D', 'Brand Y', 'Furniture', 4.9, 750, 10, 0.33, 'Large', 3.29, 'Blue', 'Plastic', '2018-04-17 16:11:48', '2023-04-12 14:43:03', 310, 972.47),
(460, 'Product C', 'Brand Z', 'Electronics', 2.0, 65, 75, 0.4, 'Medium', 2.25, 'Green', 'Wood', '2018-07-11 11:37:58', '2023-01-11 12:57:57', 347, 679.18),
(9847, 'Product B', 'Brand Y', 'Clothing', 1.9, 205, 19, 0.38, 'Medium', 3.57, 'Green', 'Metal', '2019-09-22 14:58:45', '2023-03-02 11:40:00', 73, 622.24),
(9870, 'Product C', 'Brand X', 'Furniture', 3.4, 808, 21, 0.49, 'Medium', 9.7, 'Black', 'Metal', '2019-04-24 10:47:27', '2023-01-24 18:48:58', 151, 573.26),
(8929, 'Product A', 'Brand Y', 'Clothing', 3.7, 123, 67, 0.12, 'Small', 6.93, 'Green', 'Glass', '2018-08-08 11:24:58', '2022-11-02 13:56:37', 119, 518.11),
(9862, 'Product B', 'Brand X', 'Groceries', 1.7, 214, 6, 0.39, 'Small', 7.73, 'White', 'Wood', '2018-08-27 02:36:10', '2023-07-18 11:17:57', 256, 463.11),
(2213, 'Product B', 'Brand Y', 'Toys', 1.4, 332, 68, 0.22, 'Small', 1.38, 'White', 'Metal', '2019-01-04 09:40:43', '2023-04-21 18:13:36', 143, 570.42),
(8141, 'Product C', 'Brand Z', 'Clothing', 3.2, 603, 40, 0.29, 'Medium', 1.61, 'Blue', 'Plastic', '2019-02-25 16:16:04', '2022-06-16 17:34:32', 22, 963.53),
(8947, 'Product B', 'Brand Y', 'Groceries', 3.4, 751, 32, 0.08, 'Large', 0.35, 'Black', 'Metal', '2018-10-26 04:09:41', '2023-04-15 14:22:59', 362, 350.12),
(5859, 'Product B', 'Brand Z', 'Furniture', 1.7, 837, 40, 0.28, 'Large', 8.61, 'Black', 'Metal', '2019-05-11 09:53:33', '2023-04-23 09:34:40', 236, 163.01),
(735, 'Product D', 'Brand X', 'Furniture', 3.6, 177, 32, 0.45, 'Large', 0.41, 'Blue', 'Glass', '2018-06-16 22:23:46', '2022-11-09 02:14:33', 232, 859.73),
(881, 'Product B', 'Brand Y', 'Electronics', 2.5, 15, 41, 0.41, 'Small', 0.51, 'Green', 'Wood', '2019-10-02 22:29:30', '2023-01-10 15:56:01', 86, 725.8),
(1044, 'Product C', 'Brand X', 'Groceries', 4.6, 558, 91, 0.27, 'Medium', 0.24, 'Green', 'Glass', '2018-09-16 21:54:31', '2022-11-24 09:50:40', 167, 505.65),
(6049, 'Product A', 'Brand Y', 'Clothing', 5.0, 839, 84, 0.22, 'Large', 5.51, 'White', 'Glass', '2018-07-02 20:56:33', '2022-11-14 02:03:19', 313, 100.26),
(3833, 'Product A', 'Brand Z', 'Groceries', 4.3, 88, 74, 0.1, 'Small', 2.09, 'Black', 'Plastic', '2018-05-10 23:03:29', '2023-11-28 18:40:35', 1, 384.25),
(5806, 'Product C', 'Brand Y', 'Groceries', 3.7, 610, 61, 0.44, 'Large', 9.23, 'Red', 'Wood', '2019-11-09 05:55:35', '2022-11-13 06:40:12', 77, 427.34),
(2457, 'Product A', 'Brand Y', 'Electronics', 2.6, 588, 91, 0.32, 'Medium', 0.86, 'White', 'Metal', '2018-07-05 08:09:22', '2022-11-17 16:33:10', 86, 663.36),
(7291, 'Product C', 'Brand Z', 'Clothing', 3.3, 490, 62, 0.29, 'Large', 2.67, 'Black', 'Wood', '2018-09-21 21:19:07', '2022-06-27 07:25:17', 232, 392.31),
(8010, 'Product C', 'Brand X', 'Electronics', 4.5, 523, 91, 0.33, 'Large', 2.13, 'Red', 'Wood', '2019-04-01 07:15:13', '2023-11-25 11:31:12', 7, 299.7),
(6486, 'Product A', 'Brand X', 'Toys', 3.0, 202, 27, 0.17, 'Small', 0.69, 'Blue', 'Metal', '2018-02-05 20:27:44', '2023-02-09 01:43:21', 158, 409.93),
(2593, 'Product D', 'Brand Z', 'Toys', 2.7, 762, 74, 0.38, 'Large', 1.02, 'Green', 'Metal', '2018-11-30 14:20:56', '2023-09-17 00:03:58', 160, 100.86),
(7307, 'Product D', 'Brand Z', 'Toys', 1.9, 355, 45, 0.02, 'Medium', 3.56, 'Green', 'Wood', '2019-01-02 22:21:40', '2023-02-10 22:47:23', 199, 62.47),
(4103, 'Product C', 'Brand Y', 'Electronics', 3.0, 596, 90, 0.45, 'Large', 7.44, 'Red', 'Wood', '2019-10-15 05:40:16', '2022-07-29 04:01:14', 270, 718.62),
(7077, 'Product A', 'Brand Z', 'Groceries', 3.3, 502, 84, 0.2, 'Small', 9.95, 'Blue', 'Wood', '2018-10-05 09:11:35', '2022-04-06 07:49:49', 112, 589.1),
(3767, 'Product A', 'Brand Y', 'Furniture', 3.8, 700, 67, 0.06, 'Small', 6.96, 'Green', 'Glass', '2018-11-30 10:54:27', '2023-05-15 00:45:08', 137, 237.01),
(258, 'Product A', 'Brand Z', 'Toys', 3.2, 205, 95, 0.03, 'Medium', 2.13, 'Black', 'Metal', '2019-04-22 10:30:03', '2022-10-21 10:46:51', 137, 272.0),
(5052, 'Product D', 'Brand X', 'Groceries', 1.9, 103, 87, 0.33, 'Medium', 3.8, 'Red', 'Plastic', '2019-07-08 13:14:45', '2022-10-29 22:08:51', 250, 590.66),
(6295, 'Product B', 'Brand X', 'Clothing', 3.7, 820, 23, 0.31, 'Small', 4.02, 'Blue', 'Plastic', '2019-10-02 01:53:46', '2023-03-30 14:35:48', 150, 672.36),
(7392, 'Product D', 'Brand X', 'Toys', 1.3, 13, 5, 0.5, 'Small', 2.26, 'Black', 'Plastic', '2019-08-08 17:44:20', '2022-08-04 20:08:35', 154, 178.54),
(5392, 'Product D', 'Brand Y', 'Clothing', 3.3, 928, 78, 0.43, 'Small', 8.09, 'Black', 'Plastic', '2018-08-29 10:18:02', '2022-11-04 10:27:38', 276, 305.23),
(7113, 'Product A', 'Brand X', 'Toys', 3.2, 649, 40, 0.26, 'Medium', 3.56, 'White', 'Glass', '2018-06-21 21:58:32', '2023-10-16 13:59:11', 59, 173.8),
(8757, 'Product B', 'Brand Y', 'Groceries', 1.7, 474, 6, 0.19, 'Small', 7.88, 'Green', 'Metal', '2018-05-12 03:58:44', '2023-08-18 17:38:42', 360, 573.35),
(7061, 'Product D', 'Brand Z', 'Furniture', 4.4, 679, 83, 0.18, 'Large', 6.02, 'Red', 'Glass', '2018-09-07 07:10:55', '2023-01-06 08:10:33', 359, 272.17),
(8348, 'Product B', 'Brand Z', 'Toys', 4.3, 253, 54, 0.02, 'Medium', 9.4, 'Black', 'Metal', '2018-08-23 00:56:23', '2023-06-19 08:30:42', 110, 915.09),
(2900, 'Product D', 'Brand Y', 'Clothing', 4.5, 223, 65, 0.42, 'Medium', 6.02, 'Blue', 'Glass', '2019-10-30 08:37:32', '2023-04-23 09:13:09', 242, 816.23),
(8378, 'Product C', 'Brand Y', 'Clothing', 4.7, 203, 60, 0.18, 'Medium', 4.52, 'Blue', 'Plastic', '2018-06-28 15:10:09', '2023-06-15 00:51:37', 52, 569.78),
(2913, 'Product D', 'Brand X', 'Toys', 2.8, 122, 11, 0.2, 'Small', 6.08, 'Green', 'Wood', '2019-02-04 18:57:38', '2023-10-07 18:15:05', 319, 632.12),
(8768, 'Product B', 'Brand X', 'Clothing', 4.3, 469, 86, 0.28, 'Large', 4.1, 'Black', 'Glass', '2018-12-05 00:50:50', '2022-06-03 12:44:42', 312, 800.59),
(2574, 'Product D', 'Brand X', 'Groceries', 1.5, 622, 92, 0.02, 'Small', 6.7, 'White', 'Wood', '2018-01-21 06:53:32', '2022-02-08 23:43:50', 275, 709.52),
(7152, 'Product A', 'Brand X', 'Groceries', 2.2, 969, 70, 0.23, 'Medium', 1.66, 'White', 'Metal', '2019-05-27 11:21:51', '2023-03-09 01:20:13', 323, 132.28),
(100, 'Product D', 'Brand Y', 'Toys', 2.4, 521, 87, 0.35, 'Large', 6.68, 'Red', 'Wood', '2018-09-23 05:24:09', '2023-02-17 15:50:47', 210, 629.45),
(5647, 'Product A', 'Brand Z', 'Toys', 1.7, 675, 75, 0.3, 'Large', 1.78, 'Black', 'Wood', '2018-12-03 15:51:03', '2023-02-12 18:14:51', 341, 175.27),
(6698, 'Product B', 'Brand X', 'Furniture', 2.5, 276, 71, 0.46, 'Medium', 8.99, 'Green', 'Plastic', '2018-11-20 21:00:20', '2023-08-20 11:28:56', 332, 685.53),
(9463, 'Product A', 'Brand Y', 'Toys', 1.9, 580, 90, 0.02, 'Medium', 6.05, 'Black', 'Plastic', '2018-01-12 16:06:56', '2023-09-02 10:31:15', 212, 987.76),
(8637, 'Product C', 'Brand Y', 'Toys', 2.6, 956, 43, 0.34, 'Small', 6.83, 'Red', 'Wood', '2019-02-11 04:08:43', '2022-07-29 05:58:30', 357, 367.28),
(8464, 'Product A', 'Brand X', 'Clothing', 4.5, 267, 33, 0.05, 'Medium', 9.29, 'Green', 'Wood', '2018-11-08 04:09:04', '2023-07-25 02:25:14', 157, 833.18),
(4823, 'Product A', 'Brand Z', 'Electronics', 4.1, 236, 11, 0.11, 'Large', 2.06, 'White', 'Metal', '2019-06-14 04:03:55', '2022-05-23 15:28:01', 132, 618.24),
(5413, 'Product D', 'Brand X', 'Toys', 1.5, 558, 25, 0.1, 'Medium', 7.82, 'Red', 'Plastic', '2018-01-22 16:53:11', '2022-10-16 04:10:51', 294, 81.6),
(7782, 'Product D', 'Brand Y', 'Electronics', 3.9, 833, 93, 0.48, 'Large', 9.35, 'Blue', 'Glass', '2019-12-07 11:42:32', '2023-05-01 01:01:46', 137, 326.04),
(9466, 'Product A', 'Brand X', 'Toys', 1.1, 566, 54, 0.48, 'Large', 1.54, 'Blue', 'Wood', '2018-01-16 04:17:21', '2023-07-20 00:44:15', 229, 386.6),
(3697, 'Product B', 'Brand Z', 'Groceries', 4.9, 903, 72, 0.42, 'Medium', 9.65, 'Blue', 'Metal', '2019-09-30 10:28:34', '2022-08-14 21:10:43', 346, 843.12),
(3946, 'Product C', 'Brand Y', 'Furniture', 1.8, 256, 63, 0.05, 'Small', 8.28, 'Black', 'Glass', '2019-10-25 00:07:03', '2023-08-20 12:49:51', 246, 366.63),
(8594, 'Product A', 'Brand Y', 'Furniture', 4.6, 994, 66, 0.25, 'Small', 7.76, 'Green', 'Metal', '2019-12-28 04:53:23', '2022-06-15 02:41:15', 47, 212.82),
(1877, 'Product A', 'Brand Z', 'Clothing', 3.6, 191, 46, 0.08, 'Medium', 8.03, 'Green', 'Wood', '2019-08-16 17:31:17', '2023-02-04 14:27:17', 190, 349.41),
(1082, 'Product B', 'Brand Z', 'Clothing', 1.8, 685, 47, 0.35, 'Medium', 1.33, 'Green', 'Metal', '2019-10-15 19:36:11', '2023-12-11 23:57:51', 338, 844.21);

-- promotions: all attributes that depend solely on promotion_id
CREATE TABLE promotions (
    promotion_id              INT PRIMARY KEY,
    promotion_type            VARCHAR(30),
    promotion_start_date      DATETIME,
    promotion_end_date        DATETIME,
    promotion_effectiveness   ENUM('High','Medium','Low'),
    promotion_channel         VARCHAR(30),
    promotion_target_audience VARCHAR(30)
);

INSERT INTO promotions (promotion_id, promotion_type, promotion_start_date, promotion_end_date, promotion_effectiveness, promotion_channel, promotion_target_audience) VALUES
(271, '20% Off', '2021-07-14 14:28:42', '2022-12-30 13:04:13', 'High', 'Online', 'New Customers'),
(631, 'Flash Sale', '2021-09-23 04:26:09', '2022-09-13 03:16:26', 'Low', 'Social Media', 'New Customers'),
(879, 'Flash Sale', '2021-06-13 12:31:15', '2022-03-13 00:53:35', 'Low', 'Online', 'New Customers'),
(211, 'Buy One Get One Free', '2021-05-23 05:42:48', '2022-02-06 00:42:30', 'High', 'Social Media', 'Returning Customers'),
(862, 'Flash Sale', '2021-04-19 04:55:32', '2022-12-04 13:07:09', 'Medium', 'Online', 'New Customers'),
(171, 'Buy One Get One Free', '2021-06-22 22:55:54', '2022-05-11 04:36:17', 'High', 'Social Media', 'Returning Customers'),
(664, 'Buy One Get One Free', '2021-06-07 16:39:20', '2022-11-04 11:10:31', 'High', 'Social Media', 'Returning Customers'),
(733, 'Buy One Get One Free', '2021-01-22 12:56:56', '2022-03-02 03:29:31', 'Low', 'In-store', 'New Customers'),
(429, 'Flash Sale', '2021-05-30 14:38:58', '2022-07-12 07:53:21', 'Medium', 'In-store', 'New Customers'),
(516, '20% Off', '2021-03-29 15:56:01', '2022-12-31 14:47:35', 'Low', 'In-store', 'Returning Customers'),
(257, 'Buy One Get One Free', '2021-06-09 08:29:58', '2022-12-23 10:22:14', 'Low', 'Online', 'New Customers'),
(603, '20% Off', '2021-07-10 06:45:07', '2022-12-02 08:27:29', 'Low', 'Online', 'Returning Customers'),
(586, 'Flash Sale', '2021-11-11 02:23:25', '2022-08-27 09:11:03', 'Low', 'In-store', 'Returning Customers'),
(85, '20% Off', '2021-06-07 07:51:49', '2022-12-15 22:22:09', 'High', 'Online', 'New Customers'),
(215, 'Buy One Get One Free', '2021-07-16 13:25:38', '2022-04-10 15:28:39', 'Medium', 'In-store', 'New Customers'),
(661, 'Buy One Get One Free', '2021-07-23 04:19:26', '2022-07-22 14:47:39', 'Low', 'In-store', 'Returning Customers'),
(769, '20% Off', '2021-05-15 12:02:53', '2022-07-17 00:27:04', 'Medium', 'Online', 'Returning Customers'),
(179, '20% Off', '2021-07-03 12:24:41', '2022-08-15 19:11:12', 'Medium', 'Online', 'New Customers'),
(497, 'Buy One Get One Free', '2021-11-19 05:11:51', '2022-11-11 20:29:47', 'High', 'In-store', 'New Customers'),
(263, 'Buy One Get One Free', '2021-06-15 17:39:46', '2022-08-08 14:11:21', 'Medium', 'Online', 'New Customers'),
(270, 'Flash Sale', '2021-04-10 14:49:38', '2022-08-13 06:20:14', 'Medium', 'Online', 'Returning Customers'),
(960, '20% Off', '2021-08-28 16:02:41', '2022-07-26 07:52:49', 'High', 'In-store', 'New Customers'),
(462, '20% Off', '2021-07-15 18:15:39', '2022-07-09 06:37:01', 'High', 'Social Media', 'New Customers'),
(789, 'Flash Sale', '2021-03-31 13:11:27', '2022-08-21 12:02:19', 'Medium', 'Social Media', 'New Customers'),
(99, 'Buy One Get One Free', '2021-04-19 15:22:21', '2022-05-21 10:13:07', 'High', 'Social Media', 'New Customers'),
(786, '20% Off', '2021-07-22 03:18:10', '2022-05-10 19:11:29', 'Medium', 'In-store', 'Returning Customers'),
(915, '20% Off', '2021-08-08 08:33:03', '2022-05-24 11:35:10', 'High', 'Social Media', 'New Customers'),
(308, '20% Off', '2021-06-07 12:51:10', '2022-09-07 15:28:25', 'Low', 'Online', 'Returning Customers'),
(334, '20% Off', '2021-07-30 18:47:36', '2022-04-23 15:15:10', 'Low', 'Online', 'Returning Customers'),
(283, '20% Off', '2021-01-25 18:14:45', '2022-03-01 21:07:49', 'High', 'In-store', 'Returning Customers'),
(416, 'Buy One Get One Free', '2021-04-27 15:07:17', '2022-05-09 11:14:20', 'Medium', 'Social Media', 'Returning Customers'),
(282, 'Flash Sale', '2021-01-22 04:02:24', '2022-06-19 02:26:06', 'Low', 'In-store', 'New Customers'),
(269, 'Flash Sale', '2021-11-12 05:58:16', '2022-06-10 01:31:59', 'High', 'In-store', 'New Customers'),
(407, 'Flash Sale', '2021-06-04 11:16:45', '2022-10-18 02:50:42', 'Medium', 'In-store', 'Returning Customers'),
(670, '20% Off', '2021-02-25 21:41:42', '2022-10-04 03:39:11', 'Low', 'Online', 'Returning Customers'),
(711, '20% Off', '2021-04-29 15:26:24', '2022-05-02 20:58:22', 'Low', 'In-store', 'New Customers'),
(237, '20% Off', '2021-02-17 06:21:54', '2022-04-13 07:36:45', 'Low', 'Online', 'New Customers'),
(906, 'Flash Sale', '2021-04-11 06:51:06', '2022-02-10 15:06:38', 'High', 'Social Media', 'Returning Customers'),
(821, '20% Off', '2021-01-11 04:12:07', '2022-08-21 16:49:33', 'High', 'Social Media', 'Returning Customers'),
(805, 'Buy One Get One Free', '2021-10-31 21:43:29', '2022-07-23 22:21:22', 'Medium', 'Social Media', 'New Customers'),
(127, '20% Off', '2021-04-23 18:12:58', '2022-02-03 13:57:01', 'Medium', 'Social Media', 'New Customers'),
(635, '20% Off', '2021-08-24 06:48:57', '2022-10-24 09:26:40', 'Low', 'Social Media', 'Returning Customers'),
(726, 'Flash Sale', '2021-04-02 12:09:21', '2022-07-05 11:10:25', 'Medium', 'Social Media', 'Returning Customers'),
(27, 'Buy One Get One Free', '2021-08-14 09:34:22', '2022-06-18 13:24:44', 'Low', 'In-store', 'Returning Customers'),
(687, 'Buy One Get One Free', '2021-02-24 03:55:54', '2022-09-20 10:49:24', 'Low', 'In-store', 'Returning Customers'),
(241, 'Flash Sale', '2021-09-04 08:01:14', '2022-12-16 00:17:52', 'Low', 'Online', 'Returning Customers'),
(502, 'Flash Sale', '2021-11-14 17:45:17', '2022-03-06 15:54:18', 'Low', 'In-store', 'New Customers'),
(877, 'Flash Sale', '2021-04-08 20:52:06', '2022-11-15 05:52:17', 'Low', 'In-store', 'New Customers'),
(444, '20% Off', '2021-05-01 12:09:56', '2022-12-03 21:08:23', 'Low', 'Social Media', 'Returning Customers'),
(60, 'Buy One Get One Free', '2021-02-18 14:08:58', '2022-12-18 07:16:56', 'High', 'In-store', 'New Customers'),
(885, 'Flash Sale', '2021-08-11 13:40:27', '2022-03-04 07:25:54', 'High', 'In-store', 'New Customers'),
(275, 'Flash Sale', '2021-08-30 02:00:13', '2022-01-04 03:56:40', 'High', 'In-store', 'Returning Customers'),
(567, '20% Off', '2021-06-20 04:01:57', '2022-11-29 10:47:35', 'Low', 'In-store', 'New Customers'),
(943, 'Buy One Get One Free', '2021-11-01 12:50:58', '2022-12-25 12:18:34', 'Medium', 'Social Media', 'Returning Customers'),
(154, 'Buy One Get One Free', '2021-05-14 22:58:59', '2022-08-10 19:58:46', 'Medium', 'Online', 'Returning Customers'),
(809, 'Flash Sale', '2021-11-19 17:41:51', '2022-11-30 03:52:18', 'High', 'In-store', 'Returning Customers'),
(155, 'Buy One Get One Free', '2021-07-10 15:33:16', '2022-07-11 22:38:14', 'Low', 'In-store', 'Returning Customers'),
(301, '20% Off', '2021-10-08 14:54:22', '2022-07-29 03:51:24', 'High', 'Online', 'Returning Customers'),
(123, 'Buy One Get One Free', '2021-01-31 22:39:00', '2022-08-02 14:53:58', 'Low', 'Online', 'Returning Customers'),
(632, 'Flash Sale', '2021-07-13 12:54:09', '2022-08-10 17:44:17', 'Medium', 'Social Media', 'Returning Customers'),
(801, '20% Off', '2021-09-26 20:16:56', '2022-12-19 07:10:07', 'Medium', 'Online', 'New Customers'),
(207, 'Flash Sale', '2021-07-03 13:28:23', '2022-01-15 17:42:04', 'High', 'In-store', 'New Customers'),
(66, '20% Off', '2021-12-13 03:47:59', '2022-05-21 05:10:54', 'Medium', 'In-store', 'Returning Customers'),
(388, 'Flash Sale', '2021-11-11 08:57:42', '2022-09-24 19:09:12', 'High', 'In-store', 'Returning Customers'),
(305, 'Flash Sale', '2021-07-08 12:47:05', '2022-05-18 17:33:53', 'Low', 'Social Media', 'New Customers'),
(689, 'Flash Sale', '2021-12-31 18:17:24', '2022-06-01 09:36:45', 'High', 'In-store', 'Returning Customers'),
(52, 'Flash Sale', '2021-08-03 00:01:48', '2022-09-21 13:32:07', 'Medium', 'Social Media', 'New Customers'),
(707, '20% Off', '2021-06-19 21:38:04', '2022-06-24 22:13:15', 'Low', 'Online', 'Returning Customers'),
(647, 'Flash Sale', '2021-11-23 15:49:55', '2022-12-01 10:28:53', 'High', 'In-store', 'New Customers'),
(568, 'Buy One Get One Free', '2021-02-25 20:15:04', '2022-05-27 14:44:10', 'Low', 'Online', 'Returning Customers'),
(302, 'Flash Sale', '2021-03-06 10:56:45', '2022-11-03 07:23:37', 'Low', 'Online', 'New Customers'),
(251, 'Flash Sale', '2021-02-08 22:54:05', '2022-02-06 07:35:39', 'Medium', 'Social Media', 'Returning Customers'),
(674, 'Flash Sale', '2021-09-02 16:18:33', '2022-02-06 01:50:47', 'Low', 'In-store', 'Returning Customers'),
(54, '20% Off', '2021-06-27 14:07:41', '2022-01-06 10:18:42', 'Low', 'In-store', 'New Customers'),
(296, 'Buy One Get One Free', '2021-09-09 12:55:43', '2022-11-11 11:04:11', 'Low', 'In-store', 'New Customers'),
(748, '20% Off', '2021-08-19 11:01:34', '2022-12-27 16:03:34', 'High', 'Social Media', 'Returning Customers'),
(806, '20% Off', '2021-10-02 03:45:53', '2022-01-25 13:41:54', 'High', 'Online', 'New Customers'),
(354, 'Flash Sale', '2021-09-28 12:50:05', '2022-05-23 07:35:36', 'Medium', 'In-store', 'Returning Customers'),
(382, 'Flash Sale', '2021-08-13 19:41:12', '2022-05-02 20:40:34', 'High', 'Social Media', 'Returning Customers'),
(209, 'Flash Sale', '2021-08-28 07:27:00', '2022-11-14 06:37:50', 'Low', 'Social Media', 'New Customers'),
(350, '20% Off', '2021-04-03 20:18:45', '2022-11-04 09:18:26', 'High', 'In-store', 'New Customers'),
(459, 'Buy One Get One Free', '2021-10-04 22:29:25', '2022-05-30 07:13:01', 'High', 'Online', 'New Customers'),
(994, 'Buy One Get One Free', '2021-10-27 19:54:28', '2022-06-16 14:01:40', 'Medium', 'Social Media', 'Returning Customers'),
(480, 'Buy One Get One Free', '2021-08-13 05:34:22', '2022-06-19 18:16:28', 'High', 'Online', 'Returning Customers'),
(618, 'Buy One Get One Free', '2021-09-12 09:35:57', '2022-05-15 05:12:14', 'Low', 'Online', 'New Customers'),
(342, 'Buy One Get One Free', '2021-11-01 10:54:19', '2022-08-02 08:41:49', 'Low', 'Online', 'Returning Customers'),
(278, '20% Off', '2021-10-01 03:48:02', '2022-02-23 18:55:48', 'High', 'Social Media', 'New Customers'),
(432, '20% Off', '2021-08-31 19:17:54', '2022-07-28 20:32:13', 'High', 'In-store', 'Returning Customers'),
(543, 'Buy One Get One Free', '2021-12-08 23:17:56', '2022-09-09 13:54:22', 'Medium', 'Social Media', 'New Customers'),
(684, 'Buy One Get One Free', '2021-02-08 15:45:36', '2022-08-19 02:33:11', 'Low', 'Social Media', 'New Customers'),
(134, 'Buy One Get One Free', '2021-06-16 09:43:36', '2022-09-24 13:32:50', 'Medium', 'Online', 'New Customers'),
(273, '20% Off', '2021-07-04 01:28:42', '2022-11-09 17:55:53', 'High', 'In-store', 'Returning Customers'),
(344, '20% Off', '2021-04-12 00:07:48', '2022-12-18 02:38:10', 'High', 'In-store', 'New Customers'),
(139, 'Buy One Get One Free', '2021-03-24 09:49:00', '2022-07-07 07:34:22', 'Low', 'In-store', 'Returning Customers'),
(189, 'Buy One Get One Free', '2021-02-14 04:10:44', '2022-10-04 11:53:46', 'High', 'Social Media', 'Returning Customers'),
(94, 'Flash Sale', '2021-06-25 13:55:34', '2022-02-19 10:30:20', 'Low', 'Social Media', 'New Customers'),
(347, 'Flash Sale', '2021-05-09 14:04:57', '2022-07-10 11:38:39', 'High', 'Social Media', 'Returning Customers'),
(712, 'Buy One Get One Free', '2021-12-01 08:03:20', '2022-09-08 06:28:03', 'High', 'Social Media', 'Returning Customers'),
(973, 'Flash Sale', '2021-11-18 02:34:32', '2022-05-29 16:56:50', 'Medium', 'Social Media', 'Returning Customers'),
(757, '20% Off', '2021-10-10 10:56:08', '2022-07-12 22:52:18', 'Medium', 'Online', 'New Customers'),
(193, 'Flash Sale', '2021-05-28 06:37:08', '2022-05-18 10:16:32', 'Medium', 'Social Media', 'New Customers'),
(8, '20% Off', '2021-02-25 14:32:05', '2022-12-01 09:28:20', 'Medium', 'Online', 'Returning Customers'),
(345, 'Buy One Get One Free', '2021-08-30 02:16:18', '2022-12-02 00:42:59', 'Low', 'Online', 'Returning Customers'),
(191, '20% Off', '2021-12-16 18:49:09', '2022-03-22 19:45:09', 'Low', 'Social Media', 'New Customers'),
(500, 'Flash Sale', '2021-01-02 14:22:10', '2022-01-17 15:25:33', 'Low', 'Social Media', 'Returning Customers'),
(138, '20% Off', '2021-07-03 22:29:00', '2022-03-12 08:20:43', 'Low', 'In-store', 'Returning Customers'),
(725, '20% Off', '2021-02-19 15:37:00', '2022-07-17 14:30:58', 'Low', 'Social Media', 'New Customers'),
(265, 'Flash Sale', '2021-02-21 10:49:08', '2022-08-25 16:34:38', 'Low', 'Social Media', 'New Customers'),
(29, '20% Off', '2021-10-16 09:55:44', '2022-01-30 15:52:20', 'Low', 'Social Media', 'New Customers'),
(329, 'Flash Sale', '2021-07-27 06:43:43', '2022-05-15 03:03:52', 'Low', 'In-store', 'New Customers'),
(473, '20% Off', '2021-03-14 04:23:50', '2022-05-01 06:52:40', 'High', 'In-store', 'Returning Customers'),
(859, 'Buy One Get One Free', '2021-05-11 22:34:16', '2022-09-16 02:21:20', 'Medium', 'In-store', 'Returning Customers'),
(989, 'Flash Sale', '2021-04-17 03:22:47', '2022-10-07 20:36:57', 'Low', 'Online', 'Returning Customers'),
(776, 'Flash Sale', '2021-04-11 03:34:48', '2022-08-31 23:34:12', 'High', 'In-store', 'Returning Customers'),
(718, 'Buy One Get One Free', '2021-02-21 14:28:55', '2022-06-28 18:36:10', 'Low', 'Online', 'Returning Customers'),
(187, '20% Off', '2021-05-09 15:43:19', '2022-01-27 20:17:29', 'High', 'Online', 'New Customers'),
(837, 'Buy One Get One Free', '2021-07-30 15:24:44', '2022-11-22 22:22:09', 'High', 'In-store', 'New Customers'),
(419, 'Flash Sale', '2021-09-17 03:09:04', '2022-09-22 20:31:28', 'Medium', 'Social Media', 'New Customers'),
(258, 'Flash Sale', '2021-04-19 15:15:12', '2022-09-27 23:55:46', 'Medium', 'Social Media', 'New Customers'),
(100, '20% Off', '2021-09-06 05:40:56', '2022-11-08 14:33:14', 'Low', 'Social Media', 'Returning Customers'),
(745, 'Buy One Get One Free', '2021-03-17 16:08:44', '2022-04-01 19:43:05', 'High', 'Social Media', 'Returning Customers'),
(238, 'Flash Sale', '2021-04-17 23:36:16', '2022-08-20 07:53:31', 'High', 'In-store', 'New Customers'),
(850, 'Flash Sale', '2021-09-23 11:20:57', '2022-11-26 17:32:39', 'High', 'Social Media', 'New Customers'),
(739, 'Buy One Get One Free', '2021-05-15 16:48:13', '2022-11-02 04:34:21', 'Low', 'Social Media', 'Returning Customers'),
(613, '20% Off', '2021-11-27 20:03:08', '2022-03-13 02:31:15', 'Low', 'Social Media', 'Returning Customers'),
(26, '20% Off', '2021-09-03 14:15:35', '2022-06-23 05:53:48', 'Medium', 'Online', 'New Customers'),
(81, 'Buy One Get One Free', '2021-12-07 23:46:28', '2022-07-27 07:08:52', 'High', 'Online', 'Returning Customers'),
(825, 'Buy One Get One Free', '2021-05-20 05:18:31', '2022-03-14 04:17:00', 'Medium', 'In-store', 'Returning Customers'),
(365, 'Buy One Get One Free', '2021-09-21 03:51:01', '2022-05-17 21:46:44', 'Low', 'Online', 'New Customers'),
(574, 'Flash Sale', '2021-10-18 09:04:50', '2022-02-11 03:51:17', 'Low', 'Social Media', 'New Customers'),
(392, 'Flash Sale', '2021-12-04 22:22:14', '2022-01-25 18:57:34', 'Low', 'In-store', 'Returning Customers'),
(68, 'Buy One Get One Free', '2021-04-17 14:47:27', '2022-03-27 23:59:40', 'High', 'Social Media', 'New Customers'),
(508, 'Buy One Get One Free', '2021-06-28 17:52:51', '2022-03-16 00:15:33', 'High', 'Social Media', 'New Customers'),
(891, 'Flash Sale', '2021-01-01 14:52:20', '2022-05-12 16:37:07', 'Medium', 'Social Media', 'Returning Customers'),
(577, '20% Off', '2021-06-09 05:36:09', '2022-05-08 17:31:45', 'Medium', 'Online', 'New Customers'),
(849, 'Buy One Get One Free', '2021-03-01 02:37:48', '2022-12-11 11:35:46', 'Medium', 'In-store', 'New Customers');

-- stores: all attributes that depend solely on store_location
CREATE TABLE stores (
    store_location VARCHAR(30) PRIMARY KEY,
    store_zip_code VARCHAR(20),
    store_city     VARCHAR(50),
    store_state    VARCHAR(50)
);

INSERT INTO stores (store_location, store_zip_code, store_city, store_state) VALUES
('Location A', 88500, 'City D', 'State Y'),
('Location C', 30046, 'City C', 'State X'),
('Location B', 72623, 'City D', 'State X'),
('Location D', 72175, 'City A', 'State Z');

-- transactions: the fact table — only what belongs to a transaction
CREATE TABLE transactions (
    transaction_id    INT PRIMARY KEY,
    customer_id       INT,
    product_id        INT,
    promotion_id      INT,
    store_location    VARCHAR(30),
    transaction_date  DATETIME,
    quantity          INT,
    discount_applied  DECIMAL(5,2),
    payment_method    VARCHAR(30),
    transaction_hour  INT,
    day_of_week       VARCHAR(15),
    week_of_year      INT,
    month_of_year     INT,
    holiday_season    ENUM('Yes','No'),
    season            VARCHAR(20),
    weekend           ENUM('Yes','No'),
    distance_to_store DECIMAL(10,2),
    FOREIGN KEY (customer_id)    REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)     REFERENCES products(product_id),
    FOREIGN KEY (promotion_id)   REFERENCES promotions(promotion_id),
    FOREIGN KEY (store_location) REFERENCES stores(store_location)
);

INSERT INTO transactions (transaction_id, customer_id, product_id, promotion_id, store_location, transaction_date, quantity, discount_applied, payment_method, transaction_hour, day_of_week, week_of_year, month_of_year, holiday_season, season, weekend, distance_to_store) VALUES
(503290, 1, 1480, 271, 'Location A', '2020-10-11 10:08:52', 8, 0.5, 'Credit Card', 18, 'Wednesday', 27, 7, 'No', 'Spring', 'Yes', 33.21),
(347796, 2, 1597, 631, 'Location C', '2021-12-08 01:07:40', 7, 0.32, 'Credit Card', 15, 'Friday', 20, 2, 'No', 'Summer', 'Yes', 62.56),
(493688, 3, 5142, 879, 'Location A', '2020-02-17 09:40:48', 8, 0.35, 'Debit Card', 9, 'Saturday', 35, 6, 'Yes', 'Winter', 'Yes', 83.04),
(861348, 4, 8447, 211, 'Location A', '2020-08-13 00:43:14', 2, 0.1, 'Credit Card', 13, 'Friday', 42, 8, 'Yes', 'Winter', 'No', 50.43),
(535835, 5, 6025, 862, 'Location C', '2021-07-02 11:59:03', 4, 0.17, 'Mobile Payment', 17, 'Monday', 37, 3, 'Yes', 'Summer', 'Yes', 36.55),
(978720, 6, 1883, 171, 'Location B', '2020-12-01 16:31:54', 2, 0.32, 'Credit Card', 19, 'Saturday', 50, 2, 'Yes', 'Summer', 'No', 66.71),
(24070, 7, 7781, 664, 'Location A', '2020-03-14 22:58:48', 5, 0.41, 'Debit Card', 15, 'Thursday', 12, 10, 'No', 'Spring', 'No', 65.35),
(752282, 8, 8642, 733, 'Location D', '2021-11-17 15:56:04', 7, 0.42, 'Debit Card', 22, 'Saturday', 3, 9, 'Yes', 'Summer', 'Yes', 75.0),
(11898, 9, 7193, 429, 'Location B', '2020-05-18 08:48:18', 7, 0.2, 'Mobile Payment', 19, 'Sunday', 6, 10, 'Yes', 'Winter', 'No', 88.15),
(321956, 10, 7739, 516, 'Location C', '2020-03-10 18:03:08', 4, 0.1, 'Credit Card', 19, 'Saturday', 33, 8, 'Yes', 'Spring', 'Yes', 59.66),
(927692, 11, 1804, 257, 'Location D', '2021-10-13 08:07:17', 4, 0.41, 'Mobile Payment', 15, 'Sunday', 43, 11, 'No', 'Winter', 'Yes', 52.16),
(276103, 12, 6986, 603, 'Location A', '2021-01-26 14:31:38', 3, 0.39, 'Mobile Payment', 19, 'Wednesday', 26, 9, 'Yes', 'Fall', 'Yes', 89.78),
(643957, 13, 568, 586, 'Location D', '2021-04-01 14:27:15', 2, 0.34, 'Debit Card', 0, 'Tuesday', 33, 6, 'Yes', 'Summer', 'No', 64.35),
(207348, 14, 1376, 85, 'Location C', '2020-12-08 12:50:49', 4, 0.5, 'Credit Card', 11, 'Sunday', 36, 6, 'Yes', 'Winter', 'No', 37.79),
(887953, 15, 7339, 215, 'Location D', '2021-06-17 09:35:20', 3, 0.0, 'Credit Card', 1, 'Wednesday', 6, 3, 'No', 'Fall', 'Yes', 72.3),
(950662, 16, 1149, 661, 'Location D', '2021-06-08 17:28:08', 2, 0.27, 'Cash', 7, 'Sunday', 46, 11, 'Yes', 'Summer', 'Yes', 33.18),
(736294, 17, 3009, 769, 'Location A', '2021-06-11 03:32:41', 5, 0.0, 'Mobile Payment', 12, 'Sunday', 22, 2, 'Yes', 'Spring', 'Yes', 25.09),
(619151, 18, 7414, 179, 'Location B', '2020-05-28 00:36:24', 6, 0.18, 'Mobile Payment', 9, 'Monday', 12, 5, 'Yes', 'Summer', 'No', 76.5),
(469647, 19, 5266, 497, 'Location D', '2021-09-05 05:21:54', 2, 0.04, 'Cash', 13, 'Thursday', 23, 12, 'No', 'Summer', 'No', 20.18),
(104093, 20, 3281, 263, 'Location A', '2021-08-11 22:50:13', 9, 0.14, 'Debit Card', 18, 'Wednesday', 47, 9, 'Yes', 'Fall', 'Yes', 45.83),
(768929, 21, 2012, 270, 'Location C', '2020-07-04 12:42:16', 1, 0.31, 'Credit Card', 22, 'Thursday', 21, 8, 'No', 'Summer', 'Yes', 26.03),
(14037, 22, 668, 960, 'Location B', '2020-02-28 12:33:05', 4, 0.42, 'Cash', 3, 'Saturday', 52, 9, 'No', 'Summer', 'Yes', 2.78),
(191823, 23, 8715, 462, 'Location D', '2021-11-08 21:20:37', 9, 0.02, 'Debit Card', 11, 'Sunday', 11, 11, 'No', 'Fall', 'No', 55.73),
(378545, 24, 3445, 789, 'Location B', '2020-06-14 04:24:04', 9, 0.37, 'Cash', 20, 'Tuesday', 12, 2, 'No', 'Winter', 'No', 21.57),
(470629, 25, 3311, 99, 'Location D', '2020-05-25 16:21:01', 7, 0.43, 'Debit Card', 1, 'Wednesday', 33, 6, 'Yes', 'Spring', 'Yes', 55.63),
(974720, 26, 414, 786, 'Location B', '2020-02-08 02:45:45', 2, 0.04, 'Mobile Payment', 3, 'Wednesday', 6, 9, 'No', 'Spring', 'No', 15.64),
(532425, 27, 5367, 915, 'Location A', '2020-08-06 16:52:36', 4, 0.03, 'Mobile Payment', 12, 'Wednesday', 34, 9, 'No', 'Summer', 'Yes', 84.42),
(302109, 28, 2614, 308, 'Location D', '2021-03-06 22:31:28', 1, 0.48, 'Credit Card', 22, 'Thursday', 15, 8, 'Yes', 'Summer', 'No', 15.51),
(577038, 29, 4642, 334, 'Location C', '2021-03-27 13:44:19', 5, 0.32, 'Credit Card', 10, 'Monday', 46, 4, 'Yes', 'Winter', 'No', 85.14),
(130179, 30, 3121, 283, 'Location A', '2021-08-24 16:23:51', 6, 0.2, 'Mobile Payment', 22, 'Monday', 45, 9, 'Yes', 'Fall', 'Yes', 53.04),
(914952, 31, 2843, 416, 'Location A', '2021-08-17 14:09:33', 5, 0.01, 'Cash', 10, 'Monday', 24, 10, 'Yes', 'Spring', 'No', 80.29),
(901113, 32, 3338, 282, 'Location D', '2020-11-15 08:56:17', 5, 0.42, 'Mobile Payment', 17, 'Wednesday', 52, 7, 'Yes', 'Summer', 'Yes', 93.03),
(523222, 33, 4854, 269, 'Location B', '2021-12-06 21:43:03', 9, 0.38, 'Cash', 17, 'Monday', 20, 12, 'No', 'Summer', 'Yes', 34.62),
(530534, 34, 8507, 407, 'Location A', '2020-05-08 05:45:31', 4, 0.02, 'Mobile Payment', 20, 'Friday', 16, 4, 'No', 'Spring', 'Yes', 90.74),
(338878, 35, 1067, 670, 'Location B', '2020-04-15 03:15:37', 9, 0.23, 'Debit Card', 10, 'Tuesday', 38, 11, 'No', 'Winter', 'No', 32.74),
(431082, 36, 8037, 711, 'Location D', '2021-11-24 02:47:47', 5, 0.33, 'Mobile Payment', 12, 'Sunday', 21, 12, 'No', 'Fall', 'No', 61.76),
(134128, 37, 3340, 237, 'Location A', '2021-12-16 06:30:28', 6, 0.42, 'Mobile Payment', 6, 'Wednesday', 50, 3, 'No', 'Summer', 'Yes', 37.56),
(561919, 38, 4404, 906, 'Location C', '2020-12-08 03:47:48', 4, 0.26, 'Cash', 11, 'Thursday', 39, 2, 'No', 'Fall', 'Yes', 8.43),
(713655, 39, 8280, 821, 'Location A', '2021-12-26 01:38:25', 5, 0.04, 'Cash', 10, 'Thursday', 49, 3, 'No', 'Fall', 'Yes', 72.47),
(687009, 40, 7704, 805, 'Location B', '2020-10-09 15:59:46', 4, 0.03, 'Debit Card', 7, 'Friday', 12, 3, 'Yes', 'Spring', 'No', 36.49),
(140525, 41, 8199, 127, 'Location B', '2021-01-30 15:29:06', 6, 0.4, 'Credit Card', 12, 'Friday', 12, 1, 'Yes', 'Spring', 'Yes', 34.38),
(882032, 42, 1992, 635, 'Location D', '2020-01-09 04:08:07', 5, 0.09, 'Cash', 8, 'Friday', 34, 11, 'Yes', 'Spring', 'No', 87.36),
(347224, 43, 2761, 726, 'Location D', '2020-08-12 15:04:46', 7, 0.07, 'Debit Card', 11, 'Thursday', 14, 4, 'Yes', 'Fall', 'No', 91.66),
(788407, 44, 2771, 27, 'Location A', '2021-09-19 01:35:46', 8, 0.3, 'Credit Card', 17, 'Wednesday', 24, 11, 'No', 'Winter', 'No', 92.02),
(353965, 45, 9134, 687, 'Location A', '2021-10-14 11:15:13', 4, 0.07, 'Mobile Payment', 9, 'Wednesday', 4, 3, 'No', 'Fall', 'Yes', 83.61),
(793727, 46, 9560, 241, 'Location B', '2020-03-22 16:40:10', 6, 0.27, 'Cash', 22, 'Monday', 24, 2, 'No', 'Fall', 'No', 10.77),
(638958, 47, 8917, 502, 'Location D', '2021-06-26 01:57:58', 9, 0.24, 'Cash', 3, 'Thursday', 31, 4, 'Yes', 'Fall', 'No', 47.72),
(765484, 48, 8087, 877, 'Location B', '2020-07-16 08:00:45', 8, 0.13, 'Cash', 20, 'Friday', 47, 7, 'No', 'Spring', 'No', 70.98),
(56524, 49, 6803, 444, 'Location C', '2021-10-15 20:32:41', 6, 0.46, 'Debit Card', 10, 'Tuesday', 14, 10, 'No', 'Spring', 'Yes', 77.18),
(190282, 50, 7111, 60, 'Location C', '2021-10-18 12:34:53', 3, 0.11, 'Mobile Payment', 20, 'Sunday', 44, 3, 'Yes', 'Winter', 'Yes', 13.83),
(676826, 51, 3603, 885, 'Location A', '2021-08-20 11:07:43', 4, 0.18, 'Debit Card', 6, 'Monday', 25, 7, 'No', 'Spring', 'Yes', 9.46),
(70048, 52, 8618, 275, 'Location A', '2021-05-09 19:43:19', 3, 0.06, 'Credit Card', 11, 'Wednesday', 23, 4, 'Yes', 'Winter', 'Yes', 85.41),
(906076, 53, 8973, 567, 'Location B', '2020-02-03 18:52:19', 1, 0.15, 'Mobile Payment', 13, 'Sunday', 29, 4, 'Yes', 'Winter', 'Yes', 62.2),
(927481, 54, 2834, 943, 'Location D', '2021-03-16 20:46:16', 9, 0.18, 'Debit Card', 1, 'Saturday', 10, 11, 'Yes', 'Fall', 'Yes', 75.94),
(199602, 55, 6664, 154, 'Location A', '2020-07-27 17:05:06', 2, 0.37, 'Debit Card', 15, 'Tuesday', 11, 8, 'Yes', 'Winter', 'Yes', 42.44),
(609390, 56, 1095, 809, 'Location D', '2021-12-27 02:48:18', 2, 0.22, 'Debit Card', 23, 'Saturday', 46, 5, 'Yes', 'Fall', 'No', 90.8),
(250548, 57, 4573, 155, 'Location B', '2021-04-30 09:26:17', 6, 0.15, 'Credit Card', 3, 'Tuesday', 16, 6, 'Yes', 'Spring', 'No', 16.96),
(841332, 58, 4078, 301, 'Location A', '2020-09-13 19:46:28', 6, 0.14, 'Cash', 14, 'Thursday', 22, 8, 'Yes', 'Spring', 'Yes', 51.38),
(965251, 59, 6108, 123, 'Location C', '2021-06-29 05:37:10', 2, 0.15, 'Credit Card', 6, 'Thursday', 15, 11, 'Yes', 'Spring', 'No', 16.28),
(115377, 60, 83, 631, 'Location B', '2020-07-23 23:46:36', 5, 0.34, 'Debit Card', 5, 'Sunday', 15, 6, 'No', 'Fall', 'No', 75.38),
(826251, 61, 9609, 632, 'Location C', '2021-06-29 15:15:34', 1, 0.44, 'Mobile Payment', 15, 'Saturday', 28, 8, 'No', 'Fall', 'Yes', 13.62),
(474880, 62, 3188, 801, 'Location A', '2021-08-28 04:55:00', 5, 0.22, 'Mobile Payment', 8, 'Wednesday', 26, 10, 'Yes', 'Summer', 'Yes', 67.36),
(463311, 63, 7581, 207, 'Location C', '2021-04-14 09:05:24', 7, 0.34, 'Mobile Payment', 21, 'Tuesday', 3, 8, 'Yes', 'Spring', 'No', 81.24),
(762617, 64, 921, 66, 'Location C', '2021-04-25 08:04:47', 2, 0.33, 'Cash', 7, 'Wednesday', 30, 10, 'No', 'Fall', 'No', 15.21),
(950120, 65, 7151, 388, 'Location A', '2021-11-26 19:49:02', 9, 0.28, 'Debit Card', 10, 'Monday', 30, 3, 'Yes', 'Summer', 'No', 8.24),
(698299, 66, 6224, 305, 'Location C', '2021-02-02 16:52:49', 2, 0.03, 'Debit Card', 20, 'Tuesday', 35, 2, 'No', 'Fall', 'No', 17.04),
(665356, 67, 5134, 689, 'Location C', '2021-01-06 13:38:44', 5, 0.16, 'Cash', 11, 'Friday', 13, 6, 'No', 'Spring', 'Yes', 74.2),
(918300, 68, 288, 52, 'Location B', '2020-06-28 19:20:03', 1, 0.2, 'Debit Card', 5, 'Monday', 6, 6, 'No', 'Spring', 'Yes', 51.71),
(882162, 69, 5934, 707, 'Location B', '2020-08-06 07:45:12', 4, 0.44, 'Cash', 13, 'Wednesday', 37, 2, 'Yes', 'Summer', 'No', 30.01),
(618082, 70, 5166, 647, 'Location D', '2021-06-06 08:02:33', 4, 0.4, 'Mobile Payment', 6, 'Tuesday', 13, 8, 'No', 'Summer', 'Yes', 91.49),
(404135, 71, 616, 568, 'Location A', '2021-07-19 04:42:57', 5, 0.35, 'Credit Card', 8, 'Saturday', 8, 12, 'Yes', 'Spring', 'No', 31.11),
(808093, 72, 7791, 302, 'Location C', '2021-01-04 01:59:07', 7, 0.07, 'Mobile Payment', 12, 'Friday', 4, 3, 'No', 'Winter', 'No', 14.49),
(301633, 73, 8727, 251, 'Location A', '2020-08-27 04:13:17', 8, 0.48, 'Credit Card', 19, 'Monday', 10, 3, 'No', 'Summer', 'Yes', 62.12),
(80236, 74, 4881, 674, 'Location D', '2021-08-26 20:05:13', 8, 0.06, 'Credit Card', 22, 'Thursday', 7, 3, 'Yes', 'Spring', 'Yes', 31.14),
(932583, 75, 4186, 54, 'Location D', '2021-08-30 04:36:00', 3, 0.24, 'Credit Card', 21, 'Saturday', 12, 6, 'No', 'Spring', 'Yes', 68.03),
(998223, 76, 6054, 296, 'Location C', '2020-12-09 16:32:21', 2, 0.38, 'Mobile Payment', 10, 'Thursday', 19, 5, 'Yes', 'Fall', 'No', 7.11),
(780035, 77, 1675, 748, 'Location A', '2021-12-16 07:06:15', 3, 0.4, 'Mobile Payment', 1, 'Sunday', 49, 10, 'Yes', 'Winter', 'No', 31.24),
(333702, 78, 6825, 806, 'Location D', '2021-06-12 12:22:52', 7, 0.25, 'Mobile Payment', 4, 'Sunday', 50, 9, 'Yes', 'Winter', 'Yes', 71.11),
(155620, 79, 5553, 354, 'Location C', '2021-11-12 08:53:21', 5, 0.3, 'Credit Card', 5, 'Tuesday', 39, 4, 'No', 'Winter', 'No', 29.21),
(826235, 80, 931, 382, 'Location D', '2021-06-04 01:52:28', 2, 0.11, 'Debit Card', 8, 'Thursday', 29, 4, 'No', 'Winter', 'Yes', 11.09),
(571042, 81, 3064, 209, 'Location B', '2021-10-28 00:40:46', 2, 0.07, 'Debit Card', 20, 'Saturday', 13, 10, 'Yes', 'Winter', 'No', 88.54),
(822466, 82, 9549, 350, 'Location B', '2020-09-05 04:18:38', 3, 0.28, 'Credit Card', 16, 'Thursday', 10, 12, 'Yes', 'Spring', 'Yes', 41.39),
(571703, 83, 856, 459, 'Location D', '2020-08-02 05:50:42', 3, 0.37, 'Credit Card', 1, 'Wednesday', 41, 1, 'Yes', 'Winter', 'No', 65.3),
(148376, 84, 8854, 994, 'Location D', '2020-03-21 15:30:10', 1, 0.33, 'Mobile Payment', 15, 'Thursday', 20, 12, 'Yes', 'Spring', 'Yes', 97.08),
(479531, 85, 7035, 480, 'Location D', '2021-05-08 05:00:07', 2, 0.46, 'Cash', 21, 'Thursday', 29, 5, 'Yes', 'Summer', 'No', 33.1),
(131341, 86, 6919, 618, 'Location B', '2021-04-13 00:56:59', 2, 0.04, 'Mobile Payment', 13, 'Wednesday', 24, 8, 'No', 'Spring', 'No', 62.72),
(904530, 87, 2216, 342, 'Location B', '2021-06-17 22:44:26', 8, 0.06, 'Cash', 11, 'Sunday', 7, 9, 'Yes', 'Spring', 'No', 29.08),
(80068, 88, 5306, 769, 'Location C', '2020-06-07 19:01:31', 3, 0.41, 'Cash', 5, 'Sunday', 46, 2, 'Yes', 'Spring', 'No', 57.7),
(498405, 89, 9299, 278, 'Location D', '2020-11-21 12:04:39', 8, 0.07, 'Debit Card', 18, 'Tuesday', 24, 4, 'Yes', 'Summer', 'Yes', 39.32),
(254168, 90, 3249, 241, 'Location D', '2020-05-22 16:14:20', 3, 0.09, 'Credit Card', 2, 'Sunday', 25, 10, 'No', 'Spring', 'No', 47.93),
(100172, 91, 5253, 432, 'Location A', '2021-03-03 17:58:29', 1, 0.12, 'Credit Card', 2, 'Tuesday', 32, 2, 'No', 'Winter', 'No', 40.63),
(795563, 92, 8534, 543, 'Location B', '2020-02-21 21:15:33', 8, 0.5, 'Debit Card', 5, 'Saturday', 17, 11, 'No', 'Spring', 'Yes', 21.45),
(575073, 93, 642, 684, 'Location D', '2020-01-12 17:54:32', 2, 0.06, 'Cash', 21, 'Tuesday', 35, 5, 'No', 'Fall', 'Yes', 93.3),
(122864, 94, 3653, 806, 'Location A', '2021-05-07 12:22:46', 8, 0.5, 'Debit Card', 6, 'Saturday', 43, 7, 'Yes', 'Fall', 'Yes', 28.36),
(325497, 95, 460, 134, 'Location A', '2020-01-29 14:56:06', 1, 0.16, 'Debit Card', 13, 'Wednesday', 48, 6, 'No', 'Fall', 'Yes', 19.31),
(648235, 96, 9847, 273, 'Location D', '2020-10-01 20:41:37', 6, 0.27, 'Mobile Payment', 14, 'Thursday', 51, 9, 'Yes', 'Summer', 'No', 30.69),
(920111, 97, 9870, 344, 'Location A', '2021-04-01 08:15:19', 3, 0.33, 'Debit Card', 16, 'Tuesday', 15, 2, 'No', 'Spring', 'Yes', 10.69),
(635301, 98, 8929, 139, 'Location C', '2021-03-06 06:35:40', 2, 0.11, 'Debit Card', 1, 'Thursday', 2, 3, 'No', 'Spring', 'No', 39.29),
(237697, 99, 9862, 733, 'Location D', '2021-07-12 12:31:43', 3, 0.49, 'Debit Card', 22, 'Wednesday', 35, 9, 'No', 'Winter', 'No', 14.92),
(958485, 100, 2213, 189, 'Location A', '2021-04-22 18:40:10', 4, 0.27, 'Cash', 4, 'Friday', 17, 6, 'No', 'Winter', 'No', 47.14),
(46889, 101, 8141, 94, 'Location B', '2020-04-16 17:56:31', 8, 0.36, 'Cash', 5, 'Wednesday', 49, 10, 'Yes', 'Spring', 'No', 46.42),
(904765, 102, 8947, 347, 'Location C', '2020-01-03 19:38:44', 8, 0.24, 'Credit Card', 6, 'Wednesday', 51, 6, 'No', 'Spring', 'No', 89.41),
(994029, 103, 5859, 603, 'Location B', '2020-12-24 22:22:40', 2, 0.43, 'Mobile Payment', 21, 'Thursday', 43, 2, 'No', 'Summer', 'Yes', 3.99),
(629684, 104, 735, 712, 'Location A', '2021-03-29 13:34:48', 8, 0.39, 'Credit Card', 19, 'Thursday', 8, 12, 'Yes', 'Winter', 'Yes', 4.43),
(30566, 105, 881, 973, 'Location A', '2021-02-21 12:16:19', 4, 0.27, 'Mobile Payment', 8, 'Friday', 52, 4, 'No', 'Fall', 'No', 37.5),
(488920, 106, 1044, 568, 'Location C', '2020-12-26 23:00:55', 9, 0.45, 'Cash', 0, 'Wednesday', 25, 8, 'Yes', 'Winter', 'No', 13.1),
(518140, 107, 6049, 757, 'Location B', '2021-09-08 10:26:19', 2, 0.12, 'Mobile Payment', 17, 'Sunday', 30, 11, 'No', 'Spring', 'Yes', 90.82),
(176994, 108, 3833, 193, 'Location D', '2021-07-18 16:32:55', 9, 0.34, 'Cash', 21, 'Monday', 43, 7, 'Yes', 'Fall', 'No', 87.48),
(309031, 109, 5806, 8, 'Location C', '2021-05-25 09:36:46', 9, 0.15, 'Cash', 13, 'Thursday', 5, 4, 'No', 'Winter', 'Yes', 89.62),
(841820, 110, 2457, 345, 'Location A', '2021-02-17 03:58:22', 1, 0.45, 'Cash', 5, 'Monday', 19, 10, 'No', 'Fall', 'No', 44.31),
(247684, 111, 7291, 191, 'Location C', '2021-10-16 19:50:55', 7, 0.29, 'Mobile Payment', 2, 'Thursday', 13, 8, 'No', 'Spring', 'No', 32.49),
(390867, 112, 8010, 94, 'Location B', '2021-09-09 20:54:42', 6, 0.28, 'Cash', 12, 'Thursday', 45, 3, 'Yes', 'Spring', 'No', 50.71),
(271255, 113, 6486, 500, 'Location C', '2021-09-25 21:15:47', 9, 0.1, 'Mobile Payment', 18, 'Tuesday', 13, 6, 'No', 'Winter', 'No', 17.35),
(990418, 114, 2593, 138, 'Location B', '2020-12-08 06:16:39', 9, 0.49, 'Cash', 20, 'Sunday', 35, 5, 'No', 'Fall', 'No', 77.57),
(732408, 115, 7307, 725, 'Location A', '2020-02-02 15:03:17', 7, 0.44, 'Mobile Payment', 4, 'Sunday', 33, 1, 'Yes', 'Winter', 'No', 71.38),
(203021, 116, 4103, 265, 'Location B', '2020-10-27 23:27:57', 4, 0.1, 'Credit Card', 6, 'Friday', 30, 6, 'No', 'Fall', 'No', 39.55),
(180229, 117, 7077, 29, 'Location D', '2021-05-31 09:42:16', 8, 0.29, 'Mobile Payment', 18, 'Wednesday', 10, 10, 'Yes', 'Spring', 'Yes', 68.7),
(475371, 118, 3767, 329, 'Location C', '2020-10-20 07:10:31', 5, 0.22, 'Cash', 17, 'Friday', 31, 11, 'Yes', 'Winter', 'Yes', 43.13),
(435937, 119, 258, 473, 'Location A', '2020-10-09 21:17:47', 4, 0.23, 'Debit Card', 11, 'Thursday', 4, 10, 'Yes', 'Winter', 'No', 70.72),
(979242, 120, 5052, 859, 'Location A', '2021-08-04 10:51:20', 9, 0.07, 'Cash', 22, 'Friday', 34, 8, 'Yes', 'Spring', 'Yes', 54.57),
(25795, 121, 6295, 989, 'Location D', '2020-08-26 06:32:20', 7, 0.37, 'Mobile Payment', 4, 'Wednesday', 51, 11, 'No', 'Spring', 'No', 46.91),
(853979, 122, 7392, 776, 'Location B', '2021-10-15 03:58:48', 9, 0.24, 'Mobile Payment', 17, 'Thursday', 39, 9, 'Yes', 'Winter', 'No', 95.51),
(897417, 123, 5392, 718, 'Location B', '2021-04-02 02:04:02', 2, 0.05, 'Credit Card', 19, 'Sunday', 43, 12, 'No', 'Fall', 'Yes', 68.91),
(328716, 124, 7113, 187, 'Location A', '2021-10-30 21:40:28', 5, 0.25, 'Mobile Payment', 16, 'Thursday', 48, 8, 'No', 'Spring', 'No', 91.25),
(67538, 125, 8757, 748, 'Location B', '2020-07-08 21:15:40', 2, 0.39, 'Cash', 21, 'Wednesday', 22, 1, 'No', 'Spring', 'Yes', 54.06),
(83949, 126, 7061, 837, 'Location A', '2021-02-11 23:34:50', 6, 0.41, 'Credit Card', 15, 'Saturday', 1, 7, 'No', 'Summer', 'Yes', 71.44),
(572637, 127, 8348, 419, 'Location C', '2021-05-30 07:10:36', 5, 0.0, 'Credit Card', 9, 'Tuesday', 49, 6, 'Yes', 'Winter', 'No', 21.98),
(237227, 128, 2900, 296, 'Location C', '2021-02-11 19:18:34', 8, 0.41, 'Mobile Payment', 18, 'Thursday', 5, 9, 'Yes', 'Winter', 'No', 77.98),
(759134, 129, 8378, 258, 'Location D', '2021-12-13 03:34:30', 3, 0.04, 'Debit Card', 6, 'Thursday', 33, 6, 'Yes', 'Spring', 'Yes', 84.81),
(726061, 130, 2913, 100, 'Location B', '2021-08-10 13:15:02', 9, 0.11, 'Mobile Payment', 15, 'Friday', 45, 1, 'No', 'Winter', 'No', 4.13),
(834742, 131, 8768, 745, 'Location A', '2020-04-24 22:53:08', 3, 0.38, 'Debit Card', 1, 'Tuesday', 42, 3, 'No', 'Winter', 'No', 80.4),
(367249, 132, 2574, 238, 'Location B', '2021-12-15 05:13:20', 4, 0.33, 'Cash', 13, 'Saturday', 11, 3, 'Yes', 'Spring', 'Yes', 83.53),
(49296, 133, 7152, 850, 'Location B', '2020-04-04 04:51:10', 8, 0.17, 'Cash', 22, 'Wednesday', 46, 5, 'No', 'Fall', 'No', 44.54),
(606870, 134, 83, 739, 'Location C', '2021-02-13 15:31:28', 4, 0.12, 'Cash', 5, 'Tuesday', 34, 3, 'No', 'Fall', 'No', 38.28),
(624617, 135, 100, 613, 'Location C', '2021-03-09 04:28:26', 4, 0.44, 'Mobile Payment', 9, 'Saturday', 23, 1, 'No', 'Summer', 'Yes', 16.65),
(457729, 136, 5647, 26, 'Location A', '2020-12-25 08:33:19', 8, 0.28, 'Debit Card', 22, 'Wednesday', 20, 6, 'No', 'Fall', 'No', 8.45),
(250710, 137, 6698, 81, 'Location D', '2020-08-12 19:56:31', 6, 0.37, 'Cash', 21, 'Tuesday', 38, 11, 'Yes', 'Spring', 'Yes', 81.4),
(307058, 138, 9463, 825, 'Location C', '2020-06-05 00:28:56', 9, 0.1, 'Credit Card', 11, 'Saturday', 47, 7, 'No', 'Spring', 'No', 10.88),
(433382, 139, 8637, 365, 'Location C', '2020-10-28 14:12:08', 5, 0.39, 'Mobile Payment', 0, 'Thursday', 11, 11, 'Yes', 'Summer', 'No', 30.91),
(870865, 140, 8464, 973, 'Location D', '2021-07-31 23:18:41', 7, 0.28, 'Debit Card', 23, 'Saturday', 41, 1, 'Yes', 'Fall', 'No', 52.47),
(616037, 141, 4823, 574, 'Location D', '2021-02-14 13:23:19', 2, 0.4, 'Debit Card', 20, 'Tuesday', 11, 5, 'Yes', 'Winter', 'Yes', 4.57),
(207902, 142, 5413, 392, 'Location B', '2021-04-02 05:06:45', 7, 0.3, 'Cash', 20, 'Tuesday', 7, 11, 'No', 'Fall', 'Yes', 21.2),
(707622, 143, 7782, 68, 'Location A', '2021-03-04 06:38:38', 1, 0.37, 'Cash', 23, 'Sunday', 11, 12, 'Yes', 'Spring', 'No', 97.39),
(855532, 144, 9466, 283, 'Location A', '2020-02-13 08:54:43', 6, 0.5, 'Credit Card', 12, 'Saturday', 40, 4, 'No', 'Fall', 'No', 29.08),
(622830, 145, 3697, 508, 'Location C', '2020-03-11 09:33:41', 7, 0.21, 'Mobile Payment', 20, 'Thursday', 31, 6, 'Yes', 'Summer', 'Yes', 1.08),
(566489, 146, 3946, 891, 'Location C', '2020-09-24 08:56:19', 1, 0.08, 'Cash', 19, 'Tuesday', 11, 7, 'Yes', 'Spring', 'Yes', 37.74),
(289767, 147, 8594, 739, 'Location B', '2021-11-06 07:35:42', 4, 0.32, 'Debit Card', 10, 'Thursday', 8, 4, 'No', 'Summer', 'No', 90.21),
(558959, 148, 1877, 577, 'Location C', '2020-03-06 21:43:38', 6, 0.18, 'Mobile Payment', 16, 'Saturday', 9, 10, 'Yes', 'Summer', 'Yes', 72.92),
(408007, 149, 1082, 849, 'Location A', '2021-08-27 05:45:17', 5, 0.07, 'Cash', 11, 'Tuesday', 2, 2, 'Yes', 'Spring', 'No', 99.74);

-- ============================================================
-- DATABASE 4 : retail_3nf  (Third Normal Form)
-- Changes from 2NF — transitive dependencies removed:
--   customer_zip_code → customer_city, customer_state
--   store_zip_code    → store_city, store_state
--     Fix: new locations table (zip is the real determinant)
--   Aggregate customer stats depend on transaction history,
--   not directly on customer identity
--     Fix: separate customer_stats table
--   transaction_date → day_of_week, week_of_year, month_of_year,
--   season, holiday_season, weekend
--     Fix: new date_dim table
-- ============================================================
CREATE DATABASE retail_3nf;
USE retail_3nf;

-- locations: zip_code determines city and state (shared by customers & stores)
CREATE TABLE locations (
    zip_code VARCHAR(20) PRIMARY KEY,
    city     VARCHAR(50),
    state    VARCHAR(50)
);

INSERT INTO locations (zip_code, city, state) VALUES
('37848', 'City D', 'State Y'),
('88500', 'City D', 'State Y'),
('44896', 'City A', 'State X'),
('30046', 'City C', 'State X'),
('11816', 'City B', 'State X'),
('26169', 'City A', 'State Y'),
('78604', 'City A', 'State Y'),
('22667', 'City B', 'State Z'),
('17760', 'City B', 'State Z'),
('87843', 'City C', 'State X'),
('54549', 'City D', 'State Z'),
('72623', 'City D', 'State X'),
('76235', 'City D', 'State X'),
('87220', 'City B', 'State Z'),
('52863', 'City B', 'State Y'),
('72175', 'City A', 'State Z'),
('65537', 'City C', 'State Y'),
('58487', 'City A', 'State X'),
('43331', 'City C', 'State X'),
('17320', 'City C', 'State Z'),
('11562', 'City C', 'State Z'),
('44818', 'City D', 'State X'),
('93685', 'City A', 'State X'),
('94638', 'City B', 'State X'),
('32141', 'City D', 'State Y'),
('20909', 'City A', 'State Y'),
('80781', 'City C', 'State Y'),
('32981', 'City C', 'State Y'),
('70478', 'City D', 'State Z'),
('44274', 'City C', 'State Z'),
('46924', 'City A', 'State Z'),
('77423', 'City C', 'State Y'),
('40401', 'City D', 'State Z'),
('10769', 'City B', 'State Z'),
('52762', 'City D', 'State X'),
('17676', 'City C', 'State Z'),
('38197', 'City A', 'State X'),
('94703', 'City B', 'State X'),
('47478', 'City D', 'State Y'),
('33471', 'City C', 'State Z'),
('74500', 'City D', 'State Y'),
('96882', 'City D', 'State Y'),
('69058', 'City C', 'State Z'),
('29779', 'City D', 'State Y'),
('58301', 'City A', 'State Z'),
('59816', 'City B', 'State Z'),
('21585', 'City C', 'State Z'),
('35886', 'City A', 'State Z'),
('80677', 'City A', 'State Z'),
('13509', 'City C', 'State X'),
('79310', 'City D', 'State Z'),
('42779', 'City D', 'State Y'),
('63089', 'City A', 'State X'),
('18030', 'City C', 'State Z'),
('64368', 'City C', 'State Z'),
('51930', 'City C', 'State Z'),
('49343', 'City C', 'State Z'),
('11267', 'City D', 'State X'),
('66903', 'City C', 'State Y'),
('51517', 'City A', 'State Z'),
('67111', 'City C', 'State Y'),
('31830', 'City D', 'State Y'),
('61623', 'City D', 'State X'),
('39063', 'City B', 'State Z'),
('33297', 'City B', 'State Z'),
('67879', 'City A', 'State Z'),
('26320', 'City D', 'State X'),
('73769', 'City B', 'State Y'),
('94542', 'City A', 'State Y'),
('27674', 'City D', 'State Z'),
('28124', 'City D', 'State X'),
('13128', 'City D', 'State X'),
('32593', 'City B', 'State Y'),
('32473', 'City C', 'State Y'),
('55973', 'City B', 'State Z'),
('62571', 'City D', 'State Z'),
('62306', 'City D', 'State Y'),
('42707', 'City A', 'State Y'),
('26972', 'City C', 'State X'),
('57351', 'City A', 'State Y'),
('17351', 'City D', 'State Y'),
('20121', 'City D', 'State Y'),
('67043', 'City A', 'State X'),
('64985', 'City C', 'State Y'),
('62751', 'City D', 'State Y'),
('24877', 'City A', 'State Z'),
('38995', 'City C', 'State X'),
('96315', 'City C', 'State Y'),
('66432', 'City B', 'State Y'),
('61544', 'City B', 'State X'),
('49394', 'City C', 'State Z'),
('85895', 'City C', 'State Y'),
('64680', 'City D', 'State X'),
('80680', 'City A', 'State Y'),
('10997', 'City A', 'State X'),
('53852', 'City C', 'State X'),
('43560', 'City A', 'State X'),
('73157', 'City D', 'State Y'),
('71882', 'City B', 'State Y'),
('57827', 'City C', 'State Z'),
('24662', 'City C', 'State Z'),
('10303', 'City D', 'State Y'),
('90106', 'City B', 'State X'),
('69563', 'City D', 'State X'),
('73957', 'City C', 'State Z'),
('32899', 'City A', 'State Y'),
('78757', 'City D', 'State X'),
('99542', 'City C', 'State Z'),
('55287', 'City C', 'State Y'),
('77520', 'City C', 'State X'),
('70894', 'City D', 'State X'),
('70257', 'City A', 'State X'),
('10347', 'City D', 'State Z'),
('16969', 'City B', 'State Z'),
('39795', 'City B', 'State Y'),
('47559', 'City A', 'State Z'),
('87812', 'City A', 'State Z'),
('85311', 'City A', 'State Z'),
('98831', 'City B', 'State Y'),
('13142', 'City C', 'State Z'),
('74012', 'City D', 'State Z'),
('48851', 'City B', 'State Z'),
('49612', 'City B', 'State X'),
('93785', 'City B', 'State Y'),
('59175', 'City D', 'State X'),
('46261', 'City B', 'State Z'),
('10545', 'City D', 'State Z'),
('81817', 'City C', 'State Y'),
('42205', 'City B', 'State Y'),
('51473', 'City D', 'State Y'),
('59026', 'City C', 'State Z'),
('29877', 'City C', 'State Z'),
('63036', 'City C', 'State X'),
('15186', 'City D', 'State X'),
('60429', 'City C', 'State X'),
('47637', 'City D', 'State X'),
('26009', 'City A', 'State X'),
('73517', 'City B', 'State Y'),
('88376', 'City A', 'State Y'),
('44782', 'City C', 'State X'),
('51383', 'City B', 'State X'),
('29311', 'City D', 'State Y'),
('64436', 'City D', 'State Y'),
('23632', 'City B', 'State Y'),
('19184', 'City A', 'State Z'),
('76892', 'City C', 'State Y'),
('14576', 'City C', 'State X'),
('52230', 'City D', 'State Z'),
('72244', 'City C', 'State Y'),
('68310', 'City A', 'State X'),
('78941', 'City B', 'State Z'),
('85269', 'City D', 'State Z'),
('14018', 'City C', 'State X'),
('84503', 'City B', 'State X'),
('37334', 'City C', 'State X'),
('40441', 'City B', 'State Y'),
('24625', 'City D', 'State X'),
('99033', 'City B', 'State Z'),
('82567', 'City C', 'State Z'),
('26935', 'City A', 'State Z'),
('16272', 'City B', 'State X'),
('88996', 'City B', 'State Y'),
('23663', 'City B', 'State Y'),
('69226', 'City A', 'State Z'),
('41100', 'City C', 'State Y'),
('14455', 'City B', 'State X'),
('47355', 'City A', 'State X'),
('98290', 'City A', 'State X'),
('86461', 'City B', 'State Z'),
('73566', 'City A', 'State Z'),
('94018', 'City B', 'State Z'),
('76538', 'City B', 'State Z'),
('45889', 'City C', 'State Y'),
('12977', 'City C', 'State X'),
('61913', 'City A', 'State Y'),
('69918', 'City C', 'State X'),
('30431', 'City C', 'State X'),
('26283', 'City C', 'State Z'),
('73620', 'City C', 'State Y'),
('93181', 'City C', 'State X'),
('41040', 'City C', 'State Y'),
('62434', 'City A', 'State Y'),
('56439', 'City D', 'State Z'),
('28273', 'City D', 'State Z'),
('36460', 'City A', 'State Z'),
('45715', 'City A', 'State Z'),
('98097', 'City C', 'State X'),
('26310', 'City D', 'State Z'),
('39789', 'City C', 'State X'),
('88008', 'City C', 'State X'),
('95833', 'City B', 'State X'),
('16756', 'City D', 'State X'),
('92325', 'City A', 'State Y'),
('69766', 'City A', 'State Z'),
('76043', 'City A', 'State Y'),
('52770', 'City B', 'State Z'),
('34440', 'City B', 'State Z'),
('57429', 'City B', 'State Z'),
('40643', 'City A', 'State X'),
('22296', 'City C', 'State Y'),
('25576', 'City A', 'State Y'),
('58941', 'City C', 'State X'),
('82395', 'City A', 'State X'),
('23739', 'City B', 'State X'),
('53988', 'City D', 'State Y'),
('82286', 'City B', 'State Y'),
('17557', 'City B', 'State Z'),
('90086', 'City A', 'State Z'),
('40037', 'City A', 'State X'),
('70663', 'City A', 'State Z'),
('54445', 'City D', 'State X'),
('55937', 'City B', 'State Y'),
('41707', 'City C', 'State Z'),
('18996', 'City D', 'State Y'),
('59599', 'City B', 'State Y'),
('14545', 'City A', 'State Z'),
('57747', 'City B', 'State Y'),
('55019', 'City D', 'State X'),
('86630', 'City C', 'State X'),
('13533', 'City D', 'State Z'),
('72249', 'City A', 'State X'),
('87890', 'City C', 'State Z'),
('84392', 'City C', 'State X'),
('76595', 'City D', 'State Z'),
('39294', 'City A', 'State Y'),
('40442', 'City C', 'State Z'),
('90808', 'City D', 'State X'),
('40106', 'City A', 'State X'),
('46654', 'City A', 'State Z'),
('25824', 'City B', 'State Y'),
('90881', 'City B', 'State Z'),
('71067', 'City D', 'State Z'),
('51370', 'City C', 'State Z'),
('92097', 'City A', 'State X'),
('76247', 'City C', 'State Y'),
('84175', 'City C', 'State Z'),
('37177', 'City D', 'State Y'),
('29308', 'City D', 'State Z'),
('69001', 'City B', 'State X'),
('33308', 'City C', 'State Y'),
('23240', 'City D', 'State X'),
('28691', 'City D', 'State Y'),
('97988', 'City C', 'State Z'),
('70884', 'City A', 'State Y'),
('55966', 'City B', 'State Y'),
('17373', 'City C', 'State Y'),
('80279', 'City C', 'State Z'),
('13435', 'City A', 'State Z'),
('61138', 'City A', 'State X'),
('45418', 'City A', 'State X'),
('66719', 'City A', 'State X'),
('90077', 'City C', 'State Z'),
('15736', 'City D', 'State Z'),
('35522', 'City C', 'State X'),
('95408', 'City D', 'State Y'),
('27097', 'City A', 'State Z'),
('35890', 'City A', 'State Y'),
('32784', 'City B', 'State Y'),
('19124', 'City B', 'State X'),
('71661', 'City C', 'State Y'),
('49009', 'City A', 'State Z'),
('91892', 'City C', 'State Y'),
('52282', 'City C', 'State X'),
('77627', 'City A', 'State Y'),
('54241', 'City A', 'State X'),
('50249', 'City D', 'State Z'),
('32155', 'City A', 'State Y'),
('81767', 'City A', 'State Z'),
('85307', 'City B', 'State X'),
('65950', 'City A', 'State Z'),
('28201', 'City A', 'State X'),
('41439', 'City B', 'State X'),
('95389', 'City B', 'State X'),
('53248', 'City C', 'State Y'),
('49849', 'City B', 'State Z'),
('31866', 'City A', 'State Y'),
('29639', 'City C', 'State Z'),
('60522', 'City C', 'State Z'),
('35497', 'City B', 'State X'),
('30086', 'City A', 'State Z'),
('31564', 'City D', 'State Z'),
('64277', 'City D', 'State Y'),
('80810', 'City A', 'State Y'),
('81332', 'City C', 'State Y'),
('45173', 'City C', 'State X'),
('24669', 'City B', 'State X'),
('65308', 'City A', 'State X'),
('19562', 'City B', 'State Z'),
('44578', 'City C', 'State Z'),
('26082', 'City D', 'State Z'),
('54359', 'City A', 'State X'),
('29978', 'City C', 'State Y'),
('67790', 'City A', 'State X'),
('58599', 'City C', 'State Z'),
('94201', 'City B', 'State X'),
('37042', 'City A', 'State Z'),
('52494', 'City A', 'State X'),
('30935', 'City A', 'State X');

-- customers: core identity attributes only; zip-derived city/state removed
CREATE TABLE customers (
    customer_id         INT PRIMARY KEY,
    age                 INT,
    gender              VARCHAR(20),
    income_bracket      ENUM('High','Medium','Low'),
    loyalty_program     ENUM('Yes','No'),
    membership_years    INT,
    churned             ENUM('Yes','No'),
    marital_status      VARCHAR(20),
    number_of_children  INT,
    education_level     VARCHAR(30),
    occupation          VARCHAR(30),
    customer_zip_code   VARCHAR(20),
    preferred_store     VARCHAR(30),
    email_subscriptions ENUM('Yes','No'),
    app_usage           VARCHAR(20),
    FOREIGN KEY (customer_zip_code) REFERENCES locations(zip_code)
);

INSERT INTO customers (customer_id, age, gender, income_bracket, loyalty_program, membership_years, churned, marital_status, number_of_children, education_level, occupation, customer_zip_code, preferred_store, email_subscriptions, app_usage) VALUES
(1, 56, 'Other', 'High', 'No', 0, 'No', 'Divorced', 3, 'Bachelor''s', 'Self-Employed', 37848, 'Location A', 'No', 'High'),
(2, 69, 'Female', 'Medium', 'No', 2, 'No', 'Married', 2, 'PhD', 'Unemployed', 44896, 'Location C', 'No', 'High'),
(3, 46, 'Female', 'Low', 'No', 5, 'No', 'Married', 3, 'Bachelor''s', 'Self-Employed', 11816, 'Location B', 'Yes', 'Low'),
(4, 32, 'Female', 'Low', 'No', 0, 'No', 'Divorced', 2, 'Master''s', 'Employed', 78604, 'Location B', 'No', 'Low'),
(5, 60, 'Female', 'Low', 'Yes', 7, 'Yes', 'Divorced', 2, 'Bachelor''s', 'Employed', 17760, 'Location B', 'No', 'Medium'),
(6, 25, 'Other', 'Medium', 'Yes', 4, 'Yes', 'Divorced', 0, 'Bachelor''s', 'Unemployed', 54549, 'Location C', 'Yes', 'Medium'),
(7, 78, 'Male', 'High', 'No', 0, 'No', 'Single', 2, 'Master''s', 'Retired', 76235, 'Location B', 'No', 'Medium'),
(8, 38, 'Other', 'Low', 'Yes', 2, 'No', 'Married', 1, 'Master''s', 'Employed', 52863, 'Location D', 'No', 'Medium'),
(9, 56, 'Female', 'Low', 'No', 0, 'No', 'Single', 4, 'PhD', 'Self-Employed', 65537, 'Location D', 'No', 'Medium'),
(10, 75, 'Male', 'Medium', 'No', 3, 'No', 'Married', 2, 'High School', 'Self-Employed', 43331, 'Location A', 'No', 'Medium'),
(11, 36, 'Female', 'Low', 'No', 1, 'No', 'Divorced', 1, 'Bachelor''s', 'Retired', 11562, 'Location D', 'No', 'High'),
(12, 40, 'Female', 'High', 'No', 2, 'No', 'Single', 0, 'High School', 'Employed', 93685, 'Location A', 'No', 'High'),
(13, 28, 'Other', 'Medium', 'Yes', 7, 'No', 'Single', 2, 'Master''s', 'Unemployed', 32141, 'Location C', 'No', 'Medium'),
(14, 28, 'Male', 'Low', 'No', 6, 'Yes', 'Single', 3, 'Master''s', 'Employed', 80781, 'Location C', 'No', 'High'),
(15, 41, 'Male', 'Medium', 'No', 7, 'No', 'Divorced', 3, 'PhD', 'Employed', 70478, 'Location B', 'Yes', 'High'),
(16, 70, 'Male', 'Medium', 'No', 9, 'Yes', 'Divorced', 4, 'High School', 'Retired', 46924, 'Location C', 'No', 'Low'),
(17, 53, 'Female', 'Medium', 'Yes', 9, 'Yes', 'Divorced', 1, 'Bachelor''s', 'Retired', 40401, 'Location B', 'No', 'Low'),
(18, 57, 'Male', 'Low', 'No', 6, 'No', 'Divorced', 0, 'High School', 'Employed', 52762, 'Location C', 'Yes', 'High'),
(19, 41, 'Other', 'Medium', 'No', 9, 'Yes', 'Divorced', 0, 'Bachelor''s', 'Employed', 38197, 'Location D', 'Yes', 'High'),
(20, 20, 'Male', 'Low', 'No', 7, 'No', 'Single', 3, 'PhD', 'Unemployed', 47478, 'Location D', 'No', 'High'),
(21, 39, 'Female', 'High', 'Yes', 9, 'Yes', 'Divorced', 0, 'PhD', 'Employed', 74500, 'Location D', 'Yes', 'High'),
(22, 70, 'Male', 'High', 'No', 8, 'No', 'Divorced', 0, 'Bachelor''s', 'Employed', 69058, 'Location D', 'Yes', 'Medium'),
(23, 19, 'Other', 'Low', 'No', 1, 'No', 'Divorced', 1, 'High School', 'Unemployed', 58301, 'Location A', 'Yes', 'High'),
(24, 41, 'Male', 'Low', 'Yes', 8, 'No', 'Single', 0, 'High School', 'Retired', 21585, 'Location C', 'Yes', 'Low'),
(25, 61, 'Female', 'Medium', 'No', 9, 'Yes', 'Single', 4, 'PhD', 'Unemployed', 80677, 'Location B', 'Yes', 'Medium'),
(26, 47, 'Male', 'High', 'No', 4, 'Yes', 'Single', 0, 'High School', 'Retired', 79310, 'Location B', 'No', 'High'),
(27, 55, 'Other', 'Low', 'No', 8, 'Yes', 'Married', 3, 'High School', 'Self-Employed', 63089, 'Location C', 'No', 'Medium'),
(28, 19, 'Other', 'Low', 'Yes', 0, 'No', 'Married', 4, 'PhD', 'Self-Employed', 64368, 'Location D', 'Yes', 'Low'),
(29, 77, 'Male', 'Low', 'No', 7, 'No', 'Single', 1, 'Bachelor''s', 'Retired', 49343, 'Location B', 'Yes', 'Medium'),
(30, 38, 'Female', 'Low', 'Yes', 5, 'No', 'Divorced', 2, 'High School', 'Unemployed', 66903, 'Location C', 'Yes', 'Low'),
(31, 50, 'Male', 'Low', 'Yes', 4, 'Yes', 'Married', 4, 'PhD', 'Self-Employed', 67111, 'Location B', 'No', 'Low'),
(32, 29, 'Other', 'Medium', 'No', 3, 'No', 'Married', 0, 'Bachelor''s', 'Employed', 61623, 'Location B', 'No', 'High'),
(33, 75, 'Other', 'High', 'No', 9, 'Yes', 'Single', 0, 'High School', 'Self-Employed', 33297, 'Location D', 'No', 'Low'),
(34, 39, 'Female', 'High', 'Yes', 0, 'Yes', 'Divorced', 0, 'Master''s', 'Unemployed', 26320, 'Location D', 'No', 'Low'),
(35, 78, 'Other', 'Low', 'No', 1, 'No', 'Single', 3, 'Bachelor''s', 'Employed', 94542, 'Location B', 'Yes', 'Low'),
(36, 61, 'Other', 'Low', 'Yes', 0, 'Yes', 'Married', 4, 'Bachelor''s', 'Self-Employed', 28124, 'Location B', 'Yes', 'High'),
(37, 42, 'Male', 'Low', 'No', 3, 'Yes', 'Married', 3, 'High School', 'Retired', 32593, 'Location C', 'Yes', 'Low'),
(38, 66, 'Other', 'High', 'No', 0, 'Yes', 'Married', 1, 'PhD', 'Employed', 55973, 'Location B', 'No', 'High'),
(39, 44, 'Male', 'Medium', 'No', 4, 'Yes', 'Divorced', 2, 'High School', 'Unemployed', 62306, 'Location B', 'No', 'High'),
(40, 76, 'Other', 'High', 'Yes', 6, 'No', 'Single', 4, 'Master''s', 'Retired', 26972, 'Location A', 'Yes', 'Medium'),
(41, 59, 'Male', 'High', 'No', 2, 'No', 'Married', 2, 'PhD', 'Employed', 17351, 'Location B', 'Yes', 'Medium'),
(42, 45, 'Male', 'High', 'Yes', 4, 'Yes', 'Married', 2, 'Master''s', 'Self-Employed', 67043, 'Location A', 'No', 'Medium'),
(43, 77, 'Other', 'High', 'Yes', 3, 'No', 'Single', 1, 'PhD', 'Self-Employed', 62751, 'Location A', 'No', 'High'),
(44, 33, 'Other', 'Medium', 'Yes', 8, 'Yes', 'Divorced', 3, 'PhD', 'Employed', 38995, 'Location C', 'Yes', 'Medium'),
(45, 32, 'Female', 'High', 'No', 1, 'No', 'Single', 4, 'Master''s', 'Unemployed', 66432, 'Location A', 'Yes', 'Medium'),
(46, 79, 'Female', 'High', 'Yes', 3, 'No', 'Married', 1, 'Master''s', 'Unemployed', 49394, 'Location A', 'No', 'Medium'),
(47, 79, 'Male', 'Low', 'Yes', 5, 'No', 'Married', 0, 'PhD', 'Self-Employed', 64680, 'Location B', 'No', 'Medium'),
(48, 64, 'Male', 'Low', 'No', 3, 'Yes', 'Single', 0, 'PhD', 'Unemployed', 10997, 'Location A', 'Yes', 'High'),
(49, 79, 'Other', 'Low', 'No', 9, 'No', 'Married', 0, 'PhD', 'Self-Employed', 43560, 'Location C', 'Yes', 'High'),
(50, 68, 'Male', 'Medium', 'Yes', 0, 'No', 'Single', 1, 'PhD', 'Employed', 71882, 'Location D', 'No', 'High'),
(51, 61, 'Female', 'Medium', 'Yes', 2, 'No', 'Divorced', 0, 'Master''s', 'Self-Employed', 24662, 'Location A', 'Yes', 'High'),
(52, 72, 'Male', 'Medium', 'Yes', 8, 'Yes', 'Married', 1, 'Master''s', 'Self-Employed', 90106, 'Location B', 'No', 'Medium'),
(53, 69, 'Male', 'High', 'Yes', 5, 'No', 'Married', 1, 'High School', 'Employed', 73957, 'Location A', 'Yes', 'Low'),
(54, 74, 'Male', 'Low', 'No', 9, 'Yes', 'Divorced', 1, 'Bachelor''s', 'Self-Employed', 78757, 'Location A', 'Yes', 'Low'),
(55, 20, 'Male', 'High', 'No', 6, 'No', 'Single', 1, 'Bachelor''s', 'Retired', 55287, 'Location B', 'Yes', 'High'),
(56, 54, 'Female', 'Low', 'No', 1, 'Yes', 'Single', 0, 'Bachelor''s', 'Unemployed', 70894, 'Location A', 'No', 'High'),
(57, 68, 'Other', 'Low', 'Yes', 8, 'No', 'Single', 3, 'High School', 'Retired', 10347, 'Location B', 'Yes', 'High'),
(58, 24, 'Other', 'Low', 'No', 2, 'No', 'Single', 1, 'Master''s', 'Unemployed', 39795, 'Location A', 'Yes', 'Low'),
(59, 38, 'Male', 'High', 'No', 6, 'No', 'Divorced', 0, 'Bachelor''s', 'Retired', 87812, 'Location A', 'Yes', 'Low'),
(60, 26, 'Female', 'High', 'No', 6, 'No', 'Divorced', 2, 'PhD', 'Self-Employed', 98831, 'Location C', 'Yes', 'Low'),
(61, 56, 'Female', 'Medium', 'No', 3, 'Yes', 'Divorced', 3, 'PhD', 'Employed', 74012, 'Location A', 'No', 'High'),
(62, 35, 'Female', 'High', 'No', 5, 'Yes', 'Divorced', 3, 'PhD', 'Unemployed', 49612, 'Location D', 'Yes', 'Medium'),
(63, 21, 'Male', 'High', 'Yes', 2, 'No', 'Divorced', 2, 'Bachelor''s', 'Self-Employed', 59175, 'Location D', 'Yes', 'Low'),
(64, 42, 'Male', 'Medium', 'Yes', 2, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Retired', 10545, 'Location C', 'Yes', 'Medium'),
(65, 77, 'Female', 'Low', 'No', 1, 'No', 'Divorced', 4, 'High School', 'Employed', 42205, 'Location A', 'Yes', 'Medium'),
(66, 31, 'Male', 'Low', 'No', 9, 'Yes', 'Married', 4, 'Bachelor''s', 'Unemployed', 59026, 'Location A', 'No', 'Medium'),
(67, 67, 'Other', 'High', 'Yes', 7, 'Yes', 'Married', 2, 'PhD', 'Employed', 63036, 'Location A', 'Yes', 'Medium'),
(68, 75, 'Other', 'Medium', 'No', 0, 'No', 'Married', 0, 'Bachelor''s', 'Retired', 60429, 'Location B', 'No', 'Low'),
(69, 26, 'Male', 'High', 'Yes', 5, 'No', 'Single', 4, 'High School', 'Retired', 26009, 'Location A', 'No', 'Medium'),
(70, 43, 'Other', 'Medium', 'No', 7, 'Yes', 'Single', 1, 'Master''s', 'Self-Employed', 88376, 'Location A', 'Yes', 'Medium'),
(71, 70, 'Other', 'Low', 'Yes', 9, 'Yes', 'Divorced', 0, 'High School', 'Self-Employed', 51383, 'Location A', 'No', 'High'),
(72, 19, 'Male', 'High', 'Yes', 0, 'No', 'Married', 2, 'PhD', 'Retired', 64436, 'Location C', 'No', 'Medium'),
(73, 37, 'Female', 'Low', 'No', 4, 'Yes', 'Single', 4, 'Bachelor''s', 'Retired', 19184, 'Location A', 'No', 'Low'),
(74, 45, 'Other', 'Medium', 'Yes', 2, 'Yes', 'Single', 4, 'Master''s', 'Self-Employed', 14576, 'Location A', 'Yes', 'Low'),
(75, 64, 'Male', 'High', 'Yes', 3, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Retired', 72244, 'Location D', 'Yes', 'Low'),
(76, 77, 'Male', 'Low', 'Yes', 5, 'Yes', 'Divorced', 1, 'Bachelor''s', 'Retired', 78941, 'Location D', 'No', 'Medium'),
(77, 24, 'Other', 'High', 'No', 8, 'Yes', 'Single', 3, 'Bachelor''s', 'Retired', 14018, 'Location C', 'Yes', 'High'),
(78, 61, 'Other', 'Medium', 'No', 0, 'Yes', 'Divorced', 4, 'Bachelor''s', 'Employed', 37334, 'Location B', 'No', 'Low'),
(79, 78, 'Female', 'High', 'No', 3, 'Yes', 'Divorced', 3, 'Master''s', 'Retired', 24625, 'Location D', 'Yes', 'High'),
(80, 25, 'Other', 'High', 'No', 6, 'No', 'Divorced', 1, 'Bachelor''s', 'Retired', 82567, 'Location A', 'No', 'Low'),
(81, 64, 'Other', 'High', 'No', 1, 'No', 'Married', 1, 'Bachelor''s', 'Self-Employed', 16272, 'Location A', 'Yes', 'Medium'),
(82, 52, 'Other', 'Medium', 'Yes', 4, 'No', 'Married', 2, 'Master''s', 'Self-Employed', 23663, 'Location A', 'No', 'Low'),
(83, 31, 'Female', 'High', 'Yes', 1, 'Yes', 'Married', 2, 'High School', 'Unemployed', 41100, 'Location C', 'No', 'Medium'),
(84, 34, 'Male', 'Medium', 'Yes', 0, 'Yes', 'Divorced', 2, 'PhD', 'Retired', 47355, 'Location C', 'Yes', 'Medium'),
(85, 53, 'Other', 'Low', 'No', 6, 'Yes', 'Single', 0, 'PhD', 'Employed', 86461, 'Location D', 'Yes', 'Low'),
(86, 67, 'Male', 'Low', 'No', 8, 'No', 'Married', 4, 'High School', 'Employed', 94018, 'Location C', 'Yes', 'Medium'),
(87, 57, 'Other', 'Medium', 'Yes', 4, 'Yes', 'Married', 3, 'Bachelor''s', 'Unemployed', 45889, 'Location D', 'No', 'Medium'),
(88, 21, 'Male', 'Low', 'Yes', 7, 'Yes', 'Single', 4, 'Bachelor''s', 'Self-Employed', 61913, 'Location C', 'Yes', 'Low'),
(89, 19, 'Female', 'High', 'Yes', 8, 'Yes', 'Single', 4, 'High School', 'Self-Employed', 30431, 'Location D', 'No', 'Low'),
(90, 79, 'Male', 'Low', 'No', 1, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Employed', 73620, 'Location A', 'Yes', 'High'),
(91, 23, 'Female', 'High', 'Yes', 0, 'No', 'Single', 3, 'PhD', 'Employed', 41040, 'Location C', 'No', 'Medium'),
(92, 71, 'Other', 'High', 'Yes', 9, 'Yes', 'Married', 4, 'Master''s', 'Employed', 56439, 'Location C', 'No', 'Medium'),
(93, 59, 'Other', 'High', 'No', 2, 'Yes', 'Single', 4, 'High School', 'Self-Employed', 36460, 'Location C', 'No', 'Low'),
(94, 21, 'Male', 'Medium', 'Yes', 2, 'No', 'Single', 4, 'Bachelor''s', 'Employed', 98097, 'Location C', 'Yes', 'High'),
(95, 71, 'Female', 'High', 'Yes', 2, 'Yes', 'Single', 2, 'High School', 'Retired', 39789, 'Location A', 'Yes', 'Medium'),
(96, 46, 'Other', 'High', 'No', 1, 'Yes', 'Married', 1, 'Bachelor''s', 'Unemployed', 95833, 'Location B', 'Yes', 'High'),
(97, 35, 'Other', 'Low', 'Yes', 2, 'Yes', 'Divorced', 0, 'PhD', 'Unemployed', 92325, 'Location D', 'No', 'Medium'),
(98, 43, 'Other', 'Medium', 'No', 4, 'No', 'Married', 1, 'Bachelor''s', 'Employed', 76043, 'Location D', 'No', 'Medium'),
(99, 61, 'Male', 'Low', 'Yes', 9, 'No', 'Married', 1, 'Master''s', 'Self-Employed', 34440, 'Location B', 'Yes', 'High'),
(100, 51, 'Male', 'Low', 'Yes', 4, 'Yes', 'Married', 1, 'High School', 'Unemployed', 40643, 'Location B', 'No', 'Low'),
(101, 27, 'Female', 'Medium', 'Yes', 8, 'Yes', 'Single', 2, 'PhD', 'Unemployed', 25576, 'Location A', 'No', 'High'),
(102, 79, 'Other', 'Medium', 'No', 1, 'No', 'Married', 2, 'PhD', 'Unemployed', 82395, 'Location B', 'Yes', 'Medium'),
(103, 53, 'Male', 'High', 'Yes', 1, 'No', 'Divorced', 1, 'Bachelor''s', 'Retired', 53988, 'Location C', 'Yes', 'Low'),
(104, 31, 'Other', 'High', 'No', 2, 'Yes', 'Married', 1, 'PhD', 'Employed', 17557, 'Location A', 'Yes', 'Low'),
(105, 48, 'Other', 'Low', 'Yes', 6, 'No', 'Single', 2, 'Bachelor''s', 'Employed', 40037, 'Location B', 'No', 'Low'),
(106, 65, 'Female', 'High', 'Yes', 7, 'No', 'Single', 2, 'Bachelor''s', 'Self-Employed', 54445, 'Location D', 'Yes', 'High'),
(107, 32, 'Other', 'Low', 'No', 1, 'Yes', 'Married', 0, 'Master''s', 'Self-Employed', 41707, 'Location A', 'No', 'Medium'),
(108, 25, 'Male', 'Low', 'Yes', 8, 'No', 'Married', 1, 'Bachelor''s', 'Employed', 59599, 'Location D', 'No', 'Medium'),
(109, 31, 'Other', 'High', 'No', 0, 'Yes', 'Married', 3, 'Bachelor''s', 'Employed', 57747, 'Location A', 'No', 'Medium'),
(110, 40, 'Female', 'Low', 'No', 4, 'Yes', 'Divorced', 1, 'High School', 'Retired', 86630, 'Location D', 'Yes', 'Medium'),
(111, 77, 'Male', 'Low', 'No', 5, 'Yes', 'Divorced', 1, 'PhD', 'Unemployed', 72249, 'Location A', 'No', 'Low'),
(112, 74, 'Female', 'Medium', 'No', 8, 'Yes', 'Single', 1, 'Bachelor''s', 'Unemployed', 84392, 'Location B', 'No', 'High'),
(113, 79, 'Male', 'Low', 'No', 8, 'No', 'Single', 0, 'Bachelor''s', 'Self-Employed', 39294, 'Location D', 'Yes', 'Medium'),
(114, 57, 'Other', 'High', 'No', 4, 'Yes', 'Divorced', 0, 'Bachelor''s', 'Retired', 90808, 'Location D', 'No', 'High'),
(115, 38, 'Other', 'Medium', 'Yes', 0, 'No', 'Married', 1, 'Bachelor''s', 'Employed', 46654, 'Location C', 'Yes', 'Medium'),
(116, 33, 'Female', 'Low', 'No', 7, 'No', 'Married', 2, 'High School', 'Employed', 90881, 'Location A', 'No', 'High'),
(117, 62, 'Other', 'High', 'Yes', 0, 'Yes', 'Single', 4, 'Master''s', 'Employed', 51370, 'Location B', 'Yes', 'Low'),
(118, 35, 'Male', 'Medium', 'Yes', 0, 'Yes', 'Single', 0, 'Master''s', 'Unemployed', 76247, 'Location B', 'Yes', 'Medium'),
(119, 64, 'Other', 'Medium', 'Yes', 2, 'No', 'Married', 2, 'High School', 'Employed', 37177, 'Location C', 'Yes', 'High'),
(120, 70, 'Male', 'Medium', 'Yes', 6, 'Yes', 'Divorced', 3, 'Bachelor''s', 'Employed', 69001, 'Location A', 'No', 'Medium'),
(121, 41, 'Other', 'High', 'No', 0, 'No', 'Single', 2, 'Bachelor''s', 'Unemployed', 23240, 'Location B', 'No', 'Low'),
(122, 43, 'Female', 'Medium', 'No', 4, 'Yes', 'Divorced', 4, 'High School', 'Employed', 97988, 'Location D', 'No', 'Medium'),
(123, 42, 'Male', 'High', 'Yes', 7, 'Yes', 'Single', 1, 'High School', 'Employed', 55966, 'Location A', 'No', 'Low'),
(124, 77, 'Male', 'Low', 'No', 5, 'No', 'Married', 2, 'Master''s', 'Employed', 80279, 'Location D', 'Yes', 'Medium'),
(125, 77, 'Other', 'Low', 'Yes', 5, 'No', 'Married', 2, 'High School', 'Employed', 61138, 'Location C', 'No', 'Medium'),
(126, 77, 'Other', 'High', 'No', 8, 'No', 'Married', 0, 'Master''s', 'Retired', 66719, 'Location A', 'No', 'Low'),
(127, 62, 'Male', 'Low', 'No', 3, 'No', 'Divorced', 3, 'High School', 'Retired', 15736, 'Location B', 'Yes', 'Medium'),
(128, 58, 'Male', 'Low', 'Yes', 8, 'No', 'Single', 4, 'Bachelor''s', 'Employed', 95408, 'Location A', 'Yes', 'Medium'),
(129, 46, 'Female', 'High', 'Yes', 9, 'No', 'Married', 2, 'Bachelor''s', 'Unemployed', 35890, 'Location A', 'Yes', 'Medium'),
(130, 32, 'Male', 'Low', 'No', 5, 'No', 'Single', 3, 'Master''s', 'Retired', 19124, 'Location B', 'Yes', 'Medium'),
(131, 62, 'Other', 'High', 'Yes', 2, 'No', 'Single', 2, 'Master''s', 'Unemployed', 49009, 'Location D', 'Yes', 'Low'),
(132, 18, 'Female', 'Medium', 'No', 8, 'Yes', 'Married', 3, 'Master''s', 'Self-Employed', 52282, 'Location C', 'No', 'Low'),
(133, 42, 'Male', 'Low', 'Yes', 8, 'No', 'Single', 1, 'PhD', 'Employed', 54241, 'Location C', 'No', 'Medium'),
(134, 24, 'Female', 'Low', 'Yes', 7, 'Yes', 'Married', 0, 'High School', 'Employed', 32155, 'Location D', 'Yes', 'Low'),
(135, 26, 'Male', 'High', 'Yes', 3, 'Yes', 'Divorced', 4, 'High School', 'Unemployed', 85307, 'Location A', 'No', 'Medium'),
(136, 41, 'Male', 'Low', 'No', 0, 'Yes', 'Single', 2, 'Master''s', 'Retired', 28201, 'Location C', 'No', 'Medium'),
(137, 18, 'Female', 'Low', 'No', 5, 'Yes', 'Married', 2, 'Master''s', 'Self-Employed', 95389, 'Location A', 'Yes', 'Low'),
(138, 61, 'Female', 'High', 'Yes', 6, 'Yes', 'Divorced', 1, 'PhD', 'Retired', 49849, 'Location A', 'Yes', 'Low'),
(139, 25, 'Male', 'Medium', 'No', 1, 'No', 'Single', 3, 'PhD', 'Unemployed', 29639, 'Location D', 'Yes', 'Low'),
(140, 41, 'Other', 'Low', 'No', 4, 'Yes', 'Single', 0, 'Master''s', 'Self-Employed', 35497, 'Location D', 'Yes', 'High'),
(141, 28, 'Male', 'Low', 'No', 3, 'No', 'Single', 0, 'PhD', 'Unemployed', 31564, 'Location C', 'No', 'Medium'),
(142, 68, 'Female', 'Medium', 'No', 0, 'No', 'Divorced', 4, 'PhD', 'Retired', 80810, 'Location C', 'No', 'High'),
(143, 34, 'Other', 'Low', 'Yes', 0, 'Yes', 'Married', 1, 'Master''s', 'Self-Employed', 45173, 'Location B', 'Yes', 'Medium'),
(144, 25, 'Other', 'High', 'Yes', 8, 'No', 'Married', 3, 'Master''s', 'Self-Employed', 65308, 'Location C', 'Yes', 'Medium'),
(145, 52, 'Other', 'High', 'No', 7, 'No', 'Married', 0, 'PhD', 'Self-Employed', 44578, 'Location B', 'No', 'Low'),
(146, 52, 'Male', 'Low', 'No', 2, 'No', 'Married', 3, 'PhD', 'Unemployed', 54359, 'Location A', 'Yes', 'Low'),
(147, 50, 'Female', 'Medium', 'No', 0, 'Yes', 'Married', 2, 'Bachelor''s', 'Self-Employed', 67790, 'Location C', 'No', 'High'),
(148, 76, 'Other', 'High', 'No', 8, 'Yes', 'Married', 1, 'Master''s', 'Unemployed', 94201, 'Location C', 'Yes', 'Medium'),
(149, 22, 'Male', 'Low', 'No', 2, 'No', 'Married', 1, 'Master''s', 'Self-Employed', 52494, 'Location B', 'Yes', 'Medium');

-- customer_stats: behavioural aggregates separated from customer identity
CREATE TABLE customer_stats (
    customer_id               INT PRIMARY KEY,
    avg_purchase_value        DECIMAL(10,2),
    purchase_frequency        VARCHAR(20),
    last_purchase_date        DATETIME,
    avg_discount_used         DECIMAL(5,2),
    online_purchases          INT,
    in_store_purchases        INT,
    avg_items_per_transaction DECIMAL(10,2),
    avg_transaction_value     DECIMAL(10,2),
    total_returned_items      INT,
    total_returned_value      DECIMAL(10,2),
    total_sales               DECIMAL(10,2),
    total_transactions        INT,
    total_items_purchased     INT,
    total_discounts_received  DECIMAL(10,2),
    avg_spent_per_category    DECIMAL(10,2),
    max_single_purchase_value DECIMAL(10,2),
    min_single_purchase_value DECIMAL(10,2),
    customer_support_calls    INT,
    website_visits            INT,
    social_media_engagement   VARCHAR(20),
    days_since_last_purchase  INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customer_stats (customer_id, avg_purchase_value, purchase_frequency, last_purchase_date, avg_discount_used, online_purchases, in_store_purchases, avg_items_per_transaction, avg_transaction_value, total_returned_items, total_returned_value, total_sales, total_transactions, total_items_purchased, total_discounts_received, avg_spent_per_category, max_single_purchase_value, min_single_purchase_value, customer_support_calls, website_visits, social_media_engagement, days_since_last_purchase) VALUES
(1, 411.13, 'Weekly', '2021-09-11 04:22:38', 0.02, 55, 86, 8.64, 171.83, 0, 750.4, 563.16, 69, 367, 415.01, 114.28, 679.25, 0.28, 5, 30, 'High', 40),
(2, 268.71, 'Daily', '2021-05-16 12:01:16', 0.33, 48, 2, 9.6, 20.18, 4, 551.6, 7554.57, 8, 475, 801.79, 305.95, 491.56, 4.65, 6, 40, 'Medium', 338),
(3, 246.79, 'Weekly', '2021-02-07 16:47:48', 0.47, 16, 45, 1.55, 55.17, 0, 629.19, 7564.14, 73, 138, 264.31, 426.7, 938.26, 7.3, 2, 89, 'Medium', 61),
(4, 178.92, 'Weekly', '2021-12-30 23:48:26', 0.41, 50, 47, 1.78, 15.79, 3, 346.67, 8125.92, 20, 158, 192.93, 689.58, 644.31, 7.31, 12, 12, 'Low', 42),
(5, 214.06, 'Yearly', '2021-11-02 11:48:25', 0.22, 48, 42, 9.38, 240.03, 2, 979.91, 114.32, 83, 263, 497.26, 715.86, 162.86, 1.92, 3, 31, 'Low', 242),
(6, 498.08, 'Weekly', '2021-09-22 18:23:28', 0.09, 3, 6, 5.36, 52.14, 9, 654.76, 3372.17, 52, 324, 903.91, 34.78, 304.16, 4.52, 4, 80, 'High', 147),
(7, 486.99, 'Monthly', '2021-08-08 21:30:47', 0.0, 40, 84, 3.24, 49.28, 7, 874.15, 1322.64, 58, 76, 911.93, 186.46, 132.03, 4.87, 16, 9, 'High', 191),
(8, 188.97, 'Monthly', '2021-12-31 23:40:55', 0.15, 57, 4, 5.48, 11.62, 3, 761.87, 1716.65, 86, 129, 171.27, 805.17, 836.72, 2.76, 1, 23, 'Medium', 127),
(9, 95.89, 'Daily', '2021-04-16 23:26:21', 0.38, 61, 88, 2.3, 383.94, 3, 717.51, 1358.62, 88, 270, 827.61, 360.27, 888.73, 4.79, 0, 43, 'Medium', 68),
(10, 428.36, 'Yearly', '2021-08-17 06:19:23', 0.49, 25, 6, 8.82, 134.85, 3, 642.23, 6757.7, 74, 70, 74.83, 908.07, 547.2, 7.7, 0, 57, 'High', 309),
(11, 85.82, 'Yearly', '2021-11-13 12:11:26', 0.18, 13, 2, 4.2, 414.24, 1, 490.88, 8484.33, 71, 127, 866.01, 353.94, 131.98, 2.21, 9, 98, 'Medium', 328),
(12, 89.15, 'Daily', '2021-09-11 12:30:17', 0.32, 69, 50, 6.32, 445.87, 4, 10.79, 999.17, 29, 274, 590.86, 66.03, 561.37, 5.25, 3, 62, 'Medium', 230),
(13, 45.89, 'Weekly', '2021-05-03 01:51:33', 0.14, 26, 55, 9.58, 141.05, 7, 167.54, 923.13, 65, 390, 661.85, 476.26, 174.23, 7.55, 9, 22, 'High', 242),
(14, 286.02, 'Yearly', '2021-01-04 14:49:44', 0.3, 95, 81, 8.49, 235.89, 2, 6.54, 4678.45, 11, 52, 240.58, 908.69, 144.89, 6.25, 16, 54, 'Low', 86),
(15, 483.34, 'Daily', '2021-01-11 23:09:33', 0.4, 51, 26, 8.04, 474.91, 1, 670.06, 2768.37, 3, 18, 726.34, 46.8, 869.97, 6.22, 4, 35, 'Low', 303),
(16, 438.19, 'Yearly', '2021-03-15 22:02:13', 0.2, 93, 7, 2.37, 375.92, 6, 46.09, 3992.83, 79, 69, 914.16, 878.53, 310.36, 1.85, 6, 63, 'High', 257),
(17, 41.16, 'Weekly', '2021-11-09 03:08:19', 0.14, 78, 79, 5.06, 344.59, 0, 972.17, 6936.3, 38, 17, 752.52, 509.73, 533.66, 2.74, 15, 10, 'Medium', 69),
(18, 346.51, 'Yearly', '2021-06-16 18:54:43', 0.07, 49, 17, 7.71, 49.8, 3, 991.62, 5689.28, 13, 63, 729.5, 456.12, 317.32, 9.2, 0, 21, 'Medium', 93),
(19, 49.85, 'Weekly', '2021-12-05 12:42:18', 0.03, 53, 96, 4.31, 280.97, 0, 60.55, 3654.8, 66, 258, 976.45, 295.19, 413.9, 8.28, 3, 45, 'Medium', 341),
(20, 431.04, 'Weekly', '2021-07-29 15:58:29', 0.1, 90, 36, 2.9, 138.55, 5, 567.8, 7551.92, 75, 41, 385.76, 948.55, 426.86, 7.48, 8, 65, 'Low', 233),
(21, 312.25, 'Daily', '2021-12-05 04:22:35', 0.32, 26, 76, 3.06, 107.81, 9, 811.28, 9174.37, 23, 478, 242.87, 796.38, 615.03, 5.25, 4, 27, 'High', 185),
(22, 291.88, 'Weekly', '2021-05-02 04:02:48', 0.13, 3, 38, 4.36, 75.13, 8, 305.77, 533.97, 83, 57, 452.71, 897.34, 861.32, 7.32, 5, 76, 'Medium', 192),
(23, 128.13, 'Yearly', '2021-12-08 12:06:34', 0.27, 30, 99, 5.7, 336.76, 3, 234.8, 8820.87, 61, 273, 984.42, 562.15, 744.39, 4.3, 10, 43, 'Medium', 260),
(24, 403.68, 'Daily', '2021-08-25 11:39:25', 0.06, 32, 36, 7.42, 248.58, 9, 796.04, 5456.91, 66, 372, 218.42, 892.43, 378.52, 1.61, 3, 0, 'Medium', 306),
(25, 51.8, 'Weekly', '2021-12-14 07:01:56', 0.34, 69, 60, 9.41, 172.2, 2, 947.01, 1568.09, 81, 24, 96.81, 430.51, 794.22, 1.42, 15, 50, 'Medium', 278),
(26, 194.16, 'Yearly', '2021-05-19 01:31:16', 0.06, 42, 94, 1.88, 374.84, 3, 79.14, 1639.63, 50, 213, 395.49, 539.79, 381.46, 8.51, 6, 88, 'Low', 205),
(27, 42.64, 'Weekly', '2021-04-24 14:21:34', 0.07, 58, 17, 6.8, 70.51, 9, 343.02, 292.69, 91, 52, 786.2, 104.57, 628.14, 4.82, 2, 16, 'High', 242),
(28, 181.27, 'Monthly', '2021-06-26 04:42:46', 0.5, 91, 67, 9.27, 17.7, 1, 138.14, 2909.77, 81, 322, 546.48, 168.83, 900.06, 4.68, 4, 27, 'Low', 119),
(29, 78.13, 'Daily', '2021-03-10 18:14:41', 0.34, 42, 47, 6.73, 473.87, 8, 96.61, 1459.27, 8, 354, 921.71, 940.9, 214.97, 4.8, 3, 68, 'Low', 284),
(30, 181.81, 'Weekly', '2021-11-04 23:39:10', 0.48, 30, 81, 6.07, 278.66, 1, 579.21, 2767.61, 93, 252, 875.62, 160.62, 587.34, 7.83, 0, 42, 'Medium', 39),
(31, 160.34, 'Monthly', '2021-05-18 05:17:41', 0.06, 8, 54, 1.38, 118.2, 5, 309.29, 3464.48, 23, 448, 892.7, 700.18, 361.75, 9.31, 8, 40, 'Low', 173),
(32, 14.02, 'Daily', '2021-08-05 02:36:32', 0.15, 99, 7, 4.58, 182.56, 4, 360.44, 5059.33, 68, 290, 472.77, 200.52, 860.59, 8.57, 16, 50, 'Medium', 223),
(33, 357.02, 'Weekly', '2021-02-27 18:54:13', 0.41, 48, 61, 3.82, 136.95, 4, 991.22, 6662.93, 75, 431, 726.46, 451.1, 812.88, 4.42, 15, 99, 'Low', 16),
(34, 481.38, 'Yearly', '2021-07-06 13:17:09', 0.06, 41, 72, 8.74, 415.71, 6, 323.2, 9816.39, 11, 296, 381.69, 321.45, 493.08, 4.55, 7, 91, 'High', 358),
(35, 411.66, 'Daily', '2021-06-08 16:30:47', 0.04, 84, 37, 2.86, 245.76, 8, 340.0, 4831.51, 55, 98, 597.08, 448.33, 255.5, 3.76, 17, 7, 'High', 162),
(36, 467.08, 'Weekly', '2021-06-15 08:09:18', 0.14, 68, 80, 3.21, 11.47, 0, 96.78, 7063.64, 23, 189, 87.51, 201.0, 395.98, 6.96, 19, 90, 'High', 274),
(37, 389.46, 'Yearly', '2021-03-20 22:05:07', 0.18, 70, 92, 7.36, 415.77, 0, 154.3, 3387.4, 28, 179, 371.2, 28.91, 419.97, 9.83, 2, 79, 'High', 164),
(38, 254.4, 'Yearly', '2021-06-22 18:16:10', 0.13, 22, 95, 4.02, 197.03, 2, 761.03, 4817.8, 75, 289, 405.26, 659.53, 348.73, 2.14, 11, 63, 'Low', 196),
(39, 31.62, 'Monthly', '2021-08-15 16:23:40', 0.11, 97, 77, 8.66, 310.0, 2, 928.32, 5974.24, 71, 370, 318.75, 713.85, 89.07, 9.2, 10, 91, 'Medium', 164),
(40, 28.56, 'Daily', '2021-10-31 05:40:56', 0.2, 68, 7, 6.73, 123.55, 3, 261.36, 9021.37, 60, 281, 533.8, 121.39, 333.03, 0.71, 19, 7, 'Low', 362),
(41, 217.44, 'Yearly', '2021-05-18 07:01:22', 0.11, 47, 91, 6.36, 21.8, 7, 244.95, 9144.04, 36, 321, 40.19, 317.76, 24.52, 5.64, 11, 50, 'High', 172),
(42, 324.08, 'Monthly', '2021-02-26 12:36:34', 0.29, 15, 12, 3.78, 78.18, 5, 691.7, 5728.99, 76, 261, 958.42, 551.81, 987.42, 4.21, 4, 97, 'Low', 216),
(43, 171.04, 'Monthly', '2021-06-13 04:50:34', 0.15, 47, 80, 9.45, 350.34, 8, 107.05, 3526.23, 76, 498, 930.2, 689.46, 388.1, 2.19, 9, 37, 'Medium', 192),
(44, 364.96, 'Daily', '2021-04-20 22:03:42', 0.08, 68, 2, 2.91, 185.72, 6, 560.52, 6448.9, 40, 165, 254.38, 619.49, 829.4, 9.24, 3, 71, 'Medium', 183),
(45, 247.3, 'Yearly', '2021-01-18 13:08:25', 0.46, 92, 92, 6.82, 24.32, 8, 525.11, 1723.41, 70, 420, 119.32, 151.2, 415.21, 2.12, 15, 68, 'Low', 206),
(46, 364.83, 'Daily', '2021-05-04 13:04:12', 0.42, 80, 17, 8.28, 150.71, 8, 113.22, 6292.38, 5, 275, 780.08, 24.77, 138.65, 0.35, 9, 13, 'Low', 70),
(47, 168.61, 'Yearly', '2021-05-29 02:41:16', 0.15, 1, 30, 3.22, 180.9, 9, 581.05, 8230.32, 9, 464, 687.47, 944.38, 987.07, 2.02, 11, 31, 'Medium', 209),
(48, 399.38, 'Weekly', '2021-05-27 21:53:00', 0.13, 19, 50, 9.25, 459.58, 0, 350.27, 8729.63, 59, 196, 646.09, 339.8, 71.69, 6.48, 13, 43, 'Low', 229),
(49, 95.48, 'Weekly', '2021-04-05 11:32:25', 0.25, 94, 17, 6.0, 272.65, 0, 979.78, 1558.77, 66, 51, 345.78, 214.71, 544.48, 0.44, 15, 7, 'Low', 306),
(50, 425.46, 'Daily', '2021-08-19 21:06:45', 0.34, 25, 94, 6.35, 270.64, 7, 277.97, 429.84, 30, 444, 516.4, 228.62, 605.55, 2.13, 15, 92, 'High', 237),
(51, 80.52, 'Monthly', '2021-02-15 08:14:01', 0.35, 54, 55, 4.23, 454.29, 1, 874.34, 8147.34, 29, 318, 111.29, 831.76, 696.82, 2.49, 10, 10, 'Medium', 300),
(52, 499.91, 'Weekly', '2021-10-08 17:49:04', 0.16, 23, 35, 4.3, 276.41, 3, 541.0, 7953.11, 30, 447, 644.05, 208.02, 833.51, 2.13, 11, 22, 'Low', 203),
(53, 380.77, 'Yearly', '2021-05-15 20:39:23', 0.21, 7, 79, 1.97, 256.48, 9, 149.25, 566.77, 94, 328, 654.18, 519.78, 772.18, 6.36, 0, 47, 'High', 81),
(54, 201.76, 'Weekly', '2021-08-02 12:35:37', 0.46, 98, 10, 2.81, 204.1, 9, 478.46, 1530.61, 6, 396, 929.23, 426.45, 330.11, 4.4, 18, 26, 'Medium', 67),
(55, 22.74, 'Weekly', '2021-07-29 16:58:32', 0.22, 66, 22, 1.66, 431.97, 7, 482.75, 5650.68, 35, 466, 747.64, 15.4, 178.9, 5.05, 11, 68, 'Medium', 216),
(56, 210.12, 'Monthly', '2021-11-14 13:30:28', 0.08, 49, 2, 5.71, 411.23, 6, 296.55, 3988.94, 62, 171, 965.81, 210.18, 625.58, 3.66, 10, 51, 'High', 141),
(57, 389.24, 'Yearly', '2021-05-13 09:08:08', 0.3, 49, 10, 5.29, 249.95, 7, 201.32, 7023.52, 10, 317, 914.36, 911.34, 733.02, 4.28, 10, 67, 'Medium', 218),
(58, 297.64, 'Yearly', '2021-07-15 04:00:17', 0.27, 8, 1, 3.53, 158.09, 0, 717.16, 8234.11, 75, 67, 488.93, 431.86, 369.92, 9.49, 13, 26, 'High', 148),
(59, 360.68, 'Weekly', '2021-02-18 05:25:12', 0.31, 56, 6, 2.05, 300.6, 4, 516.38, 7492.81, 74, 258, 742.7, 922.23, 880.43, 9.92, 3, 0, 'High', 171),
(60, 475.65, 'Monthly', '2021-08-22 03:37:43', 0.49, 45, 0, 2.76, 62.36, 4, 261.12, 8182.9, 6, 285, 54.96, 980.45, 280.07, 8.56, 19, 57, 'High', 274),
(61, 422.91, 'Weekly', '2021-11-23 17:27:21', 0.25, 82, 92, 1.9, 42.39, 5, 720.97, 7578.38, 43, 92, 275.91, 587.16, 354.48, 7.11, 12, 66, 'High', 158),
(62, 223.42, 'Yearly', '2021-08-09 00:41:15', 0.39, 68, 52, 8.92, 418.52, 6, 214.13, 5935.52, 31, 197, 837.37, 178.78, 912.9, 1.51, 7, 74, 'Medium', 160),
(63, 475.59, 'Yearly', '2021-02-01 18:43:21', 0.25, 24, 98, 7.79, 98.36, 3, 986.82, 8290.39, 21, 269, 356.39, 736.4, 914.65, 7.59, 8, 30, 'Medium', 234),
(64, 340.58, 'Monthly', '2021-07-08 10:44:31', 0.27, 79, 48, 2.66, 424.97, 2, 830.47, 3950.34, 53, 434, 102.01, 620.17, 896.57, 6.77, 4, 89, 'Medium', 280),
(65, 76.57, 'Daily', '2021-01-08 03:12:29', 0.32, 89, 14, 3.64, 477.54, 0, 403.13, 2347.82, 92, 339, 744.5, 374.31, 419.02, 8.03, 6, 36, 'Low', 84),
(66, 104.12, 'Monthly', '2021-01-23 13:46:58', 0.24, 94, 34, 5.7, 438.15, 5, 916.89, 8007.38, 68, 231, 361.36, 213.21, 324.37, 3.61, 15, 84, 'Low', 349),
(67, 238.32, 'Yearly', '2021-12-20 08:00:19', 0.37, 92, 20, 7.6, 162.58, 8, 693.34, 2245.16, 17, 191, 945.35, 520.58, 717.02, 2.76, 3, 68, 'Low', 56),
(68, 296.79, 'Monthly', '2021-01-04 03:59:32', 0.24, 56, 41, 5.75, 354.49, 5, 173.68, 1968.28, 13, 306, 12.95, 525.02, 964.71, 6.3, 5, 30, 'Medium', 8),
(69, 466.77, 'Yearly', '2021-05-01 15:09:15', 0.47, 6, 44, 5.18, 491.31, 0, 165.13, 2715.76, 38, 147, 831.94, 917.7, 282.62, 4.97, 0, 83, 'High', 169),
(70, 402.25, 'Weekly', '2021-04-27 23:25:36', 0.13, 30, 97, 3.2, 414.53, 5, 416.4, 885.22, 2, 384, 90.53, 991.4, 786.11, 3.37, 14, 98, 'Medium', 224),
(71, 461.58, 'Yearly', '2021-09-03 04:39:26', 0.16, 58, 82, 5.73, 170.94, 3, 60.89, 8398.68, 33, 130, 503.83, 365.71, 361.32, 3.87, 18, 71, 'Low', 39),
(72, 142.44, 'Daily', '2021-06-01 13:33:46', 0.31, 4, 58, 3.7, 54.92, 2, 156.77, 8076.04, 42, 151, 653.5, 793.97, 49.6, 9.44, 1, 60, 'High', 285),
(73, 470.47, 'Yearly', '2021-07-26 11:58:59', 0.34, 87, 93, 9.4, 386.44, 5, 570.38, 3604.71, 40, 310, 923.93, 962.81, 114.24, 9.77, 6, 71, 'Low', 186),
(74, 199.54, 'Daily', '2021-10-05 19:13:53', 0.31, 48, 41, 3.46, 234.2, 9, 290.48, 1072.21, 33, 216, 97.6, 215.7, 922.89, 1.37, 18, 64, 'High', 202),
(75, 96.89, 'Daily', '2021-02-13 00:29:05', 0.32, 74, 43, 6.84, 449.3, 8, 693.63, 3574.21, 43, 458, 253.67, 747.01, 325.05, 3.94, 17, 13, 'Low', 194),
(76, 464.58, 'Weekly', '2021-10-09 17:57:51', 0.1, 11, 91, 4.0, 377.48, 4, 301.83, 5243.37, 69, 110, 632.65, 153.98, 465.99, 8.29, 2, 34, 'High', 28),
(77, 82.73, 'Yearly', '2021-05-22 11:39:40', 0.38, 11, 46, 1.82, 104.47, 3, 11.81, 3047.47, 50, 161, 293.12, 834.96, 151.78, 0.29, 6, 77, 'High', 29),
(78, 276.73, 'Daily', '2021-01-22 18:16:43', 0.16, 5, 78, 4.96, 473.39, 9, 762.56, 1612.8, 21, 208, 553.23, 168.73, 705.63, 4.4, 4, 82, 'High', 167),
(79, 172.39, 'Yearly', '2021-02-04 12:28:36', 0.34, 33, 32, 7.12, 100.51, 0, 475.51, 7474.38, 56, 38, 550.81, 368.71, 757.45, 5.15, 13, 80, 'Medium', 82),
(80, 184.88, 'Weekly', '2021-06-29 13:30:18', 0.43, 13, 36, 9.23, 493.69, 5, 309.59, 5801.79, 34, 424, 885.0, 444.38, 725.27, 5.99, 10, 36, 'Low', 354),
(81, 333.91, 'Weekly', '2021-12-09 02:07:05', 0.06, 45, 95, 6.22, 124.72, 7, 537.67, 8942.48, 32, 362, 542.18, 373.29, 60.66, 7.93, 17, 2, 'Low', 290),
(82, 97.24, 'Yearly', '2021-06-05 17:53:59', 0.12, 79, 54, 7.35, 440.34, 2, 18.63, 5823.9, 85, 68, 10.82, 211.16, 728.77, 1.85, 1, 69, 'High', 45),
(83, 405.22, 'Daily', '2021-10-01 11:07:47', 0.41, 93, 99, 3.01, 455.47, 6, 790.01, 3963.3, 85, 221, 351.62, 325.65, 407.82, 7.46, 18, 58, 'Medium', 162),
(84, 445.33, 'Daily', '2021-07-14 17:19:59', 0.22, 48, 6, 9.21, 168.46, 7, 822.33, 8222.31, 16, 129, 629.88, 954.26, 129.99, 3.76, 9, 45, 'High', 246),
(85, 46.52, 'Yearly', '2021-06-20 06:04:02', 0.34, 45, 62, 2.3, 311.58, 9, 142.25, 6246.35, 41, 361, 497.56, 675.3, 271.65, 3.97, 12, 30, 'Low', 133),
(86, 236.3, 'Yearly', '2021-05-15 12:04:08', 0.37, 96, 13, 2.3, 216.45, 2, 544.72, 3408.86, 30, 140, 446.4, 435.66, 989.05, 1.81, 17, 89, 'High', 123),
(87, 74.04, 'Daily', '2021-05-24 23:07:58', 0.41, 82, 35, 1.51, 380.17, 7, 65.06, 1606.21, 1, 51, 663.24, 541.91, 302.57, 5.03, 16, 94, 'Low', 37),
(88, 55.09, 'Weekly', '2021-04-15 00:53:06', 0.02, 58, 34, 8.28, 389.79, 6, 329.09, 8955.67, 12, 453, 850.42, 939.01, 448.77, 7.03, 8, 38, 'Medium', 35),
(89, 370.98, 'Daily', '2021-08-14 03:51:00', 0.36, 8, 56, 7.08, 269.73, 9, 388.29, 5316.15, 33, 23, 392.83, 911.97, 757.75, 6.13, 1, 33, 'High', 208),
(90, 367.02, 'Monthly', '2021-12-14 06:31:04', 0.37, 67, 8, 6.41, 421.87, 8, 203.94, 988.43, 95, 441, 641.31, 442.01, 422.85, 9.28, 14, 53, 'Medium', 308),
(91, 288.56, 'Weekly', '2021-01-02 17:08:54', 0.13, 89, 41, 1.69, 443.7, 6, 725.87, 8509.58, 25, 137, 570.04, 945.92, 624.89, 9.99, 12, 16, 'Low', 187),
(92, 92.3, 'Daily', '2021-11-14 01:19:16', 0.2, 26, 27, 5.49, 12.18, 5, 263.35, 1340.42, 98, 86, 601.94, 838.67, 229.8, 0.98, 14, 49, 'Medium', 271),
(93, 341.85, 'Monthly', '2021-10-24 00:48:02', 0.27, 78, 52, 5.97, 155.55, 7, 975.35, 725.25, 50, 23, 430.98, 606.65, 277.74, 4.18, 11, 94, 'Medium', 25),
(94, 23.0, 'Daily', '2021-05-05 14:07:27', 0.19, 93, 97, 7.2, 98.67, 5, 161.17, 658.01, 18, 451, 919.56, 556.18, 914.67, 7.59, 5, 42, 'Medium', 344),
(95, 408.03, 'Daily', '2021-03-19 23:36:04', 0.1, 24, 2, 3.78, 50.83, 5, 995.3, 3570.18, 77, 445, 714.11, 497.85, 405.9, 3.45, 4, 9, 'Low', 128),
(96, 465.92, 'Monthly', '2021-05-21 06:37:42', 0.39, 96, 63, 6.41, 91.86, 3, 212.35, 507.56, 59, 358, 159.95, 579.52, 85.4, 2.15, 6, 38, 'Low', 106),
(97, 241.06, 'Daily', '2021-07-11 23:27:24', 0.05, 88, 86, 3.27, 458.35, 7, 605.88, 8145.16, 85, 110, 773.35, 188.79, 671.4, 0.57, 11, 54, 'Medium', 224),
(98, 387.76, 'Yearly', '2021-08-28 22:44:17', 0.48, 80, 23, 2.0, 106.4, 6, 753.63, 4684.05, 97, 333, 943.21, 722.18, 364.49, 1.59, 10, 54, 'Low', 84),
(99, 293.04, 'Weekly', '2021-02-27 09:31:34', 0.05, 55, 79, 3.81, 472.3, 7, 705.46, 8526.04, 93, 288, 71.79, 345.1, 24.0, 9.19, 5, 17, 'Medium', 218),
(100, 323.1, 'Weekly', '2021-12-02 07:30:26', 0.45, 57, 20, 2.9, 334.71, 6, 637.6, 7314.21, 65, 198, 736.78, 400.8, 778.55, 5.87, 13, 81, 'Low', 55),
(101, 72.19, 'Daily', '2021-05-20 06:48:00', 0.28, 16, 69, 3.15, 170.41, 2, 433.61, 5220.63, 44, 413, 129.77, 618.15, 67.95, 8.92, 18, 63, 'High', 250),
(102, 344.39, 'Weekly', '2021-09-10 15:04:19', 0.07, 18, 86, 7.79, 495.39, 1, 196.19, 5346.65, 57, 431, 724.87, 29.9, 234.18, 8.62, 3, 55, 'Medium', 26),
(103, 304.19, 'Weekly', '2021-03-31 06:43:48', 0.19, 92, 48, 9.93, 123.69, 0, 758.92, 2641.15, 3, 273, 88.83, 737.59, 772.25, 1.7, 17, 6, 'Low', 152),
(104, 91.87, 'Monthly', '2021-01-18 21:59:54', 0.12, 79, 6, 3.42, 85.13, 7, 697.98, 6897.4, 90, 104, 617.47, 822.19, 311.26, 8.89, 19, 79, 'Low', 307),
(105, 104.31, 'Weekly', '2021-08-27 19:07:34', 0.48, 61, 2, 6.68, 430.8, 2, 197.95, 1209.72, 25, 289, 860.92, 653.91, 883.63, 7.24, 0, 29, 'Low', 37),
(106, 370.01, 'Daily', '2021-12-23 09:33:11', 0.13, 32, 33, 9.4, 180.49, 1, 387.66, 636.84, 35, 394, 575.9, 362.26, 660.04, 2.84, 11, 78, 'Low', 77),
(107, 427.68, 'Daily', '2021-03-05 15:20:07', 0.01, 12, 5, 6.52, 243.63, 4, 120.95, 6155.07, 17, 441, 556.7, 173.05, 281.61, 4.6, 8, 63, 'High', 25),
(108, 47.73, 'Daily', '2021-02-08 07:40:26', 0.48, 27, 29, 7.21, 312.06, 0, 757.69, 6153.09, 57, 306, 848.3, 454.06, 619.46, 1.02, 5, 97, 'High', 5),
(109, 374.45, 'Weekly', '2021-01-03 21:27:40', 0.49, 55, 20, 6.97, 459.13, 8, 195.16, 5661.27, 69, 420, 129.45, 136.63, 97.31, 6.02, 15, 61, 'Low', 141),
(110, 204.44, 'Monthly', '2021-01-04 12:29:52', 0.3, 41, 43, 2.93, 30.8, 8, 798.11, 4805.93, 98, 28, 925.99, 792.93, 126.7, 8.11, 8, 3, 'High', 323),
(111, 372.06, 'Yearly', '2021-02-07 20:52:27', 0.21, 6, 96, 3.8, 228.68, 8, 512.33, 5237.66, 14, 62, 863.06, 82.34, 17.91, 9.99, 3, 98, 'Low', 192),
(112, 124.73, 'Daily', '2021-05-14 21:31:34', 0.21, 48, 41, 4.87, 22.81, 1, 307.87, 4604.31, 42, 6, 201.97, 761.45, 729.74, 5.86, 11, 79, 'Medium', 355),
(113, 212.24, 'Monthly', '2021-11-07 18:07:57', 0.08, 67, 74, 5.33, 311.97, 7, 919.43, 7110.64, 48, 451, 236.95, 621.96, 967.07, 0.57, 18, 80, 'Medium', 90),
(114, 254.34, 'Daily', '2021-08-15 20:56:56', 0.09, 59, 2, 7.94, 65.54, 6, 576.69, 1243.18, 69, 43, 965.99, 353.58, 86.9, 5.44, 4, 15, 'Low', 205),
(115, 129.88, 'Weekly', '2021-08-29 04:23:32', 0.08, 9, 72, 4.94, 161.25, 9, 342.56, 7283.92, 27, 211, 63.41, 890.47, 929.77, 3.55, 11, 34, 'High', 241),
(116, 180.34, 'Monthly', '2021-06-16 05:37:36', 0.19, 2, 41, 7.19, 267.38, 9, 828.47, 1721.44, 77, 23, 192.73, 65.38, 304.94, 6.14, 11, 69, 'Low', 182),
(117, 16.79, 'Monthly', '2021-11-05 21:49:40', 0.35, 22, 6, 7.5, 473.89, 7, 674.84, 174.13, 80, 391, 352.14, 963.74, 310.08, 3.43, 11, 11, 'High', 276),
(118, 101.29, 'Monthly', '2021-03-14 12:06:22', 0.28, 2, 5, 1.22, 256.83, 0, 151.99, 4229.67, 37, 289, 101.26, 278.8, 909.9, 7.5, 1, 13, 'Medium', 116),
(119, 434.91, 'Yearly', '2021-01-30 07:03:38', 0.11, 69, 13, 4.21, 374.98, 1, 880.66, 3894.32, 38, 333, 472.79, 191.1, 496.81, 0.47, 6, 45, 'Medium', 267),
(120, 275.99, 'Monthly', '2021-02-13 08:02:41', 0.41, 55, 70, 9.13, 284.12, 7, 143.68, 7388.3, 81, 38, 842.43, 35.31, 389.3, 4.87, 1, 10, 'High', 339),
(121, 225.58, 'Daily', '2021-08-26 22:21:00', 0.2, 29, 23, 5.62, 79.04, 1, 609.16, 4997.96, 86, 159, 790.88, 17.99, 983.73, 3.21, 16, 99, 'Low', 84),
(122, 336.88, 'Weekly', '2021-09-30 19:05:12', 0.5, 28, 40, 3.8, 410.01, 9, 308.62, 9705.93, 63, 12, 374.87, 673.08, 258.98, 5.03, 7, 90, 'Low', 6),
(123, 165.95, 'Weekly', '2021-01-15 16:44:35', 0.4, 43, 3, 8.21, 142.25, 9, 968.85, 2626.98, 60, 227, 76.28, 148.85, 814.59, 6.2, 12, 35, 'Low', 15),
(124, 221.89, 'Monthly', '2021-08-03 03:14:26', 0.03, 19, 86, 4.63, 415.94, 3, 689.52, 360.57, 54, 476, 653.37, 588.08, 156.22, 5.68, 12, 90, 'Medium', 159),
(125, 337.99, 'Monthly', '2021-12-13 05:28:39', 0.15, 59, 90, 8.3, 458.78, 6, 834.84, 2062.32, 7, 354, 435.64, 601.37, 680.03, 3.07, 6, 21, 'Low', 349),
(126, 467.85, 'Weekly', '2021-09-05 12:08:26', 0.34, 92, 42, 4.93, 147.66, 0, 435.26, 6712.84, 9, 482, 618.32, 288.67, 889.26, 3.95, 12, 88, 'Low', 168),
(127, 51.27, 'Daily', '2021-11-05 01:19:51', 0.17, 58, 39, 2.09, 232.54, 7, 914.31, 8498.19, 77, 498, 21.74, 784.92, 40.56, 3.19, 8, 33, 'Medium', 228),
(128, 497.0, 'Monthly', '2021-05-27 23:54:31', 0.07, 51, 43, 5.79, 443.52, 4, 470.67, 7941.47, 6, 27, 468.33, 734.23, 944.65, 8.78, 9, 36, 'High', 306),
(129, 223.03, 'Yearly', '2021-02-26 16:22:27', 0.36, 66, 46, 1.15, 365.9, 2, 63.88, 3875.14, 68, 481, 772.09, 474.49, 716.44, 2.32, 6, 77, 'High', 131),
(130, 462.51, 'Daily', '2021-03-09 18:43:51', 0.0, 53, 92, 5.68, 66.68, 2, 130.09, 149.47, 37, 101, 143.16, 676.38, 224.27, 9.74, 12, 72, 'High', 60),
(131, 498.54, 'Yearly', '2021-02-07 03:42:53', 0.19, 27, 30, 2.57, 468.85, 9, 137.23, 9076.38, 94, 339, 632.1, 178.01, 543.87, 7.57, 8, 17, 'High', 178),
(132, 172.31, 'Yearly', '2021-06-08 12:40:39', 0.0, 85, 78, 6.07, 367.16, 7, 551.31, 2443.46, 76, 43, 477.95, 729.62, 898.39, 5.58, 17, 1, 'High', 202),
(133, 150.12, 'Monthly', '2021-10-27 01:27:24', 0.21, 42, 82, 2.87, 119.74, 3, 479.58, 8586.01, 36, 166, 327.06, 414.05, 693.9, 9.27, 11, 18, 'Medium', 28),
(134, 449.78, 'Weekly', '2021-07-24 13:45:38', 0.15, 15, 19, 3.86, 35.9, 5, 721.8, 2013.73, 69, 82, 197.21, 597.71, 26.77, 9.71, 0, 73, 'High', 342),
(135, 227.3, 'Weekly', '2021-03-30 12:25:35', 0.12, 23, 56, 6.54, 292.14, 9, 425.25, 612.5, 2, 161, 900.19, 911.85, 420.62, 2.23, 3, 63, 'Medium', 80),
(136, 78.82, 'Weekly', '2021-06-06 20:22:34', 0.06, 12, 22, 9.2, 143.37, 9, 27.87, 1385.39, 46, 63, 864.15, 42.12, 920.53, 3.1, 12, 55, 'Low', 217),
(137, 31.24, 'Yearly', '2021-04-04 23:17:19', 0.34, 47, 56, 5.74, 204.14, 9, 21.84, 8410.8, 43, 46, 847.87, 613.43, 718.02, 5.33, 19, 95, 'Medium', 343),
(138, 264.93, 'Monthly', '2021-09-28 17:43:17', 0.01, 83, 50, 4.38, 464.73, 5, 959.31, 3108.89, 99, 435, 117.33, 696.32, 387.7, 9.68, 11, 17, 'Medium', 43),
(139, 359.19, 'Daily', '2021-08-17 22:36:33', 0.23, 79, 37, 1.9, 315.54, 4, 845.64, 1296.73, 56, 152, 578.76, 164.08, 826.6, 9.01, 8, 28, 'High', 171),
(140, 202.09, 'Yearly', '2021-04-07 23:38:57', 0.03, 56, 96, 3.68, 135.26, 2, 581.33, 8677.05, 45, 245, 394.65, 785.46, 179.2, 6.06, 4, 54, 'High', 203),
(141, 22.85, 'Daily', '2021-02-17 17:47:25', 0.33, 68, 84, 4.26, 121.5, 3, 196.81, 5471.47, 86, 46, 915.22, 961.48, 321.3, 9.89, 7, 67, 'High', 344),
(142, 221.23, 'Weekly', '2021-10-28 14:48:44', 0.01, 17, 38, 4.36, 447.76, 8, 577.86, 3905.72, 55, 352, 19.62, 335.74, 17.66, 0.33, 1, 41, 'Medium', 204),
(143, 43.86, 'Weekly', '2021-01-14 04:58:09', 0.47, 46, 99, 1.17, 186.33, 5, 962.72, 7071.93, 40, 345, 682.88, 272.76, 425.63, 5.29, 12, 45, 'Low', 347),
(144, 205.92, 'Yearly', '2021-07-20 06:36:21', 0.36, 15, 39, 3.8, 10.31, 4, 21.41, 9621.38, 48, 16, 834.35, 602.07, 782.51, 9.67, 3, 73, 'Medium', 169),
(145, 10.07, 'Weekly', '2021-12-06 10:52:04', 0.37, 45, 73, 6.07, 151.33, 0, 928.25, 4172.37, 35, 201, 267.44, 656.98, 289.06, 3.97, 11, 12, 'High', 344),
(146, 407.54, 'Monthly', '2021-02-17 02:49:39', 0.07, 48, 24, 2.18, 359.12, 6, 877.23, 9067.69, 97, 77, 543.61, 674.86, 482.31, 3.86, 2, 88, 'High', 238),
(147, 123.93, 'Daily', '2021-07-31 18:55:19', 0.08, 15, 34, 1.19, 396.77, 8, 535.81, 3110.05, 13, 476, 128.13, 64.31, 64.01, 3.47, 7, 41, 'High', 350),
(148, 466.23, 'Weekly', '2021-07-03 19:50:22', 0.1, 91, 78, 6.54, 47.95, 0, 252.95, 6876.95, 10, 63, 233.88, 107.87, 230.26, 1.57, 7, 13, 'Medium', 61),
(149, 463.92, 'Monthly', '2021-10-03 11:14:12', 0.47, 32, 43, 9.65, 416.19, 1, 605.9, 9505.89, 38, 372, 108.01, 50.96, 407.67, 6.06, 5, 94, 'Low', 83);

-- products: unchanged from 2NF, no transitive dependencies found
CREATE TABLE products (
    product_id               INT PRIMARY KEY,
    product_name             VARCHAR(30),
    product_brand            VARCHAR(30),
    product_category         VARCHAR(30),
    product_rating           DECIMAL(3,1),
    product_review_count     INT,
    product_stock            INT,
    product_return_rate      DECIMAL(5,2),
    product_size             VARCHAR(20),
    product_weight           DECIMAL(10,2),
    product_color            VARCHAR(30),
    product_material         VARCHAR(30),
    product_manufacture_date DATETIME,
    product_expiry_date      DATETIME,
    product_shelf_life       INT,
    unit_price               DECIMAL(10,2)
);

INSERT INTO products (product_id, product_name, product_brand, product_category, product_rating, product_review_count, product_stock, product_return_rate, product_size, product_weight, product_color, product_material, product_manufacture_date, product_expiry_date, product_shelf_life, unit_price) VALUES
(1480, 'Product D', 'Brand Y', 'Electronics', 2.5, 560, 48, 0.4, 'Small', 4.61, 'Red', 'Metal', '2019-08-04 01:47:01', '2022-05-28 14:54:02', 250, 49.72),
(1597, 'Product C', 'Brand X', 'Groceries', 4.7, 413, 80, 0.3, 'Medium', 0.84, 'Blue', 'Metal', '2019-10-23 19:59:17', '2022-12-19 08:04:41', 180, 817.76),
(5142, 'Product B', 'Brand X', 'Toys', 4.6, 312, 14, 0.08, 'Medium', 0.23, 'Green', 'Plastic', '2018-05-12 08:00:29', '2023-02-01 12:15:07', 131, 270.3),
(8447, 'Product A', 'Brand Z', 'Toys', 1.1, 110, 69, 0.09, 'Large', 4.37, 'Blue', 'Wood', '2019-11-15 16:17:29', '2023-02-05 11:46:57', 16, 547.84),
(6025, 'Product C', 'Brand X', 'Clothing', 3.8, 172, 25, 0.39, 'Small', 1.68, 'Red', 'Metal', '2019-08-27 02:58:19', '2023-10-05 08:13:07', 57, 785.29),
(1883, 'Product A', 'Brand Y', 'Clothing', 3.3, 678, 74, 0.38, 'Large', 0.26, 'Green', 'Glass', '2019-02-09 22:23:36', '2022-10-31 01:48:25', 89, 751.17),
(7781, 'Product D', 'Brand Y', 'Toys', 2.4, 434, 20, 0.09, 'Medium', 9.12, 'White', 'Plastic', '2018-12-14 12:35:24', '2023-11-04 17:03:25', 316, 340.07),
(8642, 'Product B', 'Brand Y', 'Groceries', 2.4, 868, 60, 0.26, 'Medium', 0.58, 'Blue', 'Wood', '2018-01-06 22:13:14', '2022-01-24 05:50:56', 360, 17.7),
(7193, 'Product B', 'Brand Z', 'Groceries', 4.4, 392, 45, 0.28, 'Medium', 6.52, 'Blue', 'Wood', '2018-12-25 09:49:50', '2022-10-04 03:00:26', 77, 458.85),
(7739, 'Product A', 'Brand X', 'Clothing', 3.6, 356, 61, 0.03, 'Large', 8.38, 'Red', 'Plastic', '2018-02-27 19:00:28', '2022-02-20 12:19:26', 10, 612.28),
(1804, 'Product B', 'Brand Y', 'Furniture', 3.8, 303, 22, 0.44, 'Small', 8.99, 'Green', 'Plastic', '2018-08-09 08:43:14', '2022-03-12 11:30:26', 359, 192.98),
(6986, 'Product B', 'Brand X', 'Electronics', 1.4, 88, 15, 0.3, 'Medium', 3.07, 'Blue', 'Glass', '2019-12-02 11:35:43', '2022-12-11 20:03:58', 70, 875.65),
(568, 'Product C', 'Brand Y', 'Clothing', 4.2, 141, 47, 0.36, 'Large', 7.57, 'Black', 'Plastic', '2019-07-24 18:30:24', '2023-10-31 08:14:56', 319, 671.26),
(1376, 'Product B', 'Brand X', 'Clothing', 3.8, 501, 40, 0.11, 'Medium', 0.91, 'Black', 'Glass', '2018-06-02 00:12:15', '2022-10-24 23:49:44', 234, 81.02),
(7339, 'Product A', 'Brand Z', 'Groceries', 2.8, 981, 49, 0.18, 'Large', 0.88, 'Green', 'Plastic', '2018-03-31 01:41:59', '2022-05-10 12:47:26', 307, 815.2),
(1149, 'Product D', 'Brand Y', 'Clothing', 1.6, 704, 43, 0.05, 'Medium', 1.49, 'Red', 'Glass', '2018-06-19 14:24:53', '2022-02-12 12:43:22', 133, 87.71),
(3009, 'Product C', 'Brand Z', 'Groceries', 1.6, 939, 28, 0.23, 'Small', 0.76, 'Blue', 'Wood', '2019-12-20 23:34:21', '2023-03-19 12:07:32', 120, 390.82),
(7414, 'Product C', 'Brand Y', 'Groceries', 3.5, 327, 6, 0.11, 'Small', 4.4, 'Blue', 'Wood', '2019-09-07 19:12:06', '2023-12-08 00:14:04', 330, 241.98),
(5266, 'Product B', 'Brand Y', 'Toys', 3.1, 705, 79, 0.03, 'Large', 2.22, 'Blue', 'Plastic', '2018-08-12 00:04:32', '2023-10-31 23:17:59', 350, 182.88),
(3281, 'Product B', 'Brand Z', 'Furniture', 2.5, 933, 56, 0.34, 'Large', 4.64, 'Blue', 'Metal', '2019-05-06 15:48:59', '2023-07-07 02:17:40', 349, 417.57),
(2012, 'Product C', 'Brand Y', 'Furniture', 1.9, 78, 90, 0.38, 'Large', 8.13, 'Blue', 'Metal', '2019-11-06 23:13:17', '2022-10-20 15:44:46', 54, 422.93),
(668, 'Product C', 'Brand X', 'Clothing', 2.7, 704, 67, 0.3, 'Large', 4.37, 'White', 'Wood', '2018-02-26 11:46:49', '2022-07-15 00:30:04', 218, 542.14),
(8715, 'Product C', 'Brand X', 'Toys', 4.9, 48, 10, 0.33, 'Small', 2.68, 'Green', 'Plastic', '2018-07-29 16:14:37', '2023-07-14 05:35:27', 150, 512.97),
(3445, 'Product A', 'Brand Y', 'Furniture', 2.4, 585, 17, 0.43, 'Medium', 2.81, 'Black', 'Glass', '2018-08-05 17:57:25', '2022-07-26 17:22:44', 140, 211.15),
(3311, 'Product A', 'Brand X', 'Electronics', 4.1, 884, 80, 0.47, 'Medium', 7.43, 'White', 'Glass', '2019-03-20 21:07:59', '2022-07-30 21:11:18', 345, 951.92),
(414, 'Product C', 'Brand Z', 'Toys', 3.0, 32, 66, 0.43, 'Medium', 0.88, 'Black', 'Plastic', '2018-10-03 19:03:23', '2022-06-09 13:43:36', 18, 687.35),
(5367, 'Product A', 'Brand Y', 'Electronics', 4.9, 329, 26, 0.08, 'Large', 1.63, 'Red', 'Wood', '2018-11-04 09:09:44', '2023-03-01 18:35:45', 276, 825.54),
(2614, 'Product C', 'Brand Y', 'Groceries', 4.4, 351, 93, 0.29, 'Small', 7.76, 'Blue', 'Metal', '2019-06-30 04:56:40', '2022-04-09 02:59:43', 280, 446.15),
(4642, 'Product C', 'Brand Y', 'Clothing', 2.9, 992, 81, 0.17, 'Large', 6.75, 'Black', 'Glass', '2018-05-27 19:33:06', '2023-05-16 01:43:05', 148, 833.11),
(3121, 'Product A', 'Brand X', 'Toys', 4.2, 486, 53, 0.48, 'Medium', 3.39, 'Green', 'Wood', '2018-05-24 10:35:11', '2023-01-22 09:39:31', 293, 101.91),
(2843, 'Product D', 'Brand X', 'Toys', 4.5, 312, 45, 0.03, 'Large', 5.97, 'Green', 'Wood', '2018-12-20 18:32:16', '2023-12-19 17:14:59', 157, 338.22),
(3338, 'Product A', 'Brand Y', 'Electronics', 1.4, 385, 84, 0.06, 'Large', 4.75, 'White', 'Glass', '2019-03-26 14:34:28', '2022-05-07 17:07:47', 265, 15.89),
(4854, 'Product D', 'Brand Y', 'Groceries', 4.3, 838, 13, 0.3, 'Medium', 9.59, 'Green', 'Plastic', '2019-09-13 07:55:07', '2023-03-11 19:06:32', 252, 134.44),
(8507, 'Product A', 'Brand X', 'Furniture', 1.0, 330, 2, 0.22, 'Medium', 6.75, 'Green', 'Plastic', '2019-09-19 10:14:11', '2022-12-02 10:27:26', 28, 728.02),
(1067, 'Product A', 'Brand X', 'Electronics', 3.5, 354, 72, 0.34, 'Medium', 8.85, 'Red', 'Plastic', '2018-01-07 03:47:49', '2023-05-29 07:17:37', 30, 129.03),
(8037, 'Product B', 'Brand X', 'Furniture', 3.1, 913, 43, 0.39, 'Medium', 0.99, 'Green', 'Metal', '2018-07-11 19:10:01', '2022-03-11 22:32:34', 23, 422.37),
(3340, 'Product D', 'Brand X', 'Groceries', 4.5, 31, 48, 0.35, 'Medium', 4.81, 'Red', 'Wood', '2018-02-27 15:56:22', '2022-02-03 04:00:14', 25, 113.69),
(4404, 'Product B', 'Brand Z', 'Electronics', 1.5, 528, 4, 0.25, 'Medium', 6.79, 'Red', 'Plastic', '2019-02-20 17:40:52', '2023-09-07 20:22:20', 121, 821.95),
(8280, 'Product D', 'Brand X', 'Electronics', 3.2, 133, 48, 0.34, 'Large', 2.86, 'Red', 'Wood', '2018-07-03 20:43:56', '2022-11-02 11:57:01', 209, 685.73),
(7704, 'Product C', 'Brand Z', 'Clothing', 4.7, 595, 99, 0.06, 'Small', 6.88, 'Blue', 'Wood', '2019-01-06 00:16:51', '2022-10-08 16:08:43', 84, 597.0),
(8199, 'Product D', 'Brand X', 'Electronics', 3.2, 690, 6, 0.17, 'Large', 2.79, 'Red', 'Metal', '2018-06-29 03:11:43', '2023-10-12 10:23:19', 323, 172.07),
(1992, 'Product A', 'Brand X', 'Groceries', 4.3, 932, 77, 0.08, 'Small', 7.53, 'Black', 'Metal', '2019-01-11 20:28:46', '2023-04-16 07:13:00', 364, 632.41),
(2761, 'Product A', 'Brand Y', 'Furniture', 4.5, 960, 64, 0.41, 'Large', 8.51, 'White', 'Wood', '2019-10-14 21:37:20', '2023-08-22 06:59:56', 30, 52.47),
(2771, 'Product C', 'Brand Y', 'Furniture', 4.8, 147, 9, 0.16, 'Large', 8.77, 'Blue', 'Metal', '2019-10-09 07:39:21', '2022-05-31 12:52:43', 99, 175.74),
(9134, 'Product B', 'Brand Y', 'Electronics', 4.6, 314, 68, 0.45, 'Medium', 2.46, 'Red', 'Metal', '2019-04-22 06:09:12', '2022-03-29 01:19:13', 171, 67.87),
(9560, 'Product D', 'Brand X', 'Clothing', 1.2, 626, 6, 0.28, 'Small', 0.53, 'Green', 'Glass', '2018-05-28 06:29:21', '2023-01-18 19:48:23', 189, 377.62),
(8917, 'Product D', 'Brand Y', 'Furniture', 1.3, 412, 34, 0.04, 'Small', 1.52, 'Blue', 'Metal', '2019-10-23 12:53:32', '2022-04-24 01:46:09', 142, 797.62),
(8087, 'Product B', 'Brand Z', 'Groceries', 1.5, 928, 95, 0.38, 'Small', 4.46, 'Black', 'Glass', '2019-12-24 23:09:39', '2023-03-21 03:35:15', 234, 719.79),
(6803, 'Product B', 'Brand Z', 'Groceries', 3.5, 101, 17, 0.06, 'Small', 1.18, 'White', 'Wood', '2018-09-20 04:21:49', '2022-08-22 01:19:22', 211, 807.22),
(7111, 'Product A', 'Brand Z', 'Toys', 1.9, 187, 69, 0.1, 'Medium', 2.08, 'Blue', 'Metal', '2018-04-16 01:08:44', '2023-05-11 01:01:12', 180, 810.19),
(3603, 'Product D', 'Brand Y', 'Toys', 4.0, 37, 12, 0.22, 'Medium', 7.22, 'Green', 'Glass', '2019-01-11 22:49:41', '2022-03-08 15:45:10', 274, 646.55),
(8618, 'Product C', 'Brand X', 'Electronics', 1.7, 823, 59, 0.2, 'Large', 7.19, 'Red', 'Wood', '2018-11-06 04:59:01', '2022-02-08 23:58:49', 63, 422.91),
(8973, 'Product B', 'Brand Y', 'Furniture', 4.6, 123, 70, 0.32, 'Small', 0.8, 'Blue', 'Metal', '2018-12-22 07:01:16', '2022-07-09 03:15:11', 35, 850.68),
(2834, 'Product D', 'Brand Y', 'Clothing', 1.6, 77, 38, 0.26, 'Small', 4.7, 'Red', 'Wood', '2018-08-09 05:00:39', '2023-09-27 13:13:43', 334, 561.83),
(6664, 'Product D', 'Brand X', 'Clothing', 2.4, 639, 98, 0.15, 'Medium', 8.07, 'White', 'Wood', '2019-04-20 11:06:10', '2022-05-03 00:18:00', 99, 226.54),
(1095, 'Product A', 'Brand X', 'Toys', 2.5, 909, 18, 0.06, 'Large', 2.99, 'Black', 'Wood', '2019-04-10 15:46:37', '2023-06-12 02:28:32', 112, 528.3),
(4573, 'Product D', 'Brand Y', 'Electronics', 3.3, 592, 88, 0.21, 'Large', 1.0, 'Black', 'Glass', '2018-10-02 12:17:59', '2023-11-26 10:51:52', 216, 520.44),
(4078, 'Product C', 'Brand Y', 'Furniture', 1.3, 187, 24, 0.28, 'Small', 3.86, 'Green', 'Metal', '2018-10-11 23:29:13', '2023-08-01 14:41:53', 9, 293.39),
(6108, 'Product A', 'Brand Z', 'Groceries', 3.3, 395, 42, 0.42, 'Medium', 1.03, 'Red', 'Glass', '2019-08-21 09:37:26', '2022-01-27 16:11:06', 35, 376.96),
(83, 'Product D', 'Brand Y', 'Clothing', 5.0, 768, 1, 0.03, 'Large', 3.73, 'White', 'Glass', '2019-11-27 05:03:40', '2022-05-18 21:30:59', 196, 399.04),
(9609, 'Product D', 'Brand X', 'Toys', 2.3, 195, 74, 0.4, 'Large', 4.66, 'Red', 'Plastic', '2018-07-28 04:44:14', '2022-08-23 06:46:35', 6, 328.0),
(3188, 'Product C', 'Brand X', 'Toys', 1.6, 490, 78, 0.46, 'Medium', 2.43, 'Red', 'Plastic', '2018-04-16 09:00:38', '2022-02-17 22:29:44', 224, 190.8),
(7581, 'Product B', 'Brand Y', 'Groceries', 1.2, 753, 54, 0.05, 'Small', 9.17, 'Red', 'Glass', '2019-01-27 22:26:05', '2022-09-25 06:10:07', 233, 656.4),
(921, 'Product A', 'Brand X', 'Clothing', 4.5, 196, 4, 0.05, 'Small', 5.66, 'White', 'Glass', '2019-10-24 08:21:43', '2023-03-12 10:01:43', 276, 796.37),
(7151, 'Product A', 'Brand Y', 'Groceries', 1.0, 673, 14, 0.43, 'Medium', 0.32, 'Green', 'Wood', '2019-01-03 18:56:12', '2023-06-05 18:01:16', 326, 282.33),
(6224, 'Product A', 'Brand X', 'Groceries', 3.6, 19, 14, 0.09, 'Medium', 9.57, 'Black', 'Wood', '2018-09-01 06:37:20', '2023-09-13 02:08:30', 223, 992.41),
(5134, 'Product B', 'Brand Z', 'Toys', 3.1, 165, 3, 0.4, 'Small', 4.55, 'White', 'Metal', '2019-02-04 10:47:41', '2022-11-25 00:36:25', 177, 885.04),
(288, 'Product D', 'Brand Z', 'Clothing', 4.1, 90, 11, 0.17, 'Medium', 1.47, 'Red', 'Plastic', '2018-02-06 11:03:38', '2022-08-06 08:16:23', 335, 714.73),
(5934, 'Product D', 'Brand Z', 'Toys', 1.5, 755, 17, 0.09, 'Medium', 6.13, 'Green', 'Plastic', '2019-09-03 12:10:10', '2022-04-01 07:54:21', 11, 115.54),
(5166, 'Product C', 'Brand Y', 'Groceries', 3.5, 630, 56, 0.35, 'Large', 0.76, 'Green', 'Plastic', '2018-04-02 06:09:07', '2023-12-04 16:54:31', 254, 24.05),
(616, 'Product D', 'Brand X', 'Electronics', 3.1, 67, 73, 0.26, 'Large', 4.69, 'White', 'Metal', '2019-11-10 16:44:03', '2022-04-16 04:16:38', 67, 418.45),
(7791, 'Product C', 'Brand Z', 'Groceries', 2.9, 979, 30, 0.22, 'Small', 1.81, 'Red', 'Plastic', '2019-07-03 08:17:45', '2022-07-19 14:09:45', 94, 643.99),
(8727, 'Product B', 'Brand Z', 'Groceries', 4.4, 740, 82, 0.12, 'Medium', 9.56, 'Black', 'Wood', '2019-07-14 21:11:00', '2022-12-19 18:23:27', 203, 629.13),
(4881, 'Product D', 'Brand Y', 'Toys', 2.3, 771, 27, 0.28, 'Medium', 2.16, 'Green', 'Glass', '2018-04-10 20:04:47', '2023-06-28 23:51:17', 255, 10.18),
(4186, 'Product C', 'Brand Z', 'Clothing', 4.7, 359, 48, 0.15, 'Small', 9.77, 'Red', 'Plastic', '2019-08-10 23:29:10', '2022-09-28 05:26:41', 264, 839.66),
(6054, 'Product A', 'Brand Y', 'Furniture', 4.6, 171, 68, 0.17, 'Large', 8.32, 'White', 'Glass', '2019-02-12 11:48:28', '2022-09-16 15:09:35', 260, 210.56),
(1675, 'Product A', 'Brand Z', 'Toys', 4.4, 686, 84, 0.23, 'Small', 3.31, 'White', 'Metal', '2019-08-05 10:54:38', '2023-11-19 04:55:04', 69, 778.71),
(6825, 'Product B', 'Brand Y', 'Furniture', 4.8, 128, 17, 0.27, 'Large', 5.51, 'White', 'Wood', '2019-03-22 12:25:47', '2022-07-15 04:18:05', 252, 204.16),
(5553, 'Product C', 'Brand Z', 'Furniture', 2.2, 527, 44, 0.33, 'Small', 2.38, 'Red', 'Wood', '2019-01-05 07:27:25', '2022-05-05 05:39:08', 349, 875.72),
(931, 'Product B', 'Brand X', 'Groceries', 1.5, 364, 75, 0.02, 'Small', 9.38, 'White', 'Metal', '2018-07-04 12:47:25', '2022-05-16 23:54:03', 263, 565.83),
(3064, 'Product C', 'Brand X', 'Groceries', 1.6, 193, 73, 0.36, 'Large', 7.07, 'White', 'Metal', '2019-10-19 03:34:10', '2023-03-01 21:44:00', 75, 641.25),
(9549, 'Product A', 'Brand Y', 'Furniture', 1.5, 674, 32, 0.28, 'Small', 2.89, 'Black', 'Wood', '2019-01-25 05:08:37', '2023-08-15 12:41:12', 180, 700.06),
(856, 'Product A', 'Brand Z', 'Furniture', 3.1, 287, 81, 0.12, 'Medium', 3.57, 'Green', 'Plastic', '2019-05-06 08:33:06', '2023-01-06 00:05:02', 232, 573.09),
(8854, 'Product B', 'Brand Y', 'Toys', 1.8, 775, 50, 0.0, 'Medium', 5.25, 'Blue', 'Plastic', '2018-06-09 05:21:04', '2023-01-21 09:09:52', 264, 416.13),
(7035, 'Product D', 'Brand Z', 'Furniture', 3.0, 113, 20, 0.46, 'Small', 8.42, 'Red', 'Glass', '2018-02-14 15:40:27', '2022-03-07 10:32:34', 250, 839.22),
(6919, 'Product B', 'Brand Z', 'Furniture', 1.7, 811, 85, 0.1, 'Large', 1.07, 'Red', 'Wood', '2019-07-20 04:49:21', '2022-03-07 18:17:30', 353, 859.96),
(2216, 'Product C', 'Brand Y', 'Electronics', 1.3, 293, 79, 0.33, 'Large', 3.37, 'White', 'Metal', '2018-07-26 19:32:23', '2023-10-13 10:08:13', 242, 28.36),
(5306, 'Product B', 'Brand Y', 'Groceries', 1.9, 849, 0, 0.13, 'Large', 4.04, 'Green', 'Plastic', '2019-08-20 02:16:28', '2022-12-06 00:36:42', 203, 276.04),
(9299, 'Product D', 'Brand Y', 'Electronics', 1.6, 968, 15, 0.15, 'Large', 8.0, 'Green', 'Wood', '2018-04-25 13:05:57', '2023-09-07 02:59:53', 302, 853.54),
(3249, 'Product B', 'Brand Y', 'Electronics', 4.7, 336, 24, 0.07, 'Medium', 2.4, 'White', 'Glass', '2019-01-04 14:45:50', '2023-02-21 02:11:22', 110, 908.65),
(5253, 'Product D', 'Brand Y', 'Groceries', 2.3, 748, 70, 0.04, 'Large', 6.58, 'Blue', 'Metal', '2019-06-06 22:40:05', '2023-06-14 01:45:46', 199, 80.12),
(8534, 'Product B', 'Brand X', 'Toys', 2.1, 541, 5, 0.12, 'Medium', 0.8, 'Red', 'Glass', '2018-09-10 09:41:15', '2022-07-10 20:02:31', 36, 607.74),
(642, 'Product A', 'Brand Z', 'Electronics', 1.9, 429, 48, 0.09, 'Small', 4.31, 'Red', 'Plastic', '2019-05-24 14:38:31', '2023-05-15 22:15:34', 114, 314.24),
(3653, 'Product D', 'Brand Y', 'Furniture', 4.9, 750, 10, 0.33, 'Large', 3.29, 'Blue', 'Plastic', '2018-04-17 16:11:48', '2023-04-12 14:43:03', 310, 972.47),
(460, 'Product C', 'Brand Z', 'Electronics', 2.0, 65, 75, 0.4, 'Medium', 2.25, 'Green', 'Wood', '2018-07-11 11:37:58', '2023-01-11 12:57:57', 347, 679.18),
(9847, 'Product B', 'Brand Y', 'Clothing', 1.9, 205, 19, 0.38, 'Medium', 3.57, 'Green', 'Metal', '2019-09-22 14:58:45', '2023-03-02 11:40:00', 73, 622.24),
(9870, 'Product C', 'Brand X', 'Furniture', 3.4, 808, 21, 0.49, 'Medium', 9.7, 'Black', 'Metal', '2019-04-24 10:47:27', '2023-01-24 18:48:58', 151, 573.26),
(8929, 'Product A', 'Brand Y', 'Clothing', 3.7, 123, 67, 0.12, 'Small', 6.93, 'Green', 'Glass', '2018-08-08 11:24:58', '2022-11-02 13:56:37', 119, 518.11),
(9862, 'Product B', 'Brand X', 'Groceries', 1.7, 214, 6, 0.39, 'Small', 7.73, 'White', 'Wood', '2018-08-27 02:36:10', '2023-07-18 11:17:57', 256, 463.11),
(2213, 'Product B', 'Brand Y', 'Toys', 1.4, 332, 68, 0.22, 'Small', 1.38, 'White', 'Metal', '2019-01-04 09:40:43', '2023-04-21 18:13:36', 143, 570.42),
(8141, 'Product C', 'Brand Z', 'Clothing', 3.2, 603, 40, 0.29, 'Medium', 1.61, 'Blue', 'Plastic', '2019-02-25 16:16:04', '2022-06-16 17:34:32', 22, 963.53),
(8947, 'Product B', 'Brand Y', 'Groceries', 3.4, 751, 32, 0.08, 'Large', 0.35, 'Black', 'Metal', '2018-10-26 04:09:41', '2023-04-15 14:22:59', 362, 350.12),
(5859, 'Product B', 'Brand Z', 'Furniture', 1.7, 837, 40, 0.28, 'Large', 8.61, 'Black', 'Metal', '2019-05-11 09:53:33', '2023-04-23 09:34:40', 236, 163.01),
(735, 'Product D', 'Brand X', 'Furniture', 3.6, 177, 32, 0.45, 'Large', 0.41, 'Blue', 'Glass', '2018-06-16 22:23:46', '2022-11-09 02:14:33', 232, 859.73),
(881, 'Product B', 'Brand Y', 'Electronics', 2.5, 15, 41, 0.41, 'Small', 0.51, 'Green', 'Wood', '2019-10-02 22:29:30', '2023-01-10 15:56:01', 86, 725.8),
(1044, 'Product C', 'Brand X', 'Groceries', 4.6, 558, 91, 0.27, 'Medium', 0.24, 'Green', 'Glass', '2018-09-16 21:54:31', '2022-11-24 09:50:40', 167, 505.65),
(6049, 'Product A', 'Brand Y', 'Clothing', 5.0, 839, 84, 0.22, 'Large', 5.51, 'White', 'Glass', '2018-07-02 20:56:33', '2022-11-14 02:03:19', 313, 100.26),
(3833, 'Product A', 'Brand Z', 'Groceries', 4.3, 88, 74, 0.1, 'Small', 2.09, 'Black', 'Plastic', '2018-05-10 23:03:29', '2023-11-28 18:40:35', 1, 384.25),
(5806, 'Product C', 'Brand Y', 'Groceries', 3.7, 610, 61, 0.44, 'Large', 9.23, 'Red', 'Wood', '2019-11-09 05:55:35', '2022-11-13 06:40:12', 77, 427.34),
(2457, 'Product A', 'Brand Y', 'Electronics', 2.6, 588, 91, 0.32, 'Medium', 0.86, 'White', 'Metal', '2018-07-05 08:09:22', '2022-11-17 16:33:10', 86, 663.36),
(7291, 'Product C', 'Brand Z', 'Clothing', 3.3, 490, 62, 0.29, 'Large', 2.67, 'Black', 'Wood', '2018-09-21 21:19:07', '2022-06-27 07:25:17', 232, 392.31),
(8010, 'Product C', 'Brand X', 'Electronics', 4.5, 523, 91, 0.33, 'Large', 2.13, 'Red', 'Wood', '2019-04-01 07:15:13', '2023-11-25 11:31:12', 7, 299.7),
(6486, 'Product A', 'Brand X', 'Toys', 3.0, 202, 27, 0.17, 'Small', 0.69, 'Blue', 'Metal', '2018-02-05 20:27:44', '2023-02-09 01:43:21', 158, 409.93),
(2593, 'Product D', 'Brand Z', 'Toys', 2.7, 762, 74, 0.38, 'Large', 1.02, 'Green', 'Metal', '2018-11-30 14:20:56', '2023-09-17 00:03:58', 160, 100.86),
(7307, 'Product D', 'Brand Z', 'Toys', 1.9, 355, 45, 0.02, 'Medium', 3.56, 'Green', 'Wood', '2019-01-02 22:21:40', '2023-02-10 22:47:23', 199, 62.47),
(4103, 'Product C', 'Brand Y', 'Electronics', 3.0, 596, 90, 0.45, 'Large', 7.44, 'Red', 'Wood', '2019-10-15 05:40:16', '2022-07-29 04:01:14', 270, 718.62),
(7077, 'Product A', 'Brand Z', 'Groceries', 3.3, 502, 84, 0.2, 'Small', 9.95, 'Blue', 'Wood', '2018-10-05 09:11:35', '2022-04-06 07:49:49', 112, 589.1),
(3767, 'Product A', 'Brand Y', 'Furniture', 3.8, 700, 67, 0.06, 'Small', 6.96, 'Green', 'Glass', '2018-11-30 10:54:27', '2023-05-15 00:45:08', 137, 237.01),
(258, 'Product A', 'Brand Z', 'Toys', 3.2, 205, 95, 0.03, 'Medium', 2.13, 'Black', 'Metal', '2019-04-22 10:30:03', '2022-10-21 10:46:51', 137, 272.0),
(5052, 'Product D', 'Brand X', 'Groceries', 1.9, 103, 87, 0.33, 'Medium', 3.8, 'Red', 'Plastic', '2019-07-08 13:14:45', '2022-10-29 22:08:51', 250, 590.66),
(6295, 'Product B', 'Brand X', 'Clothing', 3.7, 820, 23, 0.31, 'Small', 4.02, 'Blue', 'Plastic', '2019-10-02 01:53:46', '2023-03-30 14:35:48', 150, 672.36),
(7392, 'Product D', 'Brand X', 'Toys', 1.3, 13, 5, 0.5, 'Small', 2.26, 'Black', 'Plastic', '2019-08-08 17:44:20', '2022-08-04 20:08:35', 154, 178.54),
(5392, 'Product D', 'Brand Y', 'Clothing', 3.3, 928, 78, 0.43, 'Small', 8.09, 'Black', 'Plastic', '2018-08-29 10:18:02', '2022-11-04 10:27:38', 276, 305.23),
(7113, 'Product A', 'Brand X', 'Toys', 3.2, 649, 40, 0.26, 'Medium', 3.56, 'White', 'Glass', '2018-06-21 21:58:32', '2023-10-16 13:59:11', 59, 173.8),
(8757, 'Product B', 'Brand Y', 'Groceries', 1.7, 474, 6, 0.19, 'Small', 7.88, 'Green', 'Metal', '2018-05-12 03:58:44', '2023-08-18 17:38:42', 360, 573.35),
(7061, 'Product D', 'Brand Z', 'Furniture', 4.4, 679, 83, 0.18, 'Large', 6.02, 'Red', 'Glass', '2018-09-07 07:10:55', '2023-01-06 08:10:33', 359, 272.17),
(8348, 'Product B', 'Brand Z', 'Toys', 4.3, 253, 54, 0.02, 'Medium', 9.4, 'Black', 'Metal', '2018-08-23 00:56:23', '2023-06-19 08:30:42', 110, 915.09),
(2900, 'Product D', 'Brand Y', 'Clothing', 4.5, 223, 65, 0.42, 'Medium', 6.02, 'Blue', 'Glass', '2019-10-30 08:37:32', '2023-04-23 09:13:09', 242, 816.23),
(8378, 'Product C', 'Brand Y', 'Clothing', 4.7, 203, 60, 0.18, 'Medium', 4.52, 'Blue', 'Plastic', '2018-06-28 15:10:09', '2023-06-15 00:51:37', 52, 569.78),
(2913, 'Product D', 'Brand X', 'Toys', 2.8, 122, 11, 0.2, 'Small', 6.08, 'Green', 'Wood', '2019-02-04 18:57:38', '2023-10-07 18:15:05', 319, 632.12),
(8768, 'Product B', 'Brand X', 'Clothing', 4.3, 469, 86, 0.28, 'Large', 4.1, 'Black', 'Glass', '2018-12-05 00:50:50', '2022-06-03 12:44:42', 312, 800.59),
(2574, 'Product D', 'Brand X', 'Groceries', 1.5, 622, 92, 0.02, 'Small', 6.7, 'White', 'Wood', '2018-01-21 06:53:32', '2022-02-08 23:43:50', 275, 709.52),
(7152, 'Product A', 'Brand X', 'Groceries', 2.2, 969, 70, 0.23, 'Medium', 1.66, 'White', 'Metal', '2019-05-27 11:21:51', '2023-03-09 01:20:13', 323, 132.28),
(100, 'Product D', 'Brand Y', 'Toys', 2.4, 521, 87, 0.35, 'Large', 6.68, 'Red', 'Wood', '2018-09-23 05:24:09', '2023-02-17 15:50:47', 210, 629.45),
(5647, 'Product A', 'Brand Z', 'Toys', 1.7, 675, 75, 0.3, 'Large', 1.78, 'Black', 'Wood', '2018-12-03 15:51:03', '2023-02-12 18:14:51', 341, 175.27),
(6698, 'Product B', 'Brand X', 'Furniture', 2.5, 276, 71, 0.46, 'Medium', 8.99, 'Green', 'Plastic', '2018-11-20 21:00:20', '2023-08-20 11:28:56', 332, 685.53),
(9463, 'Product A', 'Brand Y', 'Toys', 1.9, 580, 90, 0.02, 'Medium', 6.05, 'Black', 'Plastic', '2018-01-12 16:06:56', '2023-09-02 10:31:15', 212, 987.76),
(8637, 'Product C', 'Brand Y', 'Toys', 2.6, 956, 43, 0.34, 'Small', 6.83, 'Red', 'Wood', '2019-02-11 04:08:43', '2022-07-29 05:58:30', 357, 367.28),
(8464, 'Product A', 'Brand X', 'Clothing', 4.5, 267, 33, 0.05, 'Medium', 9.29, 'Green', 'Wood', '2018-11-08 04:09:04', '2023-07-25 02:25:14', 157, 833.18),
(4823, 'Product A', 'Brand Z', 'Electronics', 4.1, 236, 11, 0.11, 'Large', 2.06, 'White', 'Metal', '2019-06-14 04:03:55', '2022-05-23 15:28:01', 132, 618.24),
(5413, 'Product D', 'Brand X', 'Toys', 1.5, 558, 25, 0.1, 'Medium', 7.82, 'Red', 'Plastic', '2018-01-22 16:53:11', '2022-10-16 04:10:51', 294, 81.6),
(7782, 'Product D', 'Brand Y', 'Electronics', 3.9, 833, 93, 0.48, 'Large', 9.35, 'Blue', 'Glass', '2019-12-07 11:42:32', '2023-05-01 01:01:46', 137, 326.04),
(9466, 'Product A', 'Brand X', 'Toys', 1.1, 566, 54, 0.48, 'Large', 1.54, 'Blue', 'Wood', '2018-01-16 04:17:21', '2023-07-20 00:44:15', 229, 386.6),
(3697, 'Product B', 'Brand Z', 'Groceries', 4.9, 903, 72, 0.42, 'Medium', 9.65, 'Blue', 'Metal', '2019-09-30 10:28:34', '2022-08-14 21:10:43', 346, 843.12),
(3946, 'Product C', 'Brand Y', 'Furniture', 1.8, 256, 63, 0.05, 'Small', 8.28, 'Black', 'Glass', '2019-10-25 00:07:03', '2023-08-20 12:49:51', 246, 366.63),
(8594, 'Product A', 'Brand Y', 'Furniture', 4.6, 994, 66, 0.25, 'Small', 7.76, 'Green', 'Metal', '2019-12-28 04:53:23', '2022-06-15 02:41:15', 47, 212.82),
(1877, 'Product A', 'Brand Z', 'Clothing', 3.6, 191, 46, 0.08, 'Medium', 8.03, 'Green', 'Wood', '2019-08-16 17:31:17', '2023-02-04 14:27:17', 190, 349.41),
(1082, 'Product B', 'Brand Z', 'Clothing', 1.8, 685, 47, 0.35, 'Medium', 1.33, 'Green', 'Metal', '2019-10-15 19:36:11', '2023-12-11 23:57:51', 338, 844.21);

-- promotions: unchanged from 2NF, no transitive dependencies found
CREATE TABLE promotions (
    promotion_id              INT PRIMARY KEY,
    promotion_type            VARCHAR(30),
    promotion_start_date      DATETIME,
    promotion_end_date        DATETIME,
    promotion_effectiveness   ENUM('High','Medium','Low'),
    promotion_channel         VARCHAR(30),
    promotion_target_audience VARCHAR(30)
);

INSERT INTO promotions (promotion_id, promotion_type, promotion_start_date, promotion_end_date, promotion_effectiveness, promotion_channel, promotion_target_audience) VALUES
(271, '20% Off', '2021-07-14 14:28:42', '2022-12-30 13:04:13', 'High', 'Online', 'New Customers'),
(631, 'Flash Sale', '2021-09-23 04:26:09', '2022-09-13 03:16:26', 'Low', 'Social Media', 'New Customers'),
(879, 'Flash Sale', '2021-06-13 12:31:15', '2022-03-13 00:53:35', 'Low', 'Online', 'New Customers'),
(211, 'Buy One Get One Free', '2021-05-23 05:42:48', '2022-02-06 00:42:30', 'High', 'Social Media', 'Returning Customers'),
(862, 'Flash Sale', '2021-04-19 04:55:32', '2022-12-04 13:07:09', 'Medium', 'Online', 'New Customers'),
(171, 'Buy One Get One Free', '2021-06-22 22:55:54', '2022-05-11 04:36:17', 'High', 'Social Media', 'Returning Customers'),
(664, 'Buy One Get One Free', '2021-06-07 16:39:20', '2022-11-04 11:10:31', 'High', 'Social Media', 'Returning Customers'),
(733, 'Buy One Get One Free', '2021-01-22 12:56:56', '2022-03-02 03:29:31', 'Low', 'In-store', 'New Customers'),
(429, 'Flash Sale', '2021-05-30 14:38:58', '2022-07-12 07:53:21', 'Medium', 'In-store', 'New Customers'),
(516, '20% Off', '2021-03-29 15:56:01', '2022-12-31 14:47:35', 'Low', 'In-store', 'Returning Customers'),
(257, 'Buy One Get One Free', '2021-06-09 08:29:58', '2022-12-23 10:22:14', 'Low', 'Online', 'New Customers'),
(603, '20% Off', '2021-07-10 06:45:07', '2022-12-02 08:27:29', 'Low', 'Online', 'Returning Customers'),
(586, 'Flash Sale', '2021-11-11 02:23:25', '2022-08-27 09:11:03', 'Low', 'In-store', 'Returning Customers'),
(85, '20% Off', '2021-06-07 07:51:49', '2022-12-15 22:22:09', 'High', 'Online', 'New Customers'),
(215, 'Buy One Get One Free', '2021-07-16 13:25:38', '2022-04-10 15:28:39', 'Medium', 'In-store', 'New Customers'),
(661, 'Buy One Get One Free', '2021-07-23 04:19:26', '2022-07-22 14:47:39', 'Low', 'In-store', 'Returning Customers'),
(769, '20% Off', '2021-05-15 12:02:53', '2022-07-17 00:27:04', 'Medium', 'Online', 'Returning Customers'),
(179, '20% Off', '2021-07-03 12:24:41', '2022-08-15 19:11:12', 'Medium', 'Online', 'New Customers'),
(497, 'Buy One Get One Free', '2021-11-19 05:11:51', '2022-11-11 20:29:47', 'High', 'In-store', 'New Customers'),
(263, 'Buy One Get One Free', '2021-06-15 17:39:46', '2022-08-08 14:11:21', 'Medium', 'Online', 'New Customers'),
(270, 'Flash Sale', '2021-04-10 14:49:38', '2022-08-13 06:20:14', 'Medium', 'Online', 'Returning Customers'),
(960, '20% Off', '2021-08-28 16:02:41', '2022-07-26 07:52:49', 'High', 'In-store', 'New Customers'),
(462, '20% Off', '2021-07-15 18:15:39', '2022-07-09 06:37:01', 'High', 'Social Media', 'New Customers'),
(789, 'Flash Sale', '2021-03-31 13:11:27', '2022-08-21 12:02:19', 'Medium', 'Social Media', 'New Customers'),
(99, 'Buy One Get One Free', '2021-04-19 15:22:21', '2022-05-21 10:13:07', 'High', 'Social Media', 'New Customers'),
(786, '20% Off', '2021-07-22 03:18:10', '2022-05-10 19:11:29', 'Medium', 'In-store', 'Returning Customers'),
(915, '20% Off', '2021-08-08 08:33:03', '2022-05-24 11:35:10', 'High', 'Social Media', 'New Customers'),
(308, '20% Off', '2021-06-07 12:51:10', '2022-09-07 15:28:25', 'Low', 'Online', 'Returning Customers'),
(334, '20% Off', '2021-07-30 18:47:36', '2022-04-23 15:15:10', 'Low', 'Online', 'Returning Customers'),
(283, '20% Off', '2021-01-25 18:14:45', '2022-03-01 21:07:49', 'High', 'In-store', 'Returning Customers'),
(416, 'Buy One Get One Free', '2021-04-27 15:07:17', '2022-05-09 11:14:20', 'Medium', 'Social Media', 'Returning Customers'),
(282, 'Flash Sale', '2021-01-22 04:02:24', '2022-06-19 02:26:06', 'Low', 'In-store', 'New Customers'),
(269, 'Flash Sale', '2021-11-12 05:58:16', '2022-06-10 01:31:59', 'High', 'In-store', 'New Customers'),
(407, 'Flash Sale', '2021-06-04 11:16:45', '2022-10-18 02:50:42', 'Medium', 'In-store', 'Returning Customers'),
(670, '20% Off', '2021-02-25 21:41:42', '2022-10-04 03:39:11', 'Low', 'Online', 'Returning Customers'),
(711, '20% Off', '2021-04-29 15:26:24', '2022-05-02 20:58:22', 'Low', 'In-store', 'New Customers'),
(237, '20% Off', '2021-02-17 06:21:54', '2022-04-13 07:36:45', 'Low', 'Online', 'New Customers'),
(906, 'Flash Sale', '2021-04-11 06:51:06', '2022-02-10 15:06:38', 'High', 'Social Media', 'Returning Customers'),
(821, '20% Off', '2021-01-11 04:12:07', '2022-08-21 16:49:33', 'High', 'Social Media', 'Returning Customers'),
(805, 'Buy One Get One Free', '2021-10-31 21:43:29', '2022-07-23 22:21:22', 'Medium', 'Social Media', 'New Customers'),
(127, '20% Off', '2021-04-23 18:12:58', '2022-02-03 13:57:01', 'Medium', 'Social Media', 'New Customers'),
(635, '20% Off', '2021-08-24 06:48:57', '2022-10-24 09:26:40', 'Low', 'Social Media', 'Returning Customers'),
(726, 'Flash Sale', '2021-04-02 12:09:21', '2022-07-05 11:10:25', 'Medium', 'Social Media', 'Returning Customers'),
(27, 'Buy One Get One Free', '2021-08-14 09:34:22', '2022-06-18 13:24:44', 'Low', 'In-store', 'Returning Customers'),
(687, 'Buy One Get One Free', '2021-02-24 03:55:54', '2022-09-20 10:49:24', 'Low', 'In-store', 'Returning Customers'),
(241, 'Flash Sale', '2021-09-04 08:01:14', '2022-12-16 00:17:52', 'Low', 'Online', 'Returning Customers'),
(502, 'Flash Sale', '2021-11-14 17:45:17', '2022-03-06 15:54:18', 'Low', 'In-store', 'New Customers'),
(877, 'Flash Sale', '2021-04-08 20:52:06', '2022-11-15 05:52:17', 'Low', 'In-store', 'New Customers'),
(444, '20% Off', '2021-05-01 12:09:56', '2022-12-03 21:08:23', 'Low', 'Social Media', 'Returning Customers'),
(60, 'Buy One Get One Free', '2021-02-18 14:08:58', '2022-12-18 07:16:56', 'High', 'In-store', 'New Customers'),
(885, 'Flash Sale', '2021-08-11 13:40:27', '2022-03-04 07:25:54', 'High', 'In-store', 'New Customers'),
(275, 'Flash Sale', '2021-08-30 02:00:13', '2022-01-04 03:56:40', 'High', 'In-store', 'Returning Customers'),
(567, '20% Off', '2021-06-20 04:01:57', '2022-11-29 10:47:35', 'Low', 'In-store', 'New Customers'),
(943, 'Buy One Get One Free', '2021-11-01 12:50:58', '2022-12-25 12:18:34', 'Medium', 'Social Media', 'Returning Customers'),
(154, 'Buy One Get One Free', '2021-05-14 22:58:59', '2022-08-10 19:58:46', 'Medium', 'Online', 'Returning Customers'),
(809, 'Flash Sale', '2021-11-19 17:41:51', '2022-11-30 03:52:18', 'High', 'In-store', 'Returning Customers'),
(155, 'Buy One Get One Free', '2021-07-10 15:33:16', '2022-07-11 22:38:14', 'Low', 'In-store', 'Returning Customers'),
(301, '20% Off', '2021-10-08 14:54:22', '2022-07-29 03:51:24', 'High', 'Online', 'Returning Customers'),
(123, 'Buy One Get One Free', '2021-01-31 22:39:00', '2022-08-02 14:53:58', 'Low', 'Online', 'Returning Customers'),
(632, 'Flash Sale', '2021-07-13 12:54:09', '2022-08-10 17:44:17', 'Medium', 'Social Media', 'Returning Customers'),
(801, '20% Off', '2021-09-26 20:16:56', '2022-12-19 07:10:07', 'Medium', 'Online', 'New Customers'),
(207, 'Flash Sale', '2021-07-03 13:28:23', '2022-01-15 17:42:04', 'High', 'In-store', 'New Customers'),
(66, '20% Off', '2021-12-13 03:47:59', '2022-05-21 05:10:54', 'Medium', 'In-store', 'Returning Customers'),
(388, 'Flash Sale', '2021-11-11 08:57:42', '2022-09-24 19:09:12', 'High', 'In-store', 'Returning Customers'),
(305, 'Flash Sale', '2021-07-08 12:47:05', '2022-05-18 17:33:53', 'Low', 'Social Media', 'New Customers'),
(689, 'Flash Sale', '2021-12-31 18:17:24', '2022-06-01 09:36:45', 'High', 'In-store', 'Returning Customers'),
(52, 'Flash Sale', '2021-08-03 00:01:48', '2022-09-21 13:32:07', 'Medium', 'Social Media', 'New Customers'),
(707, '20% Off', '2021-06-19 21:38:04', '2022-06-24 22:13:15', 'Low', 'Online', 'Returning Customers'),
(647, 'Flash Sale', '2021-11-23 15:49:55', '2022-12-01 10:28:53', 'High', 'In-store', 'New Customers'),
(568, 'Buy One Get One Free', '2021-02-25 20:15:04', '2022-05-27 14:44:10', 'Low', 'Online', 'Returning Customers'),
(302, 'Flash Sale', '2021-03-06 10:56:45', '2022-11-03 07:23:37', 'Low', 'Online', 'New Customers'),
(251, 'Flash Sale', '2021-02-08 22:54:05', '2022-02-06 07:35:39', 'Medium', 'Social Media', 'Returning Customers'),
(674, 'Flash Sale', '2021-09-02 16:18:33', '2022-02-06 01:50:47', 'Low', 'In-store', 'Returning Customers'),
(54, '20% Off', '2021-06-27 14:07:41', '2022-01-06 10:18:42', 'Low', 'In-store', 'New Customers'),
(296, 'Buy One Get One Free', '2021-09-09 12:55:43', '2022-11-11 11:04:11', 'Low', 'In-store', 'New Customers'),
(748, '20% Off', '2021-08-19 11:01:34', '2022-12-27 16:03:34', 'High', 'Social Media', 'Returning Customers'),
(806, '20% Off', '2021-10-02 03:45:53', '2022-01-25 13:41:54', 'High', 'Online', 'New Customers'),
(354, 'Flash Sale', '2021-09-28 12:50:05', '2022-05-23 07:35:36', 'Medium', 'In-store', 'Returning Customers'),
(382, 'Flash Sale', '2021-08-13 19:41:12', '2022-05-02 20:40:34', 'High', 'Social Media', 'Returning Customers'),
(209, 'Flash Sale', '2021-08-28 07:27:00', '2022-11-14 06:37:50', 'Low', 'Social Media', 'New Customers'),
(350, '20% Off', '2021-04-03 20:18:45', '2022-11-04 09:18:26', 'High', 'In-store', 'New Customers'),
(459, 'Buy One Get One Free', '2021-10-04 22:29:25', '2022-05-30 07:13:01', 'High', 'Online', 'New Customers'),
(994, 'Buy One Get One Free', '2021-10-27 19:54:28', '2022-06-16 14:01:40', 'Medium', 'Social Media', 'Returning Customers'),
(480, 'Buy One Get One Free', '2021-08-13 05:34:22', '2022-06-19 18:16:28', 'High', 'Online', 'Returning Customers'),
(618, 'Buy One Get One Free', '2021-09-12 09:35:57', '2022-05-15 05:12:14', 'Low', 'Online', 'New Customers'),
(342, 'Buy One Get One Free', '2021-11-01 10:54:19', '2022-08-02 08:41:49', 'Low', 'Online', 'Returning Customers'),
(278, '20% Off', '2021-10-01 03:48:02', '2022-02-23 18:55:48', 'High', 'Social Media', 'New Customers'),
(432, '20% Off', '2021-08-31 19:17:54', '2022-07-28 20:32:13', 'High', 'In-store', 'Returning Customers'),
(543, 'Buy One Get One Free', '2021-12-08 23:17:56', '2022-09-09 13:54:22', 'Medium', 'Social Media', 'New Customers'),
(684, 'Buy One Get One Free', '2021-02-08 15:45:36', '2022-08-19 02:33:11', 'Low', 'Social Media', 'New Customers'),
(134, 'Buy One Get One Free', '2021-06-16 09:43:36', '2022-09-24 13:32:50', 'Medium', 'Online', 'New Customers'),
(273, '20% Off', '2021-07-04 01:28:42', '2022-11-09 17:55:53', 'High', 'In-store', 'Returning Customers'),
(344, '20% Off', '2021-04-12 00:07:48', '2022-12-18 02:38:10', 'High', 'In-store', 'New Customers'),
(139, 'Buy One Get One Free', '2021-03-24 09:49:00', '2022-07-07 07:34:22', 'Low', 'In-store', 'Returning Customers'),
(189, 'Buy One Get One Free', '2021-02-14 04:10:44', '2022-10-04 11:53:46', 'High', 'Social Media', 'Returning Customers'),
(94, 'Flash Sale', '2021-06-25 13:55:34', '2022-02-19 10:30:20', 'Low', 'Social Media', 'New Customers'),
(347, 'Flash Sale', '2021-05-09 14:04:57', '2022-07-10 11:38:39', 'High', 'Social Media', 'Returning Customers'),
(712, 'Buy One Get One Free', '2021-12-01 08:03:20', '2022-09-08 06:28:03', 'High', 'Social Media', 'Returning Customers'),
(973, 'Flash Sale', '2021-11-18 02:34:32', '2022-05-29 16:56:50', 'Medium', 'Social Media', 'Returning Customers'),
(757, '20% Off', '2021-10-10 10:56:08', '2022-07-12 22:52:18', 'Medium', 'Online', 'New Customers'),
(193, 'Flash Sale', '2021-05-28 06:37:08', '2022-05-18 10:16:32', 'Medium', 'Social Media', 'New Customers'),
(8, '20% Off', '2021-02-25 14:32:05', '2022-12-01 09:28:20', 'Medium', 'Online', 'Returning Customers'),
(345, 'Buy One Get One Free', '2021-08-30 02:16:18', '2022-12-02 00:42:59', 'Low', 'Online', 'Returning Customers'),
(191, '20% Off', '2021-12-16 18:49:09', '2022-03-22 19:45:09', 'Low', 'Social Media', 'New Customers'),
(500, 'Flash Sale', '2021-01-02 14:22:10', '2022-01-17 15:25:33', 'Low', 'Social Media', 'Returning Customers'),
(138, '20% Off', '2021-07-03 22:29:00', '2022-03-12 08:20:43', 'Low', 'In-store', 'Returning Customers'),
(725, '20% Off', '2021-02-19 15:37:00', '2022-07-17 14:30:58', 'Low', 'Social Media', 'New Customers'),
(265, 'Flash Sale', '2021-02-21 10:49:08', '2022-08-25 16:34:38', 'Low', 'Social Media', 'New Customers'),
(29, '20% Off', '2021-10-16 09:55:44', '2022-01-30 15:52:20', 'Low', 'Social Media', 'New Customers'),
(329, 'Flash Sale', '2021-07-27 06:43:43', '2022-05-15 03:03:52', 'Low', 'In-store', 'New Customers'),
(473, '20% Off', '2021-03-14 04:23:50', '2022-05-01 06:52:40', 'High', 'In-store', 'Returning Customers'),
(859, 'Buy One Get One Free', '2021-05-11 22:34:16', '2022-09-16 02:21:20', 'Medium', 'In-store', 'Returning Customers'),
(989, 'Flash Sale', '2021-04-17 03:22:47', '2022-10-07 20:36:57', 'Low', 'Online', 'Returning Customers'),
(776, 'Flash Sale', '2021-04-11 03:34:48', '2022-08-31 23:34:12', 'High', 'In-store', 'Returning Customers'),
(718, 'Buy One Get One Free', '2021-02-21 14:28:55', '2022-06-28 18:36:10', 'Low', 'Online', 'Returning Customers'),
(187, '20% Off', '2021-05-09 15:43:19', '2022-01-27 20:17:29', 'High', 'Online', 'New Customers'),
(837, 'Buy One Get One Free', '2021-07-30 15:24:44', '2022-11-22 22:22:09', 'High', 'In-store', 'New Customers'),
(419, 'Flash Sale', '2021-09-17 03:09:04', '2022-09-22 20:31:28', 'Medium', 'Social Media', 'New Customers'),
(258, 'Flash Sale', '2021-04-19 15:15:12', '2022-09-27 23:55:46', 'Medium', 'Social Media', 'New Customers'),
(100, '20% Off', '2021-09-06 05:40:56', '2022-11-08 14:33:14', 'Low', 'Social Media', 'Returning Customers'),
(745, 'Buy One Get One Free', '2021-03-17 16:08:44', '2022-04-01 19:43:05', 'High', 'Social Media', 'Returning Customers'),
(238, 'Flash Sale', '2021-04-17 23:36:16', '2022-08-20 07:53:31', 'High', 'In-store', 'New Customers'),
(850, 'Flash Sale', '2021-09-23 11:20:57', '2022-11-26 17:32:39', 'High', 'Social Media', 'New Customers'),
(739, 'Buy One Get One Free', '2021-05-15 16:48:13', '2022-11-02 04:34:21', 'Low', 'Social Media', 'Returning Customers'),
(613, '20% Off', '2021-11-27 20:03:08', '2022-03-13 02:31:15', 'Low', 'Social Media', 'Returning Customers'),
(26, '20% Off', '2021-09-03 14:15:35', '2022-06-23 05:53:48', 'Medium', 'Online', 'New Customers'),
(81, 'Buy One Get One Free', '2021-12-07 23:46:28', '2022-07-27 07:08:52', 'High', 'Online', 'Returning Customers'),
(825, 'Buy One Get One Free', '2021-05-20 05:18:31', '2022-03-14 04:17:00', 'Medium', 'In-store', 'Returning Customers'),
(365, 'Buy One Get One Free', '2021-09-21 03:51:01', '2022-05-17 21:46:44', 'Low', 'Online', 'New Customers'),
(574, 'Flash Sale', '2021-10-18 09:04:50', '2022-02-11 03:51:17', 'Low', 'Social Media', 'New Customers'),
(392, 'Flash Sale', '2021-12-04 22:22:14', '2022-01-25 18:57:34', 'Low', 'In-store', 'Returning Customers'),
(68, 'Buy One Get One Free', '2021-04-17 14:47:27', '2022-03-27 23:59:40', 'High', 'Social Media', 'New Customers'),
(508, 'Buy One Get One Free', '2021-06-28 17:52:51', '2022-03-16 00:15:33', 'High', 'Social Media', 'New Customers'),
(891, 'Flash Sale', '2021-01-01 14:52:20', '2022-05-12 16:37:07', 'Medium', 'Social Media', 'Returning Customers'),
(577, '20% Off', '2021-06-09 05:36:09', '2022-05-08 17:31:45', 'Medium', 'Online', 'New Customers'),
(849, 'Buy One Get One Free', '2021-03-01 02:37:48', '2022-12-11 11:35:46', 'Medium', 'In-store', 'New Customers');

-- stores: city/state removed — both now resolved via locations
CREATE TABLE stores (
    store_location VARCHAR(30) PRIMARY KEY,
    store_zip_code VARCHAR(20),
    FOREIGN KEY (store_zip_code) REFERENCES locations(zip_code)
);

INSERT INTO stores (store_location, store_zip_code) VALUES
('Location A', '88500'),
('Location C', '30046'),
('Location B', '72623'),
('Location D', '72175');

-- date_dim: date-derived fields extracted from transactions
-- day_of_week, season, weekend etc. are determined by the date,
-- not independently by the transaction
CREATE TABLE date_dim (
    date_id          INT PRIMARY KEY,
    full_datetime    DATETIME UNIQUE,
    transaction_hour INT,
    day_of_week      VARCHAR(15),
    week_of_year     INT,
    month_of_year    INT,
    season           VARCHAR(20),
    holiday_season   ENUM('Yes','No'),
    weekend          ENUM('Yes','No')
);

INSERT INTO date_dim (date_id, full_datetime, transaction_hour, day_of_week,
    week_of_year, month_of_year, season, holiday_season, weekend) VALUES
(1, '2020-10-11 10:08:52', 18, 'Wednesday', 27, 7, 'Spring', 'No', 'Yes'),
(2, '2021-12-08 01:07:40', 15, 'Friday', 20, 2, 'Summer', 'No', 'Yes'),
(3, '2020-02-17 09:40:48', 9, 'Saturday', 35, 6, 'Winter', 'Yes', 'Yes'),
(4, '2020-08-13 00:43:14', 13, 'Friday', 42, 8, 'Winter', 'Yes', 'No'),
(5, '2021-07-02 11:59:03', 17, 'Monday', 37, 3, 'Summer', 'Yes', 'Yes'),
(6, '2020-12-01 16:31:54', 19, 'Saturday', 50, 2, 'Summer', 'Yes', 'No'),
(7, '2020-03-14 22:58:48', 15, 'Thursday', 12, 10, 'Spring', 'No', 'No'),
(8, '2021-11-17 15:56:04', 22, 'Saturday', 3, 9, 'Summer', 'Yes', 'Yes'),
(9, '2020-05-18 08:48:18', 19, 'Sunday', 6, 10, 'Winter', 'Yes', 'No'),
(10, '2020-03-10 18:03:08', 19, 'Saturday', 33, 8, 'Spring', 'Yes', 'Yes'),
(11, '2021-10-13 08:07:17', 15, 'Sunday', 43, 11, 'Winter', 'No', 'Yes'),
(12, '2021-01-26 14:31:38', 19, 'Wednesday', 26, 9, 'Fall', 'Yes', 'Yes'),
(13, '2021-04-01 14:27:15', 0, 'Tuesday', 33, 6, 'Summer', 'Yes', 'No'),
(14, '2020-12-08 12:50:49', 11, 'Sunday', 36, 6, 'Winter', 'Yes', 'No'),
(15, '2021-06-17 09:35:20', 1, 'Wednesday', 6, 3, 'Fall', 'No', 'Yes'),
(16, '2021-06-08 17:28:08', 7, 'Sunday', 46, 11, 'Summer', 'Yes', 'Yes'),
(17, '2021-06-11 03:32:41', 12, 'Sunday', 22, 2, 'Spring', 'Yes', 'Yes'),
(18, '2020-05-28 00:36:24', 9, 'Monday', 12, 5, 'Summer', 'Yes', 'No'),
(19, '2021-09-05 05:21:54', 13, 'Thursday', 23, 12, 'Summer', 'No', 'No'),
(20, '2021-08-11 22:50:13', 18, 'Wednesday', 47, 9, 'Fall', 'Yes', 'Yes'),
(21, '2020-07-04 12:42:16', 22, 'Thursday', 21, 8, 'Summer', 'No', 'Yes'),
(22, '2020-02-28 12:33:05', 3, 'Saturday', 52, 9, 'Summer', 'No', 'Yes'),
(23, '2021-11-08 21:20:37', 11, 'Sunday', 11, 11, 'Fall', 'No', 'No'),
(24, '2020-06-14 04:24:04', 20, 'Tuesday', 12, 2, 'Winter', 'No', 'No'),
(25, '2020-05-25 16:21:01', 1, 'Wednesday', 33, 6, 'Spring', 'Yes', 'Yes'),
(26, '2020-02-08 02:45:45', 3, 'Wednesday', 6, 9, 'Spring', 'No', 'No'),
(27, '2020-08-06 16:52:36', 12, 'Wednesday', 34, 9, 'Summer', 'No', 'Yes'),
(28, '2021-03-06 22:31:28', 22, 'Thursday', 15, 8, 'Summer', 'Yes', 'No'),
(29, '2021-03-27 13:44:19', 10, 'Monday', 46, 4, 'Winter', 'Yes', 'No'),
(30, '2021-08-24 16:23:51', 22, 'Monday', 45, 9, 'Fall', 'Yes', 'Yes'),
(31, '2021-08-17 14:09:33', 10, 'Monday', 24, 10, 'Spring', 'Yes', 'No'),
(32, '2020-11-15 08:56:17', 17, 'Wednesday', 52, 7, 'Summer', 'Yes', 'Yes'),
(33, '2021-12-06 21:43:03', 17, 'Monday', 20, 12, 'Summer', 'No', 'Yes'),
(34, '2020-05-08 05:45:31', 20, 'Friday', 16, 4, 'Spring', 'No', 'Yes'),
(35, '2020-04-15 03:15:37', 10, 'Tuesday', 38, 11, 'Winter', 'No', 'No'),
(36, '2021-11-24 02:47:47', 12, 'Sunday', 21, 12, 'Fall', 'No', 'No'),
(37, '2021-12-16 06:30:28', 6, 'Wednesday', 50, 3, 'Summer', 'No', 'Yes'),
(38, '2020-12-08 03:47:48', 11, 'Thursday', 39, 2, 'Fall', 'No', 'Yes'),
(39, '2021-12-26 01:38:25', 10, 'Thursday', 49, 3, 'Fall', 'No', 'Yes'),
(40, '2020-10-09 15:59:46', 7, 'Friday', 12, 3, 'Spring', 'Yes', 'No'),
(41, '2021-01-30 15:29:06', 12, 'Friday', 12, 1, 'Spring', 'Yes', 'Yes'),
(42, '2020-01-09 04:08:07', 8, 'Friday', 34, 11, 'Spring', 'Yes', 'No'),
(43, '2020-08-12 15:04:46', 11, 'Thursday', 14, 4, 'Fall', 'Yes', 'No'),
(44, '2021-09-19 01:35:46', 17, 'Wednesday', 24, 11, 'Winter', 'No', 'No'),
(45, '2021-10-14 11:15:13', 9, 'Wednesday', 4, 3, 'Fall', 'No', 'Yes'),
(46, '2020-03-22 16:40:10', 22, 'Monday', 24, 2, 'Fall', 'No', 'No'),
(47, '2021-06-26 01:57:58', 3, 'Thursday', 31, 4, 'Fall', 'Yes', 'No'),
(48, '2020-07-16 08:00:45', 20, 'Friday', 47, 7, 'Spring', 'No', 'No'),
(49, '2021-10-15 20:32:41', 10, 'Tuesday', 14, 10, 'Spring', 'No', 'Yes'),
(50, '2021-10-18 12:34:53', 20, 'Sunday', 44, 3, 'Winter', 'Yes', 'Yes'),
(51, '2021-08-20 11:07:43', 6, 'Monday', 25, 7, 'Spring', 'No', 'Yes'),
(52, '2021-05-09 19:43:19', 11, 'Wednesday', 23, 4, 'Winter', 'Yes', 'Yes'),
(53, '2020-02-03 18:52:19', 13, 'Sunday', 29, 4, 'Winter', 'Yes', 'Yes'),
(54, '2021-03-16 20:46:16', 1, 'Saturday', 10, 11, 'Fall', 'Yes', 'Yes'),
(55, '2020-07-27 17:05:06', 15, 'Tuesday', 11, 8, 'Winter', 'Yes', 'Yes'),
(56, '2021-12-27 02:48:18', 23, 'Saturday', 46, 5, 'Fall', 'Yes', 'No'),
(57, '2021-04-30 09:26:17', 3, 'Tuesday', 16, 6, 'Spring', 'Yes', 'No'),
(58, '2020-09-13 19:46:28', 14, 'Thursday', 22, 8, 'Spring', 'Yes', 'Yes'),
(59, '2021-06-29 05:37:10', 6, 'Thursday', 15, 11, 'Spring', 'Yes', 'No'),
(60, '2020-07-23 23:46:36', 5, 'Sunday', 15, 6, 'Fall', 'No', 'No'),
(61, '2021-06-29 15:15:34', 15, 'Saturday', 28, 8, 'Fall', 'No', 'Yes'),
(62, '2021-08-28 04:55:00', 8, 'Wednesday', 26, 10, 'Summer', 'Yes', 'Yes'),
(63, '2021-04-14 09:05:24', 21, 'Tuesday', 3, 8, 'Spring', 'Yes', 'No'),
(64, '2021-04-25 08:04:47', 7, 'Wednesday', 30, 10, 'Fall', 'No', 'No'),
(65, '2021-11-26 19:49:02', 10, 'Monday', 30, 3, 'Summer', 'Yes', 'No'),
(66, '2021-02-02 16:52:49', 20, 'Tuesday', 35, 2, 'Fall', 'No', 'No'),
(67, '2021-01-06 13:38:44', 11, 'Friday', 13, 6, 'Spring', 'No', 'Yes'),
(68, '2020-06-28 19:20:03', 5, 'Monday', 6, 6, 'Spring', 'No', 'Yes'),
(69, '2020-08-06 07:45:12', 13, 'Wednesday', 37, 2, 'Summer', 'Yes', 'No'),
(70, '2021-06-06 08:02:33', 6, 'Tuesday', 13, 8, 'Summer', 'No', 'Yes'),
(71, '2021-07-19 04:42:57', 8, 'Saturday', 8, 12, 'Spring', 'Yes', 'No'),
(72, '2021-01-04 01:59:07', 12, 'Friday', 4, 3, 'Winter', 'No', 'No'),
(73, '2020-08-27 04:13:17', 19, 'Monday', 10, 3, 'Summer', 'No', 'Yes'),
(74, '2021-08-26 20:05:13', 22, 'Thursday', 7, 3, 'Spring', 'Yes', 'Yes'),
(75, '2021-08-30 04:36:00', 21, 'Saturday', 12, 6, 'Spring', 'No', 'Yes'),
(76, '2020-12-09 16:32:21', 10, 'Thursday', 19, 5, 'Fall', 'Yes', 'No'),
(77, '2021-12-16 07:06:15', 1, 'Sunday', 49, 10, 'Winter', 'Yes', 'No'),
(78, '2021-06-12 12:22:52', 4, 'Sunday', 50, 9, 'Winter', 'Yes', 'Yes'),
(79, '2021-11-12 08:53:21', 5, 'Tuesday', 39, 4, 'Winter', 'No', 'No'),
(80, '2021-06-04 01:52:28', 8, 'Thursday', 29, 4, 'Winter', 'No', 'Yes'),
(81, '2021-10-28 00:40:46', 20, 'Saturday', 13, 10, 'Winter', 'Yes', 'No'),
(82, '2020-09-05 04:18:38', 16, 'Thursday', 10, 12, 'Spring', 'Yes', 'Yes'),
(83, '2020-08-02 05:50:42', 1, 'Wednesday', 41, 1, 'Winter', 'Yes', 'No'),
(84, '2020-03-21 15:30:10', 15, 'Thursday', 20, 12, 'Spring', 'Yes', 'Yes'),
(85, '2021-05-08 05:00:07', 21, 'Thursday', 29, 5, 'Summer', 'Yes', 'No'),
(86, '2021-04-13 00:56:59', 13, 'Wednesday', 24, 8, 'Spring', 'No', 'No'),
(87, '2021-06-17 22:44:26', 11, 'Sunday', 7, 9, 'Spring', 'Yes', 'No'),
(88, '2020-06-07 19:01:31', 5, 'Sunday', 46, 2, 'Spring', 'Yes', 'No'),
(89, '2020-11-21 12:04:39', 18, 'Tuesday', 24, 4, 'Summer', 'Yes', 'Yes'),
(90, '2020-05-22 16:14:20', 2, 'Sunday', 25, 10, 'Spring', 'No', 'No'),
(91, '2021-03-03 17:58:29', 2, 'Tuesday', 32, 2, 'Winter', 'No', 'No'),
(92, '2020-02-21 21:15:33', 5, 'Saturday', 17, 11, 'Spring', 'No', 'Yes'),
(93, '2020-01-12 17:54:32', 21, 'Tuesday', 35, 5, 'Fall', 'No', 'Yes'),
(94, '2021-05-07 12:22:46', 6, 'Saturday', 43, 7, 'Fall', 'Yes', 'Yes'),
(95, '2020-01-29 14:56:06', 13, 'Wednesday', 48, 6, 'Fall', 'No', 'Yes'),
(96, '2020-10-01 20:41:37', 14, 'Thursday', 51, 9, 'Summer', 'Yes', 'No'),
(97, '2021-04-01 08:15:19', 16, 'Tuesday', 15, 2, 'Spring', 'No', 'Yes'),
(98, '2021-03-06 06:35:40', 1, 'Thursday', 2, 3, 'Spring', 'No', 'No'),
(99, '2021-07-12 12:31:43', 22, 'Wednesday', 35, 9, 'Winter', 'No', 'No'),
(100, '2021-04-22 18:40:10', 4, 'Friday', 17, 6, 'Winter', 'No', 'No'),
(101, '2020-04-16 17:56:31', 5, 'Wednesday', 49, 10, 'Spring', 'Yes', 'No'),
(102, '2020-01-03 19:38:44', 6, 'Wednesday', 51, 6, 'Spring', 'No', 'No'),
(103, '2020-12-24 22:22:40', 21, 'Thursday', 43, 2, 'Summer', 'No', 'Yes'),
(104, '2021-03-29 13:34:48', 19, 'Thursday', 8, 12, 'Winter', 'Yes', 'Yes'),
(105, '2021-02-21 12:16:19', 8, 'Friday', 52, 4, 'Fall', 'No', 'No'),
(106, '2020-12-26 23:00:55', 0, 'Wednesday', 25, 8, 'Winter', 'Yes', 'No'),
(107, '2021-09-08 10:26:19', 17, 'Sunday', 30, 11, 'Spring', 'No', 'Yes'),
(108, '2021-07-18 16:32:55', 21, 'Monday', 43, 7, 'Fall', 'Yes', 'No'),
(109, '2021-05-25 09:36:46', 13, 'Thursday', 5, 4, 'Winter', 'No', 'Yes'),
(110, '2021-02-17 03:58:22', 5, 'Monday', 19, 10, 'Fall', 'No', 'No'),
(111, '2021-10-16 19:50:55', 2, 'Thursday', 13, 8, 'Spring', 'No', 'No'),
(112, '2021-09-09 20:54:42', 12, 'Thursday', 45, 3, 'Spring', 'Yes', 'No'),
(113, '2021-09-25 21:15:47', 18, 'Tuesday', 13, 6, 'Winter', 'No', 'No'),
(114, '2020-12-08 06:16:39', 20, 'Sunday', 35, 5, 'Fall', 'No', 'No'),
(115, '2020-02-02 15:03:17', 4, 'Sunday', 33, 1, 'Winter', 'Yes', 'No'),
(116, '2020-10-27 23:27:57', 6, 'Friday', 30, 6, 'Fall', 'No', 'No'),
(117, '2021-05-31 09:42:16', 18, 'Wednesday', 10, 10, 'Spring', 'Yes', 'Yes'),
(118, '2020-10-20 07:10:31', 17, 'Friday', 31, 11, 'Winter', 'Yes', 'Yes'),
(119, '2020-10-09 21:17:47', 11, 'Thursday', 4, 10, 'Winter', 'Yes', 'No'),
(120, '2021-08-04 10:51:20', 22, 'Friday', 34, 8, 'Spring', 'Yes', 'Yes'),
(121, '2020-08-26 06:32:20', 4, 'Wednesday', 51, 11, 'Spring', 'No', 'No'),
(122, '2021-10-15 03:58:48', 17, 'Thursday', 39, 9, 'Winter', 'Yes', 'No'),
(123, '2021-04-02 02:04:02', 19, 'Sunday', 43, 12, 'Fall', 'No', 'Yes'),
(124, '2021-10-30 21:40:28', 16, 'Thursday', 48, 8, 'Spring', 'No', 'No'),
(125, '2020-07-08 21:15:40', 21, 'Wednesday', 22, 1, 'Spring', 'No', 'Yes'),
(126, '2021-02-11 23:34:50', 15, 'Saturday', 1, 7, 'Summer', 'No', 'Yes'),
(127, '2021-05-30 07:10:36', 9, 'Tuesday', 49, 6, 'Winter', 'Yes', 'No'),
(128, '2021-02-11 19:18:34', 18, 'Thursday', 5, 9, 'Winter', 'Yes', 'No'),
(129, '2021-12-13 03:34:30', 6, 'Thursday', 33, 6, 'Spring', 'Yes', 'Yes'),
(130, '2021-08-10 13:15:02', 15, 'Friday', 45, 1, 'Winter', 'No', 'No'),
(131, '2020-04-24 22:53:08', 1, 'Tuesday', 42, 3, 'Winter', 'No', 'No'),
(132, '2021-12-15 05:13:20', 13, 'Saturday', 11, 3, 'Spring', 'Yes', 'Yes'),
(133, '2020-04-04 04:51:10', 22, 'Wednesday', 46, 5, 'Fall', 'No', 'No'),
(134, '2021-02-13 15:31:28', 5, 'Tuesday', 34, 3, 'Fall', 'No', 'No'),
(135, '2021-03-09 04:28:26', 9, 'Saturday', 23, 1, 'Summer', 'No', 'Yes'),
(136, '2020-12-25 08:33:19', 22, 'Wednesday', 20, 6, 'Fall', 'No', 'No'),
(137, '2020-08-12 19:56:31', 21, 'Tuesday', 38, 11, 'Spring', 'Yes', 'Yes'),
(138, '2020-06-05 00:28:56', 11, 'Saturday', 47, 7, 'Spring', 'No', 'No'),
(139, '2020-10-28 14:12:08', 0, 'Thursday', 11, 11, 'Summer', 'Yes', 'No'),
(140, '2021-07-31 23:18:41', 23, 'Saturday', 41, 1, 'Fall', 'Yes', 'No'),
(141, '2021-02-14 13:23:19', 20, 'Tuesday', 11, 5, 'Winter', 'Yes', 'Yes'),
(142, '2021-04-02 05:06:45', 20, 'Tuesday', 7, 11, 'Fall', 'No', 'Yes'),
(143, '2021-03-04 06:38:38', 23, 'Sunday', 11, 12, 'Spring', 'Yes', 'No'),
(144, '2020-02-13 08:54:43', 12, 'Saturday', 40, 4, 'Fall', 'No', 'No'),
(145, '2020-03-11 09:33:41', 20, 'Thursday', 31, 6, 'Summer', 'Yes', 'Yes'),
(146, '2020-09-24 08:56:19', 19, 'Tuesday', 11, 7, 'Spring', 'Yes', 'Yes'),
(147, '2021-11-06 07:35:42', 10, 'Thursday', 8, 4, 'Summer', 'No', 'No'),
(148, '2020-03-06 21:43:38', 16, 'Saturday', 9, 10, 'Summer', 'Yes', 'Yes'),
(149, '2021-08-27 05:45:17', 11, 'Tuesday', 2, 2, 'Spring', 'Yes', 'No');

-- transactions: date-derived columns replaced with date_id FK
CREATE TABLE transactions (
    transaction_id    INT PRIMARY KEY,
    customer_id       INT,
    product_id        INT,
    promotion_id      INT,
    store_location    VARCHAR(30),
    date_id           INT,
    quantity          INT,
    discount_applied  DECIMAL(5,2),
    payment_method    VARCHAR(30),
    distance_to_store DECIMAL(10,2),
    FOREIGN KEY (customer_id)    REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)     REFERENCES products(product_id),
    FOREIGN KEY (promotion_id)   REFERENCES promotions(promotion_id),
    FOREIGN KEY (store_location) REFERENCES stores(store_location),
    FOREIGN KEY (date_id)        REFERENCES date_dim(date_id)
);

INSERT INTO transactions (transaction_id, customer_id, product_id,
    promotion_id, store_location, date_id, quantity, discount_applied,
    payment_method, distance_to_store) VALUES
(503290, 1, 1480, 271, 'Location A', 1, 8, 0.5, 'Credit Card', 33.21),
(347796, 2, 1597, 631, 'Location C', 2, 7, 0.32, 'Credit Card', 62.56),
(493688, 3, 5142, 879, 'Location A', 3, 8, 0.35, 'Debit Card', 83.04),
(861348, 4, 8447, 211, 'Location A', 4, 2, 0.1, 'Credit Card', 50.43),
(535835, 5, 6025, 862, 'Location C', 5, 4, 0.17, 'Mobile Payment', 36.55),
(978720, 6, 1883, 171, 'Location B', 6, 2, 0.32, 'Credit Card', 66.71),
(24070, 7, 7781, 664, 'Location A', 7, 5, 0.41, 'Debit Card', 65.35),
(752282, 8, 8642, 733, 'Location D', 8, 7, 0.42, 'Debit Card', 75.0),
(11898, 9, 7193, 429, 'Location B', 9, 7, 0.2, 'Mobile Payment', 88.15),
(321956, 10, 7739, 516, 'Location C', 10, 4, 0.1, 'Credit Card', 59.66),
(927692, 11, 1804, 257, 'Location D', 11, 4, 0.41, 'Mobile Payment', 52.16),
(276103, 12, 6986, 603, 'Location A', 12, 3, 0.39, 'Mobile Payment', 89.78),
(643957, 13, 568, 586, 'Location D', 13, 2, 0.34, 'Debit Card', 64.35),
(207348, 14, 1376, 85, 'Location C', 14, 4, 0.5, 'Credit Card', 37.79),
(887953, 15, 7339, 215, 'Location D', 15, 3, 0.0, 'Credit Card', 72.3),
(950662, 16, 1149, 661, 'Location D', 16, 2, 0.27, 'Cash', 33.18),
(736294, 17, 3009, 769, 'Location A', 17, 5, 0.0, 'Mobile Payment', 25.09),
(619151, 18, 7414, 179, 'Location B', 18, 6, 0.18, 'Mobile Payment', 76.5),
(469647, 19, 5266, 497, 'Location D', 19, 2, 0.04, 'Cash', 20.18),
(104093, 20, 3281, 263, 'Location A', 20, 9, 0.14, 'Debit Card', 45.83),
(768929, 21, 2012, 270, 'Location C', 21, 1, 0.31, 'Credit Card', 26.03),
(14037, 22, 668, 960, 'Location B', 22, 4, 0.42, 'Cash', 2.78),
(191823, 23, 8715, 462, 'Location D', 23, 9, 0.02, 'Debit Card', 55.73),
(378545, 24, 3445, 789, 'Location B', 24, 9, 0.37, 'Cash', 21.57),
(470629, 25, 3311, 99, 'Location D', 25, 7, 0.43, 'Debit Card', 55.63),
(974720, 26, 414, 786, 'Location B', 26, 2, 0.04, 'Mobile Payment', 15.64),
(532425, 27, 5367, 915, 'Location A', 27, 4, 0.03, 'Mobile Payment', 84.42),
(302109, 28, 2614, 308, 'Location D', 28, 1, 0.48, 'Credit Card', 15.51),
(577038, 29, 4642, 334, 'Location C', 29, 5, 0.32, 'Credit Card', 85.14),
(130179, 30, 3121, 283, 'Location A', 30, 6, 0.2, 'Mobile Payment', 53.04),
(914952, 31, 2843, 416, 'Location A', 31, 5, 0.01, 'Cash', 80.29),
(901113, 32, 3338, 282, 'Location D', 32, 5, 0.42, 'Mobile Payment', 93.03),
(523222, 33, 4854, 269, 'Location B', 33, 9, 0.38, 'Cash', 34.62),
(530534, 34, 8507, 407, 'Location A', 34, 4, 0.02, 'Mobile Payment', 90.74),
(338878, 35, 1067, 670, 'Location B', 35, 9, 0.23, 'Debit Card', 32.74),
(431082, 36, 8037, 711, 'Location D', 36, 5, 0.33, 'Mobile Payment', 61.76),
(134128, 37, 3340, 237, 'Location A', 37, 6, 0.42, 'Mobile Payment', 37.56),
(561919, 38, 4404, 906, 'Location C', 38, 4, 0.26, 'Cash', 8.43),
(713655, 39, 8280, 821, 'Location A', 39, 5, 0.04, 'Cash', 72.47),
(687009, 40, 7704, 805, 'Location B', 40, 4, 0.03, 'Debit Card', 36.49),
(140525, 41, 8199, 127, 'Location B', 41, 6, 0.4, 'Credit Card', 34.38),
(882032, 42, 1992, 635, 'Location D', 42, 5, 0.09, 'Cash', 87.36),
(347224, 43, 2761, 726, 'Location D', 43, 7, 0.07, 'Debit Card', 91.66),
(788407, 44, 2771, 27, 'Location A', 44, 8, 0.3, 'Credit Card', 92.02),
(353965, 45, 9134, 687, 'Location A', 45, 4, 0.07, 'Mobile Payment', 83.61),
(793727, 46, 9560, 241, 'Location B', 46, 6, 0.27, 'Cash', 10.77),
(638958, 47, 8917, 502, 'Location D', 47, 9, 0.24, 'Cash', 47.72),
(765484, 48, 8087, 877, 'Location B', 48, 8, 0.13, 'Cash', 70.98),
(56524, 49, 6803, 444, 'Location C', 49, 6, 0.46, 'Debit Card', 77.18),
(190282, 50, 7111, 60, 'Location C', 50, 3, 0.11, 'Mobile Payment', 13.83),
(676826, 51, 3603, 885, 'Location A', 51, 4, 0.18, 'Debit Card', 9.46),
(70048, 52, 8618, 275, 'Location A', 52, 3, 0.06, 'Credit Card', 85.41),
(906076, 53, 8973, 567, 'Location B', 53, 1, 0.15, 'Mobile Payment', 62.2),
(927481, 54, 2834, 943, 'Location D', 54, 9, 0.18, 'Debit Card', 75.94),
(199602, 55, 6664, 154, 'Location A', 55, 2, 0.37, 'Debit Card', 42.44),
(609390, 56, 1095, 809, 'Location D', 56, 2, 0.22, 'Debit Card', 90.8),
(250548, 57, 4573, 155, 'Location B', 57, 6, 0.15, 'Credit Card', 16.96),
(841332, 58, 4078, 301, 'Location A', 58, 6, 0.14, 'Cash', 51.38),
(965251, 59, 6108, 123, 'Location C', 59, 2, 0.15, 'Credit Card', 16.28),
(115377, 60, 83, 631, 'Location B', 60, 5, 0.34, 'Debit Card', 75.38),
(826251, 61, 9609, 632, 'Location C', 61, 1, 0.44, 'Mobile Payment', 13.62),
(474880, 62, 3188, 801, 'Location A', 62, 5, 0.22, 'Mobile Payment', 67.36),
(463311, 63, 7581, 207, 'Location C', 63, 7, 0.34, 'Mobile Payment', 81.24),
(762617, 64, 921, 66, 'Location C', 64, 2, 0.33, 'Cash', 15.21),
(950120, 65, 7151, 388, 'Location A', 65, 9, 0.28, 'Debit Card', 8.24),
(698299, 66, 6224, 305, 'Location C', 66, 2, 0.03, 'Debit Card', 17.04),
(665356, 67, 5134, 689, 'Location C', 67, 5, 0.16, 'Cash', 74.2),
(918300, 68, 288, 52, 'Location B', 68, 1, 0.2, 'Debit Card', 51.71),
(882162, 69, 5934, 707, 'Location B', 69, 4, 0.44, 'Cash', 30.01),
(618082, 70, 5166, 647, 'Location D', 70, 4, 0.4, 'Mobile Payment', 91.49),
(404135, 71, 616, 568, 'Location A', 71, 5, 0.35, 'Credit Card', 31.11),
(808093, 72, 7791, 302, 'Location C', 72, 7, 0.07, 'Mobile Payment', 14.49),
(301633, 73, 8727, 251, 'Location A', 73, 8, 0.48, 'Credit Card', 62.12),
(80236, 74, 4881, 674, 'Location D', 74, 8, 0.06, 'Credit Card', 31.14),
(932583, 75, 4186, 54, 'Location D', 75, 3, 0.24, 'Credit Card', 68.03),
(998223, 76, 6054, 296, 'Location C', 76, 2, 0.38, 'Mobile Payment', 7.11),
(780035, 77, 1675, 748, 'Location A', 77, 3, 0.4, 'Mobile Payment', 31.24),
(333702, 78, 6825, 806, 'Location D', 78, 7, 0.25, 'Mobile Payment', 71.11),
(155620, 79, 5553, 354, 'Location C', 79, 5, 0.3, 'Credit Card', 29.21),
(826235, 80, 931, 382, 'Location D', 80, 2, 0.11, 'Debit Card', 11.09),
(571042, 81, 3064, 209, 'Location B', 81, 2, 0.07, 'Debit Card', 88.54),
(822466, 82, 9549, 350, 'Location B', 82, 3, 0.28, 'Credit Card', 41.39),
(571703, 83, 856, 459, 'Location D', 83, 3, 0.37, 'Credit Card', 65.3),
(148376, 84, 8854, 994, 'Location D', 84, 1, 0.33, 'Mobile Payment', 97.08),
(479531, 85, 7035, 480, 'Location D', 85, 2, 0.46, 'Cash', 33.1),
(131341, 86, 6919, 618, 'Location B', 86, 2, 0.04, 'Mobile Payment', 62.72),
(904530, 87, 2216, 342, 'Location B', 87, 8, 0.06, 'Cash', 29.08),
(80068, 88, 5306, 769, 'Location C', 88, 3, 0.41, 'Cash', 57.7),
(498405, 89, 9299, 278, 'Location D', 89, 8, 0.07, 'Debit Card', 39.32),
(254168, 90, 3249, 241, 'Location D', 90, 3, 0.09, 'Credit Card', 47.93),
(100172, 91, 5253, 432, 'Location A', 91, 1, 0.12, 'Credit Card', 40.63),
(795563, 92, 8534, 543, 'Location B', 92, 8, 0.5, 'Debit Card', 21.45),
(575073, 93, 642, 684, 'Location D', 93, 2, 0.06, 'Cash', 93.3),
(122864, 94, 3653, 806, 'Location A', 94, 8, 0.5, 'Debit Card', 28.36),
(325497, 95, 460, 134, 'Location A', 95, 1, 0.16, 'Debit Card', 19.31),
(648235, 96, 9847, 273, 'Location D', 96, 6, 0.27, 'Mobile Payment', 30.69),
(920111, 97, 9870, 344, 'Location A', 97, 3, 0.33, 'Debit Card', 10.69),
(635301, 98, 8929, 139, 'Location C', 98, 2, 0.11, 'Debit Card', 39.29),
(237697, 99, 9862, 733, 'Location D', 99, 3, 0.49, 'Debit Card', 14.92),
(958485, 100, 2213, 189, 'Location A', 100, 4, 0.27, 'Cash', 47.14),
(46889, 101, 8141, 94, 'Location B', 101, 8, 0.36, 'Cash', 46.42),
(904765, 102, 8947, 347, 'Location C', 102, 8, 0.24, 'Credit Card', 89.41),
(994029, 103, 5859, 603, 'Location B', 103, 2, 0.43, 'Mobile Payment', 3.99),
(629684, 104, 735, 712, 'Location A', 104, 8, 0.39, 'Credit Card', 4.43),
(30566, 105, 881, 973, 'Location A', 105, 4, 0.27, 'Mobile Payment', 37.5),
(488920, 106, 1044, 568, 'Location C', 106, 9, 0.45, 'Cash', 13.1),
(518140, 107, 6049, 757, 'Location B', 107, 2, 0.12, 'Mobile Payment', 90.82),
(176994, 108, 3833, 193, 'Location D', 108, 9, 0.34, 'Cash', 87.48),
(309031, 109, 5806, 8, 'Location C', 109, 9, 0.15, 'Cash', 89.62),
(841820, 110, 2457, 345, 'Location A', 110, 1, 0.45, 'Cash', 44.31),
(247684, 111, 7291, 191, 'Location C', 111, 7, 0.29, 'Mobile Payment', 32.49),
(390867, 112, 8010, 94, 'Location B', 112, 6, 0.28, 'Cash', 50.71),
(271255, 113, 6486, 500, 'Location C', 113, 9, 0.1, 'Mobile Payment', 17.35),
(990418, 114, 2593, 138, 'Location B', 114, 9, 0.49, 'Cash', 77.57),
(732408, 115, 7307, 725, 'Location A', 115, 7, 0.44, 'Mobile Payment', 71.38),
(203021, 116, 4103, 265, 'Location B', 116, 4, 0.1, 'Credit Card', 39.55),
(180229, 117, 7077, 29, 'Location D', 117, 8, 0.29, 'Mobile Payment', 68.7),
(475371, 118, 3767, 329, 'Location C', 118, 5, 0.22, 'Cash', 43.13),
(435937, 119, 258, 473, 'Location A', 119, 4, 0.23, 'Debit Card', 70.72),
(979242, 120, 5052, 859, 'Location A', 120, 9, 0.07, 'Cash', 54.57),
(25795, 121, 6295, 989, 'Location D', 121, 7, 0.37, 'Mobile Payment', 46.91),
(853979, 122, 7392, 776, 'Location B', 122, 9, 0.24, 'Mobile Payment', 95.51),
(897417, 123, 5392, 718, 'Location B', 123, 2, 0.05, 'Credit Card', 68.91),
(328716, 124, 7113, 187, 'Location A', 124, 5, 0.25, 'Mobile Payment', 91.25),
(67538, 125, 8757, 748, 'Location B', 125, 2, 0.39, 'Cash', 54.06),
(83949, 126, 7061, 837, 'Location A', 126, 6, 0.41, 'Credit Card', 71.44),
(572637, 127, 8348, 419, 'Location C', 127, 5, 0.0, 'Credit Card', 21.98),
(237227, 128, 2900, 296, 'Location C', 128, 8, 0.41, 'Mobile Payment', 77.98),
(759134, 129, 8378, 258, 'Location D', 129, 3, 0.04, 'Debit Card', 84.81),
(726061, 130, 2913, 100, 'Location B', 130, 9, 0.11, 'Mobile Payment', 4.13),
(834742, 131, 8768, 745, 'Location A', 131, 3, 0.38, 'Debit Card', 80.4),
(367249, 132, 2574, 238, 'Location B', 132, 4, 0.33, 'Cash', 83.53),
(49296, 133, 7152, 850, 'Location B', 133, 8, 0.17, 'Cash', 44.54),
(606870, 134, 83, 739, 'Location C', 134, 4, 0.12, 'Cash', 38.28),
(624617, 135, 100, 613, 'Location C', 135, 4, 0.44, 'Mobile Payment', 16.65),
(457729, 136, 5647, 26, 'Location A', 136, 8, 0.28, 'Debit Card', 8.45),
(250710, 137, 6698, 81, 'Location D', 137, 6, 0.37, 'Cash', 81.4),
(307058, 138, 9463, 825, 'Location C', 138, 9, 0.1, 'Credit Card', 10.88),
(433382, 139, 8637, 365, 'Location C', 139, 5, 0.39, 'Mobile Payment', 30.91),
(870865, 140, 8464, 973, 'Location D', 140, 7, 0.28, 'Debit Card', 52.47),
(616037, 141, 4823, 574, 'Location D', 141, 2, 0.4, 'Debit Card', 4.57),
(207902, 142, 5413, 392, 'Location B', 142, 7, 0.3, 'Cash', 21.2),
(707622, 143, 7782, 68, 'Location A', 143, 1, 0.37, 'Cash', 97.39),
(855532, 144, 9466, 283, 'Location A', 144, 6, 0.5, 'Credit Card', 29.08),
(622830, 145, 3697, 508, 'Location C', 145, 7, 0.21, 'Mobile Payment', 1.08),
(566489, 146, 3946, 891, 'Location C', 146, 1, 0.08, 'Cash', 37.74),
(289767, 147, 8594, 739, 'Location B', 147, 4, 0.32, 'Debit Card', 90.21),
(558959, 148, 1877, 577, 'Location C', 148, 6, 0.18, 'Mobile Payment', 72.92),
(408007, 149, 1082, 849, 'Location A', 149, 5, 0.07, 'Cash', 99.74);

-- ============================================================
--  retail_raw : retail_data                        (1 table)
--  retail_1nf : retail_data with PK + ENUMs        (1 table)
--  retail_2nf : customers, products, promotions,
--               stores, transactions               (5 tables)
--  retail_3nf : locations, customers, customer_stats,
--               products, promotions, stores,
--               date_dim, transactions             (8 tables)
-- ============================================================
USE retail_3nf;
-- ============================================================
-- A-2. DML  –  INSERT  (sample 3 records per key table)
-- ============================================================

-- Insert a new location
INSERT INTO locations (zip_code, city, state)
VALUES ('99999', 'Test City', 'Test State');

-- Insert a new customer
INSERT INTO customers (
    customer_id, age, gender, income_bracket, loyalty_program,
    membership_years, churned, marital_status, number_of_children,
    education_level, occupation, customer_zip_code, preferred_store,
    email_subscriptions, app_usage
) VALUES
    (1001, 28, 'Female', 'High',   'Yes', 3, 'No', 'Single',   1, 'Master''s', 'Employed',      '99999', 'Location A', 'Yes', 'High'),
    (1002, 45, 'Male',   'Medium', 'No',  1, 'No', 'Married',  2, 'Bachelor''s','Self-Employed', '99999', 'Location B', 'No',  'Medium'),
    (1003, 60, 'Other',  'Low',    'Yes', 7, 'Yes','Divorced', 0, 'PhD',        'Retired',       '99999', 'Location C', 'Yes', 'Low');

-- Insert new products
INSERT INTO products (
    product_id, product_name, product_brand, product_category,
    product_rating, product_review_count, product_stock,
    product_return_rate, product_size, product_weight,
    product_color, product_material, product_manufacture_date,
    product_expiry_date, product_shelf_life, unit_price
) VALUES
    (9001, 'Product X', 'Brand A', 'Electronics', 4.5, 200, 50,  0.05, 'Medium', 1.20, 'Black',  'Plastic', '2023-01-01', '2026-01-01', 365, 299.99),
    (9002, 'Product Y', 'Brand B', 'Groceries',   3.8, 90,  200, 0.02, 'Small',  0.50, 'White',  'Paper',   '2024-01-01', '2024-12-31', 180, 15.49),
    (9003, 'Product Z', 'Brand C', 'Clothing',    4.1, 150, 75,  0.08, 'Large',  0.80, 'Blue',   'Cotton',  '2023-06-01', '2027-06-01', 730, 89.99);

-- ============================================================
-- A-3. DML  –  UPDATE
-- ============================================================

-- Update loyalty status for high-value customers who have been members 5+ years
UPDATE customers
SET loyalty_program = 'Yes'
WHERE membership_years >= 5
  AND customer_id IN (
      SELECT customer_id FROM customer_stats WHERE total_sales > 5000
  );

-- Increase unit price by 10% for Electronics products with high ratings
UPDATE products
SET unit_price = ROUND(unit_price * 1.10, 2)
WHERE product_category = 'Electronics'
  AND product_rating >= 4.0;

-- Mark customers as churned if last purchase was more than 365 days ago
UPDATE customer_stats
SET days_since_last_purchase = DATEDIFF(NOW(), last_purchase_date)
WHERE customer_id IN (SELECT customer_id FROM customers);


-- ============================================================
-- A-4. DML  –  DELETE  (remove invalid / duplicate entries)
-- ============================================================

-- Delete the test customer records inserted above
DELETE FROM customers
WHERE customer_id IN (1001, 1002, 1003);

-- Delete the test location inserted above
DELETE FROM locations
WHERE zip_code = '99999';

-- Delete test products inserted above
DELETE FROM products
WHERE product_id IN (9001, 9002, 9003);

-- Delete transactions where quantity is zero or negative (invalid records)
DELETE FROM transactions
WHERE quantity <= 0;

-- Delete promotions that ended before they started (data integrity issue)
DELETE FROM promotions
WHERE promotion_end_date < promotion_start_date;

-- customers with invalid age
DELETE FROM customers
WHERE age < 0;

-- customers with negative membership years
DELETE FROM customers
WHERE membership_years < 0;

-- customer_stats with negative values
DELETE FROM customer_stats
WHERE avg_purchase_value < 0
   OR total_sales < 0
   OR total_transactions < 0
   OR total_items_purchased < 0;

-- products with invalid price or stock
DELETE FROM products
WHERE unit_price < 0
   OR product_stock < 0
   OR product_rating < 0
   OR product_rating > 5;

-- date_dim with invalid hour
DELETE FROM date_dim
WHERE transaction_hour < 0
   OR transaction_hour > 23;

-- transactions with invalid quantity or discount
DELETE FROM transactions
WHERE quantity <= 0
   OR discount_applied < 0
   OR discount_applied > 1
   OR distance_to_store < 0;

-- locations with missing city/state
DELETE FROM locations
WHERE city IS NULL
   OR state IS NULL;

-- stores with missing zip code
DELETE FROM stores
WHERE store_zip_code IS NULL;

-- Remove duplicate rows from all major tables
-- Keep the row with the smallest primary key value

-- customers
DELETE c1
FROM customers c1
JOIN customers c2
ON c1.age = c2.age
AND c1.gender = c2.gender
AND c1.occupation = c2.occupation
AND c1.customer_zip_code = c2.customer_zip_code
AND c1.customer_id > c2.customer_id;

-- customer_stats
DELETE cs1
FROM customer_stats cs1
JOIN customer_stats cs2
ON cs1.avg_purchase_value = cs2.avg_purchase_value
AND cs1.total_sales = cs2.total_sales
AND cs1.total_transactions = cs2.total_transactions
AND cs1.customer_id > cs2.customer_id;

-- products
DELETE p1
FROM products p1
JOIN products p2
ON p1.product_name = p2.product_name
AND p1.product_brand = p2.product_brand
AND p1.unit_price = p2.unit_price
AND p1.product_id > p2.product_id;

-- promotions
DELETE pr1
FROM promotions pr1
JOIN promotions pr2
ON pr1.promotion_type = pr2.promotion_type
AND pr1.promotion_start_date = pr2.promotion_start_date
AND pr1.promotion_end_date = pr2.promotion_end_date
AND pr1.promotion_id > pr2.promotion_id;

-- stores
DELETE s1
FROM stores s1
JOIN stores s2
ON s1.store_zip_code = s2.store_zip_code
AND s1.store_location > s2.store_location;

-- date_dim
DELETE d1
FROM date_dim d1
JOIN date_dim d2
ON d1.full_datetime = d2.full_datetime
AND d1.date_id > d2.date_id;

-- transactions
DELETE t1
FROM transactions t1
JOIN transactions t2
ON t1.customer_id = t2.customer_id
AND t1.product_id = t2.product_id
AND t1.date_id = t2.date_id
AND t1.quantity = t2.quantity
AND t1.transaction_id > t2.transaction_id;

-- ============================================================
-- B.  10 ANALYTICAL DQL QUERIES
-- ============================================================
-- ----------------------------------------------------------
-- Q1
-- Question: Find the top 10 highest-spending customers,
--           and output their income bracket and loyalty status?
-- ----------------------------------------------------------
SELECT
    c.customer_id,
    c.gender,
    c.income_bracket,
    c.loyalty_program,
    c.occupation,
    cs.total_sales,
    cs.total_transactions,
    ROUND(cs.total_sales / cs.total_transactions, 2) AS avg_spend_per_visit
FROM customers      c
JOIN customer_stats cs ON c.customer_id = cs.customer_id
WHERE cs.total_sales > 0
ORDER BY cs.total_sales DESC
LIMIT 10;

/*
EXPLANATION:
Joins customers with their stats, filters out zero-sale records,
then ranks by total lifetime spend descending. LIMIT 10 returns
only the top ten. The derived column avg_spend_per_visit shows
how much each top spender spends on average per trip.
*/


-- ----------------------------------------------------------
-- Q2.
-- Question: Show all transactions with customer name, product
--           category and store location. Also identify any
--           products that have never been purchased.
-- ----------------------------------------------------------
SELECT
    p.product_id,
    p.product_name,
    p.product_category,
    p.product_brand,
    t.transaction_id,
    c.customer_id,
    c.gender,
    c.occupation,
    s.store_location,
    l.city,
    l.state,
    t.quantity,
    ROUND(t.quantity * p.unit_price * (1 - t.discount_applied), 2) AS net_revenue,

    CASE
        WHEN t.transaction_id IS NULL THEN 'Never Purchased'
        ELSE 'Purchased'
    END AS purchase_status

FROM products p

LEFT JOIN transactions t
       ON p.product_id = t.product_id

LEFT JOIN customers c
       ON t.customer_id = c.customer_id

LEFT JOIN stores s
       ON t.store_location = s.store_location

LEFT JOIN locations l
       ON s.store_zip_code = l.zip_code

ORDER BY net_revenue DESC;

/*
EXPLANATION:
This query starts from the products table,
uses LEFT JOIN and keeps all products, even if no matching transaction exists.
So for products never purchased,
transaction_id becomes NULL and
the CASE statement marks them as 'Never Purchased'
*/

-- ----------------------------------------------------------
-- Q3.
-- Question: Find pairs of customers who share the same
--           preferred store AND the same income bracket —
--           potential targets for the same campaign.
-- ----------------------------------------------------------
SELECT
    a.customer_id            AS customer_1,
    b.customer_id            AS customer_2,
    a.preferred_store,
    a.income_bracket,
    a.loyalty_program        AS loyalty_1,
    b.loyalty_program        AS loyalty_2
FROM customers a
JOIN customers b
    ON  a.preferred_store  = b.preferred_store
    AND a.income_bracket   = b.income_bracket
    AND a.customer_id      < b.customer_id   
ORDER BY a.preferred_store, a.income_bracket;

/*
EXPLANATION:
The customers table is aliased as both 'a' and 'b' so it can be
joined against itself. The condition a.customer_id < b.customer_id stops a
customer from being matched with themselves. Useful for identifying
peer groups for targeted promotions.
*/

-- ----------------------------------------------------------
-- Q4.
-- Question: Classify every customer into a spending tier
--           (Platinum / Gold / Silver / Bronze) and a churn
--           risk level based on days since last purchase.
--           (Churn risk is the probability that a 
--           customer will stop using a product or service 
--           within a specific period, signaling potential 
--           revenue loss for a business )
-- ----------------------------------------------------------
SELECT
    c.customer_id AS cust_id,
    CONCAT(c.gender, ' / ', c.occupation) AS cus_profile,
    c.income_bracket AS income,
    cs.total_sales AS lifetime_spend,
    CASE
        WHEN cs.total_sales >= 8000 THEN 'Platinum'
        WHEN cs.total_sales >= 5000 THEN 'Gold'
        WHEN cs.total_sales >= 2000 THEN 'Silver'
        ELSE 'Bronze'
    END AS spending_tier,
    cs.days_since_last_purchase AS days_inactive,
    CASE
        WHEN cs.days_since_last_purchase > 300 THEN 'High Risk'
        WHEN cs.days_since_last_purchase > 150 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS churn_risk,
    CASE c.loyalty_program
        WHEN 'Yes' THEN 'Loyalty Member'
        ELSE 'Non-Member'
    END AS membership_status
FROM customers c
JOIN customer_stats cs ON c.customer_id = cs.customer_id
ORDER BY cs.total_sales DESC;

/*
EXPLANATION:
CASE WHEN acts buckets continuous values
(total_sales, days_inactive) into readable labels.
CONCAT builds a descriptive profile string from two columns.
This query is useful for segmentation-based marketing decisions.
*/
-- ----------------------------------------------------------
-- Q5.
-- Question: Which customers have spent a total amount above the
--           overall average amount spent across all customers?
-- ----------------------------------------------------------
SELECT
    c.customer_id,
    c.gender,
    c.income_bracket,
    c.loyalty_program,
    cs.total_sales,
    cs.total_transactions,
    (cs.total_sales - (SELECT AVG(total_sales) FROM customer_stats)) AS above_avg_by
FROM customers c
JOIN customer_stats cs ON c.customer_id = cs.customer_id
WHERE cs.total_sales > (SELECT AVG(total_sales) FROM customer_stats)
ORDER BY cs.total_sales DESC;

/*
EXPLANATION:
The subquery (SELECT AVG(total_sales) FROM customer_stats) returns
exactly one value — which is then used
twice: once as a WHERE filter and once to compute the difference.
*/


-- ----------------------------------------------------------
-- Q6.
-- Question: List all products that have been purchased by
--           at least one High-income customer.
-- ----------------------------------------------------------
SELECT
    p.product_id,
    p.product_name,
    p.product_brand,
    p.product_category,
    p.unit_price,
    p.product_rating
FROM products p
WHERE p.product_id IN (
    SELECT DISTINCT t.product_id
    FROM transactions t
    JOIN customers c ON t.customer_id = c.customer_id
    WHERE c.income_bracket = 'High'
)
ORDER BY p.product_category, p.unit_price DESC;

/*
EXPLANATION:
The inner subquery returns a list of product_ids
bought by High-income customers. The outer 
query prints the final products' information.
*/


-- ----------------------------------------------------------
-- Q7.
-- Question: Find customers whose average transaction value
--           exceeds the average of all customers who are
--           loyalty program members.
-- ----------------------------------------------------------
SELECT
    c.customer_id,
    c.loyalty_program,
    c.income_bracket,
    cs.avg_transaction_value,
    ROUND((SELECT AVG(cs2.avg_transaction_value)
        FROM customer_stats cs2
        JOIN customers c2 ON cs2.customer_id = c2.customer_id
        WHERE c2.loyalty_program = 'Yes'),2) AS loyalty_member_average ,
    ROUND(cs.avg_transaction_value - (SELECT AVG(cs2.avg_transaction_value)
         FROM customer_stats cs2
         JOIN customers c2 ON cs2.customer_id = c2.customer_id
         WHERE c2.loyalty_program = 'Yes'),2) AS diff_from_member_avg
FROM customers c
JOIN customer_stats cs ON c.customer_id = cs.customer_id
WHERE cs.avg_transaction_value > (
    SELECT AVG(cs2.avg_transaction_value)
    FROM customer_stats cs2
    JOIN customers c2 ON cs2.customer_id = c2.customer_id
    WHERE c2.loyalty_program = 'Yes'
)
ORDER BY cs.avg_transaction_value DESC;

/*
EXPLANATION:
The innermost subquery computes the average transaction value
of loyalty members. This result is used by the outer
WHERE clause to filter customers that pass th condition.
*/


-- ----------------------------------------------------------
-- Q8.
-- Question: For each product category, what is the total revenue,
--           average discount, number of transactions, and average
--           rating? Show only categories with more than 20 sales.
-- ----------------------------------------------------------
SELECT
    p.product_category AS category,
    COUNT(t.transaction_id) AS num_transactions,
    SUM(t.quantity) AS units_sold,
    ROUND(SUM(t.quantity * p.unit_price), 2) AS gross_revenue,
    ROUND(SUM(t.quantity * p.unit_price * t.discount_applied),2) AS total_discount_given,
    ROUND(SUM(t.quantity * p.unit_price * (1 - t.discount_applied)), 2) AS net_revenue,
    ROUND(AVG(t.discount_applied) * 100, 2) AS avg_discount_pct,
    ROUND(AVG(p.product_rating), 2) AS avg_rating,
    MIN(p.unit_price) AS cheapest_product,
    MAX(p.unit_price) AS priciest_product
FROM transactions t
JOIN products p ON t.product_id = p.product_id
GROUP BY p.product_category
HAVING COUNT(t.transaction_id) > 20
ORDER BY net_revenue DESC;

/*
EXPLANATION:
GROUP BY converts all rows per category into a single summary row.
Aggregate functions (COUNT, SUM, AVG, MIN, MAX) compute metrics
across each group. HAVING filters groups after aggregation —
unlike WHERE which filters individual rows before aggregation.
Here HAVING removes categories with sparse transaction data.
*/

-- ----------------------------------------------------------
-- Q9.
-- Question: For each transaction, display the formatted
--           transaction date, month name, day number,
--           season, store location, payment method,
--           customer profile string, quantity purchased,
--           unit price, discount percentage, gross amount,
--           net amount after discount, deviation from 25%
--           discount, and the number of days since the
--           transaction occurred.
-- ----------------------------------------------------------
SELECT
    t.transaction_id,
    DATE_FORMAT(d.full_datetime, '%D %M %Y')      AS transaction_date,
    MONTHNAME(d.full_datetime)                     AS month_name,
    DAYOFWEEK(d.full_datetime)                     AS day_number,
    DATEDIFF(NOW(), d.full_datetime)               AS days_ago,
    d.season,
    UPPER(t.store_location)                        AS store,
    UPPER(t.payment_method)                        AS payment,
    CONCAT(
        UPPER(LEFT(c.gender, 1)),
        LOWER(SUBSTRING(c.gender, 2)),
        ' | ',
        c.occupation,
        ' | ',
        c.income_bracket, ' income'
    )                                              AS customer_profile,
    t.quantity,
    p.unit_price,
    ROUND(t.discount_applied * 100, 0)             AS discount_pct,
    ROUND(t.quantity * p.unit_price, 2)            AS gross_amount,
    ROUND(t.quantity * p.unit_price
          * (1 - t.discount_applied), 2)           AS net_amount,
    ABS(t.discount_applied - 0.25)                 AS deviation_from_avg_discount
FROM transactions t
JOIN customers  c ON t.customer_id  = c.customer_id
JOIN products   p ON t.product_id   = p.product_id
JOIN date_dim   d ON t.date_id      = d.date_id
ORDER BY d.full_datetime DESC;

/*
EXPLANATION:
This query combines transaction, customer, product, and date
information to create a detailed transaction summary.

DATE_FORMAT formats the date into a readable style.
MONTHNAME and DAYOFWEEK extract month and weekday details.
DATEDIFF calculates how many days ago the transaction happened.

UPPER, LOWER, LEFT, SUBSTRING, and CONCAT are used to build
a properly formatted customer profile string.

ROUND is used to limit decimal places for monetary values.
Gross amount is calculated before discount, while net amount
is calculated after applying the discount.

ABS finds how far the transaction discount is from 25%.

The results are sorted from newest transactions to oldest.
*/

-- ----------------------------------------------------------
-- Q 10:
-- Question: For each store, identify the best-performing
--           product category each season. Show total revenue,
--           transaction count, top payment method, and how
--           the store's performance compares to the overall
--           seasonal average.
-- ----------------------------------------------------------
SELECT
    t.store_location                                           AS store,
    d.season,
    p.product_category                                         AS category,
    COUNT(t.transaction_id)                                    AS transactions,
    SUM(t.quantity)                                            AS units_sold,
    ROUND(SUM(t.quantity * p.unit_price
              * (1 - t.discount_applied)), 2)                  AS net_revenue,

    -- Most used payment method 
    (SELECT t2.payment_method
     FROM transactions t2
     JOIN date_dim d2 ON t2.date_id = d2.date_id
     JOIN products  p2 ON t2.product_id = p2.product_id
     WHERE t2.store_location = t.store_location
       AND d2.season         = d.season
       AND p2.product_category = p.product_category
     GROUP BY t2.payment_method
     ORDER BY COUNT(*) DESC
     LIMIT 1)                                                  AS top_payment_method,

    -- Compare to seasonal average revenue across all stores
    ROUND(
        SUM(t.quantity * p.unit_price * (1 - t.discount_applied))
        - (SELECT AVG(seasonal_rev)
           FROM (
               SELECT SUM(t3.quantity * p3.unit_price * (1 - t3.discount_applied))
                          AS seasonal_rev
               FROM transactions t3
               JOIN products  p3 ON t3.product_id  = p3.product_id
               JOIN date_dim  d3 ON t3.date_id      = d3.date_id
               WHERE d3.season = d.season
               GROUP BY t3.store_location, p3.product_category
           ) sub
          ),
        2
    )                                                          AS vs_seasonal_avg,

    -- Performance label
    CASE
        WHEN SUM(t.quantity * p.unit_price * (1 - t.discount_applied)) >= 5000
             THEN 'Excellent'
        WHEN SUM(t.quantity * p.unit_price * (1 - t.discount_applied)) >= 2000
             THEN 'Good'
        WHEN SUM(t.quantity * p.unit_price * (1 - t.discount_applied)) >= 500
             THEN 'Average'
        ELSE      'Poor'
    END                                                        AS performance_label,

    CONCAT(t.store_location, ' – ', d.season, ' – ', p.product_category)
                                                               AS segment_key

FROM transactions t
JOIN products  p ON t.product_id  = p.product_id
JOIN date_dim  d ON t.date_id     = d.date_id
JOIN stores    s ON t.store_location = s.store_location
GROUP BY t.store_location, d.season, p.product_category
HAVING COUNT(t.transaction_id) >= 1
ORDER BY d.season, net_revenue DESC;
/*
EXPLANATION:
This query analyzes store performance by season and product category.
It joins the transactions, products, dates, and stores tables
to collect all required information.

GROUP BY creates separate results for each store, season,
and product category combination.

COUNT calculates the number of transactions, while SUM and
ROUND calculate total units sold and net revenue after discounts.

A subquery is used to find the most commonly used payment
method for each group.

Another subquery calculates the average seasonal revenue
across all stores so each store’s performance can be compared
with the overall average.

CASE assigns performance labels such as Excellent, Good,
Average, or Poor based on revenue.

CONCAT creates a readable segment key combining store,
season, and category information.

HAVING ensures only groups with transactions are included,
and ORDER BY sorts the results by season and highest revenue.
*/


-- ============================================================
-- END OF SQL IMPLEMENTATION
-- ============================================================
