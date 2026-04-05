CREATE DATABASE Weather_db;
USE weather_db;
CREATE TABLE locations (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    city        VARCHAR(100) NOT NULL,
    country     VARCHAR(100) NOT NULL,
    latitude    DECIMAL(9,6) NOT NULL,
    longitude   DECIMAL(9,6) NOT NULL
);
CREATE TABLE weather_stations (
    station_id   INT PRIMARY KEY AUTO_INCREMENT,
    station_name VARCHAR(150) NOT NULL,
    location_id  INT NOT NULL,
    elevation    DECIMAL(8,2),
    FOREIGN KEY (location_id) REFERENCES locations(location_id)
);
CREATE TABLE daily_records (
    record_id       INT PRIMARY KEY AUTO_INCREMENT,
    station_id      INT NOT NULL,
    record_date     DATE NOT NULL,
    max_temperature DECIMAL(5,2),
    min_temperature DECIMAL(5,2),
    precipitation   DECIMAL(6,2),
    wind_speed      DECIMAL(5,2),
    FOREIGN KEY (station_id) REFERENCES weather_stations(station_id)
);
CREATE TABLE weather_events (
    event_id   INT PRIMARY KEY AUTO_INCREMENT,
    record_id  INT NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    severity   VARCHAR(50) NOT NULL,
    FOREIGN KEY (record_id) REFERENCES daily_records(record_id)
);
SHOW TABLES;
INSERT INTO locations (city, country, latitude, longitude) VALUES
('Mumbai',    'India', 19.076090, 72.877426),
('Delhi',     'India', 28.613939, 77.209021),
('Chennai',   'India', 13.082680, 80.270721),
('Kolkata',   'India', 22.572646, 88.363895),
('Jaipur',    'India', 26.912434, 75.787271);
SELECT * FROM locations;

INSERT INTO weather_stations (station_name, location_id, elevation) VALUES
('Mumbai Coastal Station',   1, 14.00),
('Mumbai Airport Station',   1, 11.00),
('Delhi Ridge Station',      2, 216.00),
('Delhi IGI Station',        2, 237.00),
('Chennai Marina Station',   3, 6.00),
('Kolkata Port Station',     4, 9.00),
('Jaipur Desert Station',    5, 431.00);
SELECT * FROM weather_stations;

INSERT INTO daily_records (station_id, record_date, max_temperature, min_temperature, precipitation, wind_speed) VALUES
-- Mumbai Coastal Station (station_id = 1)
(1, '2026-03-01', 34.50, 24.00, 12.50, 18.00),
(1, '2026-03-10', 36.20, 25.50, 0.00,  22.00),
(1, '2026-03-20', 37.80, 26.00, 5.00,  35.00),
(1, '2026-03-27', 33.00, 23.50, 8.00,  20.00),

-- Mumbai Airport Station (station_id = 2)
(2, '2026-03-05', 35.10, 24.50, 20.00, 25.00),
(2, '2026-03-15', 36.80, 25.00, 15.00, 30.00),
(2, '2026-03-25', 38.00, 27.00, 0.00,  28.00),

-- Delhi Ridge Station (station_id = 3)
(3, '2026-03-01', 29.00, 14.00, 0.00,  15.00),
(3, '2026-03-10', 31.50, 16.00, 2.00,  18.00),
(3, '2026-03-20', 38.50, 20.00, 0.00,  20.00),
(3, '2026-03-27', 40.00, 22.00, 0.00,  24.00),

-- Delhi IGI Station (station_id = 4)
(4, '2026-03-05', 28.50, 13.00, 0.00,  12.00),
(4, '2026-03-15', 33.00, 17.50, 1.00,  16.00),
(4, '2026-03-25', 39.50, 21.00, 0.00,  22.00),

-- Chennai Marina Station (station_id = 5)
(5, '2026-03-01', 36.00, 27.00, 45.00, 40.00),
(5, '2026-03-10', 37.50, 28.00, 60.00, 45.00),
(5, '2026-03-20', 35.00, 26.50, 30.00, 38.00),
(5, '2026-03-27', 36.50, 27.50, 25.00, 42.00),

