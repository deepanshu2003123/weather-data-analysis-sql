# weather-data-analysis-sql
MySQL database project to store and analyze weather data from meteorological stations across Indian cities.
# 🌦️ Weather Data Analysis — MySQL Project

A relational database project built to store, manage, and analyze weather data collected from meteorological stations across major Indian cities.

---

## 📌 Project Overview

A meteorological institute collects weather data from various stations. This database is designed to:
- Store daily weather records from multiple stations
- Track extreme weather events like storms, floods, and heatwaves
- Compare weather patterns across different locations
- Analyze temperature, precipitation, and wind speed trends

---

## 🗄️ Database Schema

The database consists of **4 tables:**

### 1. `locations`
Stores geographical information about each city.
| Column | Type | Description |
|---|---|---|
| location_id | INT (PK) | Unique ID for each location |
| city | VARCHAR | City name |
| country | VARCHAR | Country name |
| latitude | DECIMAL(9,6) | GPS latitude coordinate |
| longitude | DECIMAL(9,6) | GPS longitude coordinate |

### 2. `weather_stations`
Stores information about each weather station.
| Column | Type | Description |
|---|---|---|
| station_id | INT (PK) | Unique ID for each station |
| station_name | VARCHAR | Name of the station |
| location_id | INT (FK) | References locations table |
| elevation | DECIMAL(8,2) | Height above sea level in metres |

### 3. `daily_records`
Core table — stores daily weather readings from each station.
| Column | Type | Description |
|---|---|---|
| record_id | INT (PK) | Unique ID for each daily entry |
| station_id | INT (FK) | References weather_stations table |
| record_date | DATE | Date of the recording |
| max_temperature | DECIMAL(5,2) | Maximum temperature in °C |
| min_temperature | DECIMAL(5,2) | Minimum temperature in °C |
| precipitation | DECIMAL(6,2) | Rainfall in mm |
| wind_speed | DECIMAL(5,2) | Wind speed in km/h |

### 4. `weather_events`
Stores extreme weather events linked to daily records.
| Column | Type | Description |
|---|---|---|
| event_id | INT (PK) | Unique ID for each event |
| record_id | INT (FK) | References daily_records table |
| event_type | VARCHAR | Storm, Flood, Heatwave, Cyclone, Dust Storm |
| severity | VARCHAR | Low, Medium, High |

---

## 🔗 Entity Relationship Diagram

```
locations (1)
    └──> weather_stations (Many)
              └──> daily_records (Many)
                        └──> weather_events (0 or 1)
```

**Foreign Key Relationships:**
- `weather_stations.location_id` → `locations.location_id`
- `daily_records.station_id` → `weather_stations.station_id`
- `weather_events.record_id` → `daily_records.record_id`

---

## 📊 Dataset Summary

| Table | Rows |
|---|---|
| locations | 5 |
| weather_stations | 7 |
| daily_records | 51 |
| weather_events | 15 |

**Cities Covered:** Mumbai, Delhi, Chennai, Kolkata, Jaipur

**Stations:**
- Mumbai Coastal Station, Mumbai Airport Station
- Delhi Ridge Station, Delhi IGI Station
- Chennai Marina Station
- Kolkata Port Station
- Jaipur Desert Station

---

## 🔍 Queries Solved

| # | Query |
|---|---|
| 1 | List all daily records for a specific weather station for the last 30 days |
| 2 | Calculate the average maximum temperature per city for a given month |
| 3 | Find the location with the highest recorded precipitation |
| 4 | Identify weather stations that recorded a temperature above 35°C |
| 5 | Calculate the total number of severe weather events (severity = 'High') per location |
| 6 | List the top 5 windiest days (highest wind_speed) across all stations |
| 7 | Find stations that have missing data (no daily record) for the current date |
| 8 | Identify the most common type of weather event |
| 9 | Calculate the average annual precipitation per location |
| 10 | Find the date with the largest temperature swing (max_temperature - min_temperature) |

---

## 🛠️ SQL Concepts Used

- DDL — CREATE DATABASE, CREATE TABLE
- DML — INSERT INTO
- JOIN (INNER JOIN, LEFT JOIN) — up to 4 tables
- Aggregate Functions — AVG, MAX, MIN, COUNT, SUM
- GROUP BY, ORDER BY, LIMIT
- Subquery with NOT IN
- Date Functions — CURDATE(), DATE_SUB(), MONTH(), YEAR()
- DISTINCT, ROUND, Arithmetic in SELECT

---

## ⚙️ How to Run

1. Open **MySQL Workbench**
2. Open the `weather_project.sql` file
3. Run the full script — it will create the database, tables, insert data, and execute all queries

---

## 👤 Author

**Deepanshu**
BCA Graduate | Data Analytics Student
Skills: Excel, SQL, Power BI (in progress)
