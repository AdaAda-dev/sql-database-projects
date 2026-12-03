SET ECHO ON; 

/* DROP stateents to run script many times without errors */

-- Triggers
DROP TRIGGER trg_user_sequence;
DROP TRIGGER trg_meal_sequence;


-- Sequence
DROP SEQUENCE seq_user_id;
DROP SEQUENCE seq_meal_id;
DROP SEQUENCE seq_fastinglog_id;
DROP SEQUENCE seq_healthmetric_id;
DROP SEQUENCE seq_weightlog_id;

--views
DROP VIEW vw_daily_fasting_summary;
DROP VIEW vw_daily_calorie_intake;

--Indexes

DROP INDEX idx_meal_user_id;
DROP INDEX idx_fastinglog_user_id;
DROP INDEX idx_healthmetric_user_id;
DROP INDEX idx_weightlog_user_id;

-- Tables
DROP TABLE WeightLog;
DROP TABLE HealthMetric;
DROP TABLE Meal;
DROP TABLE FastingLog;
DROP TABLE "User";


/* Creating tables for fasting log database */

/* User Table */

CREATE TABLE "User" (
user_id NUMBER PRIMARY KEY,
username VARCHAR(50) NOT NULL,
email VARCHAR2(100) UNIQUE NOT NULL,
created_when DATE DEFAULT SYSDATE, 
goal_weight NUMBER(2,5),
CONSTRAINT chk_goal_weight CHECK(goal_weight > 0)
);

/* Meal table */
CREATE TABLE Meal (
meal_id NUMBER PRIMARY KEY,
user_id NUMBER REFERENCES "User"(user_id),
meal_time TIMESTAMP NOT NULL,
description VARCHAR2(200),
calorie_intake NUMBER(6,2) NOT NULL,
meal_type VARCHAR2(50),
CONSTRAINT chk_calories CHECK(calorie_intake > 0)
);

/* Fasting Log Table */

CREATE TABLE FastingLog(
log_id NUMBER PRIMARY KEY,
user_id NUMBER REFERENCES "User"(user_id),
start_time TIMESTAMP NOT NULL, 
end_time TIMESTAMP,
notes VARCHAR2(200),
fasting_method VARCHAR2(50)
);

/* HealthMetric Table */

CREATE TABLE HealthMetric (
metric_id NUMBER PRIMARY KEY,
user_id NUMBER REFERENCES "User"(user_id),
recorded_date DATE NOT NULL,
blood_sugar NUMBER(5,2),
blood_pressure NUMBER(5,2),
heart_rate NUMBER(3)
);

/* WeightLog Table*/

CREATE TABLE WeightLog (
weight_log_id NUMBER PRIMARY KEY,
user_id NUMBER REFERENCES "User"(user_id),
log_date DATE NOT NULL,
current_weight NUMBER(5,2) NOT NULL,
notes VARCHAR2(200),
body_mass_index NUMBER(5,2)
);

/* Step 3: Creating the Indexes */


/* Index on Meal.user_id for faster joins  */
CREATE INDEX idx_meal_user_id ON Meal(user_id);

/* Index on FastingLog.user_id for faster joins */
CREATE INDEX idx_fastinglog_user_id ON FastingLog(user_id);

/* Index on HealthMetric.user_id for faster joins */
CREATE INDEX idx_healthmetric_user_id ON HealthMetric(user_id);

/* Index on weightlog.user_id for faster joins */
CREATE INDEX idx_weightlog_user_id ON WeightLog(user_id);


/* Step 4: Create Views */
-- Business Purpose: Allows users to view a summary of all their fasting sessions with duration
CREATE OR REPLACE VIEW vw_daily_fasting_summary AS
SELECT 
    u.user_id,
    u.username,
    HealthMetric.recorded_date,
    HealthMetric.blood_sugar,
    HealthMetric.blood_pressure,
    HealthMetric.heart_rate
FROM "User" u
JOIN HealthMetric ON u.user_id = healthmetric.user_id;

-- View 2: View to show daily calorie intake
-- Business Purpose: Summarise daily calorie intake
CREATE OR REPLACE VIEW vw_daily_calorie_intake AS
SELECT 
    TO_CHAR(meal.meal_time, 'YYYY-MM-DD') AS date_of_meal,
    SUM(meal.calorie_intake) AS total_calories
    FROM Meal
    GROUP BY TO_CHAR(meal.meal_time, 'YYYY-MM-DD');

/* Step 5: Create Sequences */
CREATE SEQUENCE seq_user_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_meal_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_fastinglog_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_healthmetric_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_weightlog_id START WITH 1 INCREMENT BY 1;

/* Step 6: Create Triggers */
-- Trigger 1: Auto-generate user_id using sequence
-- Business Purpose: Automatically assign unique user_id for each new user
CREATE OR REPLACE TRIGGER trg_user_sequence
BEFORE INSERT ON "User"
FOR EACH ROW
BEGIN
    SELECT seq_user_id.NEXTVAL INTO :NEW.user_id FROM dual;
END;
/
-- Trigger 2: Assign meal_ID using sequence
-- Business Purpose: Generates meal IDS for new meals 
CREATE OR REPLACE TRIGGER trg_meal_sequence
BEFORE INSERT ON Meal
FOR EACH ROW
BEGIN
     SELECT seq_meal_id.NEXTVAL INTO :NEW.meal_id FROM dual;
END;
/
-- Trigger for FastingLog
CREATE OR REPLACE TRIGGER trg_fastinglog_sequence
BEFORE INSERT ON FastingLog
FOR EACH ROW
BEGIN
    SELECT seq_fastinglog_id.NEXTVAL INTO :NEW.log_id FROM dual;
END;
/

-- Trigger for HealthMetric
CREATE OR REPLACE TRIGGER trg_healthmetric_sequence
BEFORE INSERT ON HealthMetric
FOR EACH ROW
BEGIN
    SELECT seq_healthmetric_id.NEXTVAL INTO :NEW.metric_id FROM dual;
END;
/

-- Trigger for WeightLog
CREATE OR REPLACE TRIGGER trg_weightlog_sequence
BEFORE INSERT ON WeightLog
FOR EACH ROW
BEGIN
    SELECT seq_weightlog_id.NEXTVAL INTO :NEW.weight_log_id FROM dual;
END;
/
SELECT trigger_name FROM user_triggers;

/* Step 7: DATA DICTIONARY QUERIES */

SELECT table_name FROM user_tables; -- to show all tables
SELECT index_name, table_name FROM user_indexes; -- to show all indexes
SELECT view_name FROM user_views; -- to show all views
SELECT trigger_name FROM user_triggers; -- to show all triggers 
SELECT sequence_name FROM user_sequences; -- to show all sequences

