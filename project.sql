CREATE DATABASE AUTOMPG;
USE AUTOMPG;
CREATE TABLE automp (
mpg FLOAT,cylinders INT,displacement FLOAT,horsepower VARCHAR (10),weight FLOAT,acceleration FLOAT,model_year INT,origin INT,car_name VARCHAR(100)
);

SELECT horsepower FROM auto LIMIT 10;
SELECT COUNT(*) FROM auto;
SELECT * FROM AUTO LIMIT 10;

USE AUTOMPG;

SELECT 
    SUBSTRING_INDEX(car_name, ' ', 1) AS brand,
    cylinders AS engine_type,
    ROUND(AVG(mpg), 2) AS avg_mileage
FROM auto
WHERE car_name IS NOT NULL AND car_name != ''
GROUP BY SUBSTRING_INDEX(car_name, ' ', 1), cylinders
ORDER BY avg_mileage DESC;

SELECT 
    ROUND(AVG(mpg), 2) AS mean_mpg,
    ROUND(VARIANCE(mpg), 2) AS variance_mpg
FROM auto;

DESC AUTO;

SELECT
SUBSTRING_INDEX(car_name,' ', 1) AS brand,
AVG(mpg) AS avg_mpg
FROM auto
GROUP BY SUBSTRING_INDEX(car_name,' ', 1) 
ORDER BY avg_mpg DESC;

SELECT 
    cylinders,
    AVG(mpg) AS avg_mpg
FROM auto
GROUP BY cylinders
ORDER BY cylinders;