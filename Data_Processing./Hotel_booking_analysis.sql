-- CREATE THE DATABASE HOTEL_DB
create database HOTEL_DB;
USE SCHEMA PUBLIC;

-- CREATE FILE FORMAT
CREATE OR REPLACE FILE FORMAT FF_CSV
TYPE = 'CSV'
FIELD_OPTIONALLY_ENCLOSED_BY = '"'
SKIP_HEADER = 1
NULL_IF = ('NULL', 'null','')

-- CREATE STAGE
CREATE OR REPLACE STAGE STG_HOTEL_BOOKINGS
FILE_FORMAT = FF_CSV;

-- CREATE A TABLE
CREATE TABLE BRONZE_HOTEL_BOOKING(
booking_id string,
hotel_id string,
hotel_city string,
customer_id string,
customer_name string,
customer_email string,
check_in_date string,
check_out_date string,
room_type string,
num_guests string,
total_amount string,
currency string,
booking_status string
);

--  copy data into table from stage 
COPY INTO BRONZE_HOTEL_BOOKING
FROM @STG_HOTEL_BOOKINGS
FILE_FORMAT =(FORMAT_NAME = FF_CSV)
ON_ERROR = 'CONTINUE';



--  SHOW FIRST 50 ROWS FROM TABLE 
SELECT * FROM BRONZE_HOTEL_BOOKING LIMIT 50;

-- CREATING NEW TABLE WITH DATATYPE THAT WE WANT FOR EACH COLUMN IN THE THE TABLE
CREATE TABLE SILVER_HOTEL_BOOKING(
booking_id varchar,
hotel_id varchar,
hotel_city varchar,
customer_id varchar,
customer_name varchar,
customer_email varchar,
check_in_date date,
check_out_date date,
room_type varchar,
num_guests integer,
total_amount float,
currency varchar,
booking_status varchar
);


-- TRY TO FIND ERROR DATA IN THE TABLE:
SELECT customer_email
FROM BRONZE_HOTEL_BOOKING
WHERE NOT (customer_email LIKE '%@%.%')
    OR customer_email IS NULL
    
select total_amount
from BRONZE_HOTEL_BOOKING
where TRY_TO_NUMBER(total_amount)<0;

select check_in_date,check_out_date
from BRONZE_HOTEL_BOOKING
where TRY_TO_DATE(check_out_date) < TRY_TO_DATE(check_in_date);

SELECT DISTINCT BOOKING_STATUS
FROM BRONZE_HOTEL_BOOKING;

-- Iserting Cleaned data to Silver layer
INSERT INTO SILVER_HOTEL_BOOKING
SELECT
    booking_id,
    hotel_id,
    INITCAP(TRIM(hotel_city)) AS hotel_city,
    customer_id,
    INITCAP(TRIM(customer_name)) AS customer_name,
    CASE
        WHEN customer_email LIKE '%@%.%' THEN LOWER(TRIM(customer_email))
        ELSE NULL
    END AS customer_email,
    TRY_TO_DATE(NULLIF(check_in_date, '')) AS check_in_date,
    TRY_TO_DATE(NULLIF(check_out_date, '')) AS check_out_date,
    room_type,
    num_guests,
    ABS(TRY_TO_NUMBER(total_amount)) AS total_amount,
    currency,
    CASE
        WHEN LOWER(booking_status) in ('confirmeeed', 'confirmd') THEN 'Confirmed'
        ELSE booking_status
    END AS booking_status
    FROM BRONZE_HOTEL_BOOKING
    WHERE
        TRY_TO_DATE(check_in_date) IS NOT NULL
        AND TRY_TO_DATE(check_out_date) IS NOT NULL
        AND TRY_TO_DATE(check_out_date) >= TRY_TO_DATE(check_in_date);



-- see the silver hotel booking table
    SELECT * FROM SILVER_HOTEL_BOOKING LIMIT 30;

-- Create Gold Tables
CREATE TABLE GOLD_AGG_DAILY_BOOKING AS
SELECT
    check_in_date AS date,
    COUNT(*) AS total_booking,
    SUM(total_amount) AS total_revenue
FROM SILVER_HOTEL_BOOKING
GROUP BY check_in_date
ORDER BY date;


-- create total city sales table:
CREATE TABLE GOLD_AGG_HOTEL_CITY_SALES AS
SELECT
    hotel_city,
    SUM(total_amount) AS total_revenue
FROM SILVER_HOTEL_BOOKING
GROUP BY hotel_city
ORDER BY total_revenue DESC;

-- 
CREATE TABLE GOLD_BOOKING_CLEAN AS
SELECT
    booking_id,
    hotel_id,
    hotel_city,
    customer_id,
    customer_name,
    customer_email,
    check_in_date,
    check_out_date,
    room_type,
    num_guests,
    total_amount,
    currency,
    booking_status
FROM SILVER_HOTEL_BOOKING;

SELECT * FROM GOLD_AGG_DAILY_BOOKING LIMIT 30;

SELECT * FROM GOLD_AGG_HOTEL_CITY_SALES LIMIT 30;