-- Kolkata Port Station (station_id = 6)
(6, '2026-03-05', 35.50, 24.00, 18.00, 32.00),
(6, '2026-03-15', 36.00, 25.00, 22.00, 36.00),
(6, '2026-03-25', 34.00, 23.00, 10.00, 28.00),

-- Jaipur Desert Station (station_id = 7)
-- NO record for today (2026-03-27) — for Query 7!
(7, '2026-03-01', 32.00, 10.00, 0.00,  28.00),
(7, '2026-03-10', 38.00, 12.00, 0.00,  35.00),
(7, '2026-03-20', 41.00, 15.00, 0.00,  40.00);

INSERT INTO daily_records (station_id, record_date, max_temperature, min_temperature, precipitation, wind_speed) VALUES
(1, '2026-03-28', 34.00, 23.00, 6.00,  19.00),
(1, '2026-03-31', 35.50, 24.00, 0.00,  21.00),
(1, '2026-04-02', 36.00, 25.00, 4.00,  23.00),
(2, '2026-03-28', 35.00, 24.00, 8.00,  24.00),
(2, '2026-03-31', 36.50, 25.00, 0.00,  26.00),
(2, '2026-04-02', 37.00, 26.00, 2.00,  27.00),
(3, '2026-03-28', 39.00, 21.00, 0.00,  22.00),
(3, '2026-03-31', 40.00, 22.00, 0.00,  25.00),
(3, '2026-04-02', 41.00, 23.00, 0.00,  27.00),
(4, '2026-03-28', 38.00, 20.00, 0.00,  20.00),
(4, '2026-03-31', 39.00, 21.00, 0.00,  22.00),
(4, '2026-04-02', 40.00, 22.00, 0.00,  24.00),
(5, '2026-03-28', 36.00, 27.00, 20.00, 38.00),
(5, '2026-03-31', 37.00, 28.00, 15.00, 40.00),
(5, '2026-04-02', 36.50, 27.50, 18.00, 41.00),
(6, '2026-03-28', 35.00, 24.00, 12.00, 30.00),
(6, '2026-03-31', 36.00, 25.00, 8.00,  32.00),
(6, '2026-04-02', 35.50, 24.50, 10.00, 31.00),
(7, '2026-03-28', 42.00, 16.00, 0.00,  38.00),
(7, '2026-03-31', 43.00, 17.00, 0.00,  40.00),
(7, '2026-04-02', 42.50, 16.50, 0.00,  39.00);

INSERT INTO daily_records (station_id, record_date, max_temperature, min_temperature, precipitation, wind_speed) VALUES
(1, '2026-04-06', 36.50, 25.00, 3.00,  20.00),
(2, '2026-04-06', 37.00, 26.00, 0.00,  25.00),
(3, '2026-04-06', 41.50, 23.50, 0.00,  26.00),
(4, '2026-04-06', 40.50, 22.50, 0.00,  23.00),
(5, '2026-04-06', 37.50, 28.00, 22.00, 42.00),
(6, '2026-04-06', 36.00, 25.00, 9.00,  31.00);
-- ❌ Jaipur (station_id 7) intentionally missing!


SELECT * FROM daily_records;

INSERT INTO weather_events (record_id, event_type, severity) VALUES
-- Mumbai records
(2,  'Heatwave', 'High'),
(5,  'Storm',    'Medium'),
(6,  'Storm',    'High'),

-- Delhi records
(10, 'Heatwave', 'High'),
(11, 'Heatwave', 'High'),
(13, 'Dust Storm', 'Medium'),
(14, 'Heatwave', 'High'),

-- Chennai records
(15, 'Flood',   'High'),
(16, 'Flood',   'High'),
(17, 'Storm',   'Medium'),
(18, 'Cyclone', 'High'),

-- Kolkata records
(19, 'Storm',   'Medium'),
(20, 'Flood',   'High'),

-- Jaipur records
(22, 'Dust Storm', 'Low'),
(23, 'Heatwave',   'High');
SELECT * FROM weather_events;

SELECT 
    l.city,
    ws.station_name,
    dr.record_date,
    dr.max_temperature,
    we.event_type,
    we.severity
