-- =====================================================
-- INSERT SAMPLE DATA
-- =====================================================
-- Insert into User (10 rows)
-- =====================================================
ALTER TABLE "User" MODIFY goal_weight NUMBER(5,2);
INSERT INTO "User" (username, email, goal_weight) VALUES ('alice123', 'alice.johnson@email.com', 63.04);
INSERT INTO "User" (username, email, goal_weight) VALUES ('bobj', 'bob.jones@email.com', 81.65);
INSERT INTO "User" (username, email, goal_weight) VALUES ('carol_fit', 'carol.w@email.com', 65.9);
INSERT INTO "User" (username, email, goal_weight) VALUES ('david_health', 'david.lee@email.com', 72.9);
INSERT INTO "User" (username, email, goal_weight) VALUES ('evafit2025', 'eva.green@email.com', 56.7);
INSERT INTO "User" (username, email, goal_weight) VALUES ('frank_strong', 'frank.b@email.com', 86.2);
INSERT INTO "User" (username, email, goal_weight) VALUES ('grace_yoga', 'grace.kim@email.com', 62.7);
INSERT INTO "User" (username, email, goal_weight) VALUES ('henry_fast', 'henry.reed@email.com', 79.5);
INSERT INTO "User" (username, email, goal_weight) VALUES ('ivy_nutri', 'ivy.clark@email.com', 59.8);
INSERT INTO "User" (username, email, goal_weight) VALUES ('jack_shed', 'jack.hall@email.com', 86.2);

-- Pause to allow user_id generation
COMMIT;

