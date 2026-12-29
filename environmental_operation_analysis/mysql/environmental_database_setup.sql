CREATE DATABASE environmental_analytics;

USE environmental_analytics;

CREATE TABLE environmental_operations (
    site_code VARCHAR(20),
    site_name VARCHAR(100),
    record_date DATE,
    energy_kwh DECIMAL(10,2),
    runtime_hours DECIMAL(5,2),
    air_quality_aqi DECIMAL(6,2),
    water_ph DECIMAL(4,2),
    maintenance_events INT,
    operating_status VARCHAR(30)
);