FROM locations l
JOIN weather_stations ws ON l.location_id = ws.location_id
JOIN daily_records dr ON ws.station_id = dr.station_id
LEFT JOIN weather_events we ON dr.record_id = we.record_id
ORDER BY l.city, dr.record_date;

-- List all daily records for a specific weather station for the last 30 days.
SELECT 
    ws.station_name,
    dr.record_date,
    dr.max_temperature,
    dr.min_temperature,
    dr.precipitation,
    dr.wind_speed
FROM daily_records dr
JOIN weather_stations ws ON dr.station_id = ws.station_id
WHERE dr.station_id = 1
AND dr.record_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

-- Calculate the average maximum temperature per city for a given month.
SELECT 
    l.city,
    AVG(dr.max_temperature) AS avg_max_temperature
FROM daily_records dr
JOIN weather_stations ws ON dr.station_id = ws.station_id
JOIN locations l ON ws.location_id = l.location_id
WHERE MONTH(dr.record_date) = 3
AND YEAR(dr.record_date) = 2026
GROUP BY l.city;

-- Find the location with the highest recorded precipitation.
SELECT 
    l.city,
    MAX(dr.precipitation) AS highest_precipitation
FROM daily_records dr
JOIN weather_stations ws ON dr.station_id = ws.station_id
JOIN locations l ON ws.location_id = l.location_id
GROUP BY l.city
ORDER BY highest_precipitation DESC
LIMIT 1;

-- Identify weather stations that recorded a temperature above 35°C.
SELECT DISTINCT
    ws.station_name,
    l.city,
    dr.max_temperature,
    dr.record_date
FROM daily_records dr
JOIN weather_stations ws ON dr.station_id = ws.station_id
JOIN locations l ON ws.location_id = l.location_id
WHERE dr.max_temperature > 35
ORDER BY dr.max_temperature DESC;

-- Calculate the total number of severe weather events (severity = 'High') per location.
SELECT 
    l.city,
    COUNT(we.event_id) AS total_high_severity_events
FROM weather_events we
JOIN daily_records dr ON we.record_id = dr.record_id
JOIN weather_stations ws ON dr.station_id = ws.station_id
JOIN locations l ON ws.location_id = l.location_id
WHERE we.severity = 'High'
GROUP BY l.city
ORDER BY total_high_severity_events DESC;

-- List the top 5 windiest days (highest wind_speed) across all stations.
SELECT 
    l.city,
    ws.station_name,
    dr.record_date,
    dr.wind_speed
FROM daily_records dr
JOIN weather_stations ws ON dr.station_id = ws.station_id
JOIN locations l ON ws.location_id = l.location_id
ORDER BY dr.wind_speed DESC
LIMIT 5;

-- Find stations that have missing data (no daily record) for the current date.
SELECT 
    ws.station_id,
    ws.station_name,
    l.city
FROM weather_stations ws
JOIN locations l ON ws.location_id = l.location_id
WHERE ws.station_id NOT IN (
    SELECT station_id 
    FROM daily_records
    WHERE record_date = CURDATE()
);

-- Identify the most common type of weather event.
SELECT 
    event_type,
    COUNT(event_id) AS total_occurrences
FROM weather_events
GROUP BY event_type
ORDER BY total_occurrences DESC
LIMIT 1;

-- Calculate the average annual precipitation per location.
SELECT 
    l.city,
    YEAR(dr.record_date) AS year,
    ROUND(AVG(dr.precipitation), 2) AS avg_annual_precipitation
FROM daily_records dr
JOIN weather_stations ws ON dr.station_id = ws.station_id
JOIN locations l ON ws.location_id = l.location_id
GROUP BY l.city, YEAR(dr.record_date)
ORDER BY avg_annual_precipitation DESC;

-- Find the date with the largest temperature swing (max_temperature - min_temperature) at any station.
SELECT 
    l.city,
    ws.station_name,
    dr.record_date,
    dr.max_temperature,
    dr.min_temperature,
    (dr.max_temperature - dr.min_temperature) AS temperature_swing
FROM daily_records dr
JOIN weather_stations ws ON dr.station_id = ws.station_id
JOIN locations l ON ws.location_id = l.location_id
ORDER BY temperature_swing DESC
LIMIT 1;