-- =====================================================
-- Insert into FastingLog (10 rows)
-- =====================================================
INSERT INTO FastingLog (user_id, start_time, end_time, fasting_method, notes) 
VALUES (1, TO_TIMESTAMP('2025-07-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 
           TO_TIMESTAMP('2025-07-01 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), '16:8', 'Felt energetic');

INSERT INTO FastingLog (user_id, start_time, end_time, fasting_method, notes) 
VALUES (2, TO_TIMESTAMP('2025-07-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 
           TO_TIMESTAMP('2025-07-01 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), '16:8', 'First time trying');

INSERT INTO FastingLog (user_id, start_time, end_time, fasting_method) 
VALUES (3, TO_TIMESTAMP('2025-07-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 
           TO_TIMESTAMP('2025-07-01 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), '16:8');

INSERT INTO FastingLog (user_id, start_time, end_time, fasting_method) 
VALUES (4, TO_TIMESTAMP('2025-07-01 06:00:00', 'YYYY-MM-DD HH24:MI:SS'), 
           TO_TIMESTAMP('2025-07-01 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), '16:8');

INSERT INTO FastingLog (user_id, start_time, end_time, fasting_method) 
VALUES (5, TO_TIMESTAMP('2025-07-01 07:30:00', 'YYYY-MM-DD HH24:MI:SS'), 
           TO_TIMESTAMP('2025-07-01 19:30:00', 'YYYY-MM-DD HH24:MI:SS'), '12:12');

INSERT INTO FastingLog (user_id, start_time, end_time, fasting_method) 
VALUES (6, TO_TIMESTAMP('2025-07-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 
           TO_TIMESTAMP('2025-07-01 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), '16:8');

INSERT INTO FastingLog (user_id, start_time, end_time, fasting_method) 
VALUES (7, TO_TIMESTAMP('2025-07-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 
           TO_TIMESTAMP('2025-07-01 23:00:00', 'YYYY-MM-DD HH24:MI:SS'), '20:4');

INSERT INTO FastingLog (user_id, start_time, end_time, fasting_method) 
VALUES (8, TO_TIMESTAMP('2025-07-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 
           TO_TIMESTAMP('2025-07-01 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), '16:8');

INSERT INTO FastingLog (user_id, start_time, end_time, fasting_method) 
VALUES (9, TO_TIMESTAMP('2025-07-01 07:00:00', 'YYYY-MM-DD HH24:MI:SS'), 
           TO_TIMESTAMP('2025-07-01 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), '16:8');

INSERT INTO FastingLog (user_id, start_time, end_time, fasting_method) 
VALUES (10, TO_TIMESTAMP('2025-07-01 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), 
            TO_TIMESTAMP('2025-07-01 19:30:00', 'YYYY-MM-DD HH24:MI:SS'), '10:14');

-- Pause to allow log_id generation
COMMIT;

-- =====================================================
-- Insert into Meal (10 rows)
-- =====================================================
INSERT INTO Meal (user_id, meal_time, description, calorie_intake, meal_type) 
VALUES (1, TO_TIMESTAMP('2025-07-01 12:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Grilled chicken salad with olive oil', 450.50, 'Lunch');

INSERT INTO Meal (user_id, meal_time, description, calorie_intake, meal_type) 
VALUES (2, TO_TIMESTAMP('2025-07-01 13:15:00', 'YYYY-MM-DD HH24:MI:SS'), 'Turkey sandwich with avocado', 520.00, 'Lunch');

INSERT INTO Meal (user_id, meal_time, description, calorie_intake, meal_type) 
VALUES (3, TO_TIMESTAMP('2025-07-01 18:45:00', 'YYYY-MM-DD HH24:MI:SS'), 'Stir-fried tofu with brown rice', 600.25, 'Dinner');

INSERT INTO Meal (user_id, meal_time, description, calorie_intake, meal_type) 
VALUES (4, TO_TIMESTAMP('2025-07-01 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Quinoa bowl with veggies', 480.75, 'Lunch');

INSERT INTO Meal (user_id, meal_time, description, calorie_intake, meal_type) 
VALUES (5, TO_TIMESTAMP('2025-07-01 19:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Baked salmon with asparagus', 550.00, 'Dinner');

INSERT INTO Meal (user_id, meal_time, description, calorie_intake, meal_type) 
VALUES (6, TO_TIMESTAMP('2025-07-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Protein smoothie with banana', 380.40, 'Lunch');

INSERT INTO Meal (user_id, meal_time, description, calorie_intake, meal_type) 
VALUES (7, TO_TIMESTAMP('2025-07-01 22:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Omelet with spinach and cheese', 420.30, 'Dinner');

INSERT INTO Meal (user_id, meal_time, description, calorie_intake, meal_type) 
VALUES (8, TO_TIMESTAMP('2025-07-01 13:45:00', 'YYYY-MM-DD HH24:MI:SS'), 'Lentil soup with whole grain bread', 460.80, 'Lunch');

INSERT INTO Meal (user_id, meal_time, description, calorie_intake, meal_type) 
VALUES (9, TO_TIMESTAMP('2025-07-01 15:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Greek yogurt with berries and honey', 320.25, 'Snack');

INSERT INTO Meal (user_id, meal_time, description, calorie_intake, meal_type) 
VALUES (10, TO_TIMESTAMP('2025-07-01 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Grilled steak with sweet potato', 680.90, 'Dinner');

-- Pause to allow meal_id generation
COMMIT;

-- =====================================================
-- Insert into WeightLog (10 rows)
-- =====================================================
INSERT INTO WeightLog (user_id, log_date, current_weight, notes, body_mass_index) 
VALUES (1, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 145.50, 'Starting weight', 22.1);

INSERT INTO WeightLog (user_id, log_date, current_weight, notes, body_mass_index) 
VALUES (2, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 195.00, 'First entry', 28.3);

INSERT INTO WeightLog (user_id, log_date, current_weight, body_mass_index) 
VALUES (3, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 150.75, 23.4);

INSERT INTO WeightLog (user_id, log_date, current_weight, body_mass_index) 
VALUES (4, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 170.20, 26.1);

INSERT INTO WeightLog (user_id, log_date, current_weight, body_mass_index) 
VALUES (5, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 135.80, 21.0);

INSERT INTO WeightLog (user_id, log_date, current_weight, body_mass_index) 
VALUES (6, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 210.40, 30.2);

INSERT INTO WeightLog (user_id, log_date, current_weight, body_mass_index) 
VALUES (7, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 142.30, 21.8);

INSERT INTO WeightLog (user_id, log_date, current_weight, body_mass_index) 
VALUES (8, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 185.60, 27.4);

INSERT INTO WeightLog (user_id, log_date, current_weight, body_mass_index) 
VALUES (9, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 137.90, 20.9);

INSERT INTO WeightLog (user_id, log_date, current_weight, body_mass_index) 
VALUES (10, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 200.00, 29.1);

-- Pause to allow weight_log_id generation
COMMIT;

-- =====================================================
-- Insert into HealthMetric (10 rows)
-- =====================================================
INSERT INTO HealthMetric (user_id, recorded_date, blood_sugar, blood_pressure, heart_rate) 
VALUES (1, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 95.5, 120, 72);

INSERT INTO HealthMetric (user_id, recorded_date, blood_sugar, blood_pressure, heart_rate) 
VALUES (2, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 102.3, 130, 78);

INSERT INTO HealthMetric (user_id, recorded_date, blood_sugar, blood_pressure, heart_rate) 
VALUES (3, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 89.7, 118, 68);

INSERT INTO HealthMetric (user_id, recorded_date, blood_sugar, blood_pressure, heart_rate) 
VALUES (4, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 98.4, 125, 74);

INSERT INTO HealthMetric (user_id, recorded_date, blood_sugar, blood_pressure, heart_rate) 
VALUES (5, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 105.2, 132, 80);

INSERT INTO HealthMetric (user_id, recorded_date, blood_sugar, blood_pressure, heart_rate) 
VALUES (6, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 92.1, 122, 70);

INSERT INTO HealthMetric (user_id, recorded_date, blood_sugar, blood_pressure, heart_rate) 
VALUES (7, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 96.8, 119, 69);

INSERT INTO HealthMetric (user_id, recorded_date, blood_sugar, blood_pressure, heart_rate) 
VALUES (8, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 100.0, 127, 76);

INSERT INTO HealthMetric (user_id, recorded_date, blood_sugar, blood_pressure, heart_rate) 
VALUES (9, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 91.3, 117, 67);

INSERT INTO HealthMetric (user_id, recorded_date, blood_sugar, blood_pressure, heart_rate) 
VALUES (10, TO_DATE('2025-07-01', 'YYYY-MM-DD'), 99.6, 124, 75);

-- Final commit
COMMIT;

--- =====================================================
-- QUERIES
-- =====================================================

-- Query 1: Select all columns and all rows from one table
SELECT * FROM "User";

-- Query 2: Select five columns and all rows from one table
SELECT user_id, username, email, created_when, goal_weight
FROM "User";

-- Query 3: Select all columns from all rows from one view
SELECT * FROM vw_daily_calorie_intake;

-- Query 4: Using a join on 2 tables, select all columns and all rows from the tables without the use of a Cartesian product
SELECT *
FROM FastingLog f
JOIN "User" u ON f.user_id = u.user_id;

-- Query 5: Select and order data retrieved from one table
SELECT username, goal_weight
FROM "User"
ORDER BY goal_weight ASC;

-- Query 6: Using a join on 3 tables, select 5 columns from the 3 tables. Use syntax that would limit the output to 10 rows
SELECT u.username, f.start_time, f.end_time, m.description, m.calorie_intake
FROM "User" u
JOIN FastingLog f ON u.user_id = f.user_id
JOIN Meal m ON u.user_id = m.user_id
WHERE f.start_time = m.meal_time - INTERVAL '3' HOUR -- Approximate: meal after fast
 AND ROWNUM <= 10;

-- Query 7: Select distinct rows using joins on 3 tables
SELECT DISTINCT u.username, f.fasting_method, w.current_weight
FROM "User" u
JOIN FastingLog f ON u.user_id = f.user_id
JOIN WeightLog w ON u.user_id = w.user_id
WHERE w.log_date = TO_DATE('2025-07-01', 'YYYY-MM-DD');

-- Query 8: Use GROUP BY and HAVING in a select statement using one or more tables
SELECT fasting_method, COUNT(*) AS session_count
FROM FastingLog
GROUP BY fasting_method
HAVING COUNT(*) >= 1
ORDER BY session_count DESC;

-- Query 9: Use IN clause to select data from one or more tables
SELECT username, email
FROM "User"
WHERE user_id IN (
   SELECT user_id
   FROM FastingLog
   WHERE fasting_method = '16:8'
);

-- Query 10: Select length of one column from one table (use LENGTH function)
SELECT username, LENGTH(username) AS username_length
FROM "User"
ORDER BY username_length DESC;

/* Query 11: Delete one record from one table.
Use select statements to demonstrate the table contents before and after the DELETE statement.
Make sure you use ROLLBACK afterwards so that the data will not be physically removed */
SELECT '--- Query 11: Before DELETE ---' AS message FROM dual;
SELECT * FROM HealthMetric WHERE metric_id = 1;

DELETE FROM HealthMetric WHERE metric_id = 1;

SELECT '--- Query 11: After DELETE ---' AS message FROM dual;
SELECT * FROM HealthMetric WHERE metric_id = 1;

ROLLBACK;

/* Query 12: Update one record from one table. 
Use select statements to demonstrate the table contents before and after the UPDATE statement. 
Make sure you use ROLLBACK afterwards so that the data will not be physically removed */
SELECT '--- Query 12: Before UPDATE ---' AS message FROM dual;
SELECT * FROM "User" WHERE user_id = 1;

UPDATE "User"
SET goal_weight = 128.00
WHERE user_id = 1;

SELECT '--- Query 12: After UPDATE ---' AS message FROM dual;
SELECT * FROM "User" WHERE user_id = 1;

ROLLBACK;

-- Advanced Query 1: List all users with their total fasting duration in hours (sum of all sessions)
-- Purpose: Analyze user engagement and fasting commitment
SELECT 
  u.username,
  ROUND(SUM(
    EXTRACT(DAY FROM (f.end_time - f.start_time)) * 24 +
    EXTRACT(HOUR FROM (f.end_time - f.start_time)) +
    EXTRACT(MINUTE FROM (f.end_time - f.start_time)) / 60 +
    EXTRACT(SECOND FROM (f.end_time - f.start_time)) / 3600
  ), 2) AS total_fasting_hours
FROM "User" u
JOIN FastingLog f ON u.user_id = f.user_id
WHERE f.end_time IS NOT NULL
GROUP BY u.user_id, u.username
ORDER BY total_fasting_hours DESC;

-- Advanced Query 2: Find users who have exceeded their calorie intake goal (assuming 2000 cal/day)
-- Purpose: Identify potential overeating patterns
select * from meal; 
SELECT u.username,
      TO_CHAR(m.meal_time, 'YYYY-MM-DD') AS meal_date,
      SUM(m.calorie_intake) AS daily_calories
FROM "User" u
JOIN Meal m ON u.user_id = m.user_id
GROUP BY u.username, TO_CHAR(m.meal_time, 'YYYY-MM-DD')
HAVING SUM(m.calorie_intake) > 2000
ORDER BY daily_calories DESC;

-- Advanced Query 3: Show weight change from start date to latest log
-- Purpose: Track progress toward weight loss goal
SELECT u.username,
      MIN(w.log_date) AS start_date,
      MAX(w.log_date) AS latest_date,
      MIN(w.current_weight) AS starting_weight,
      MAX(w.current_weight) AS latest_weight,
      (MIN(w.current_weight) - MAX(w.current_weight)) AS total_weight_change
FROM "User" u
JOIN WeightLog w ON u.user_id = w.user_id
GROUP BY u.username
HAVING COUNT(w.weight_log_id) > 1;

-- Advanced Query 4: Users who fasted for more than 18 hours
select * from fastinglog;
SELECT 
  u.username,
  f.start_time,
  f.end_time,
  ROUND(
    EXTRACT(DAY FROM (f.end_time - f.start_time)) * 24 +
    EXTRACT(HOUR FROM (f.end_time - f.start_time)) +
    EXTRACT(MINUTE FROM (f.end_time - f.start_time)) / 60 +
    EXTRACT(SECOND FROM (f.end_time - f.start_time)) / 3600,
    2
  ) AS fasting_duration_hours
FROM "User" u
JOIN FastingLog f ON u.user_id = f.user_id
WHERE (
    EXTRACT(DAY FROM (f.end_time - f.start_time)) * 24 +
    EXTRACT(HOUR FROM (f.end_time - f.start_time)) +
    EXTRACT(MINUTE FROM (f.end_time - f.start_time)) / 60 +
    EXTRACT(SECOND FROM (f.end_time - f.start_time)) / 3600
  ) > 18
ORDER BY fasting_duration_hours DESC;


-- Advanced Query 5: Average heart rate and blood pressure by fasting method
-- Purpose: Explore physiological impact of different fasting styles
select * from healthmetric;
SELECT f.fasting_method,
      AVG(h.heart_rate) AS avg_heart_rate,
      AVG(CAST(SUBSTR(h.blood_pressure, 1, INSTR(h.blood_pressure, '/') - 1) AS NUMBER)) AS avg_systolic,
      AVG(CAST(SUBSTR(h.blood_pressure, INSTR(h.blood_pressure, '/') + 1) AS NUMBER)) AS avg_diastolic
FROM FastingLog f
JOIN HealthMetric h ON f.user_id = h.user_id AND f.start_time = h.recorded_date
WHERE h.blood_pressure IS NOT NULL
GROUP BY f.fasting_method;

-- Advanced Query 6: Users who have not logged a meal in the past 7 days
-- Purpose: Flag inactive users for engagement
SELECT u.username, u.email
FROM "User" u
WHERE u.user_id NOT IN (
   SELECT DISTINCT user_id
   FROM Meal
   WHERE meal_time >= SYSTIMESTAMP - INTERVAL '7' DAY
);

-- Advanced Query 7: Correlate fasting duration with calorie intake on the same day
-- Purpose: Analyze if longer fasts lead to higher calorie consumption
SELECT 
  u.username,
  TO_CHAR(f.start_time, 'YYYY-MM-DD') AS fasting_date,
  ROUND((CAST(f.end_time AS DATE) - CAST(f.start_time AS DATE)) * 24, 1) AS fasting_hours,
  COALESCE(SUM(m.calorie_intake), 0) AS calories_after_fast
FROM FastingLog f
JOIN "User" u ON f.user_id = u.user_id
LEFT JOIN Meal m 
  ON u.user_id = m.user_id
  AND TO_CHAR(m.meal_time, 'YYYY-MM-DD') = TO_CHAR(f.start_time, 'YYYY-MM-DD')
  AND m.meal_time > f.end_time
WHERE f.start_time IS NOT NULL AND f.end_time IS NOT NULL
GROUP BY 
  u.username, 
  TO_CHAR(f.start_time, 'YYYY-MM-DD'), 
  f.start_time, 
  f.end_time
ORDER BY fasting_hours DESC;

-- Advanced Query 8: BMI category summary by user
-- Purpose: Classify users by health risk based on BMI
SELECT u.username,
      w.body_mass_index,
      CASE
          WHEN w.body_mass_index < 18.5 THEN 'Underweight'
          WHEN w.body_mass_index < 25 THEN 'Normal'
          WHEN w.body_mass_index < 30 THEN 'Overweight'
          ELSE 'Obese'
      END AS bmi_category
FROM "User" u
JOIN WeightLog w ON u.user_id = w.user_id
WHERE w.log_date = (
   SELECT MAX(log_date)
   FROM WeightLog w2
   WHERE w2.user_id = u.user_id
);