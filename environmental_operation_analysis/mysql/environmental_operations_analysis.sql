USE environmental_analytics;

SELECT COUNT(*) AS total_records
FROM environmental_operations;

SELECT * 
FROM environmental_operations
LIMIT 10;


SELECT
    site_name,
    SUM(maintenance_events) AS total_events,
    CASE
        WHEN SUM(maintenance_events) >= 10
        THEN 'High Maintenance'
        WHEN SUM(maintenance_events) >= 5
        THEN 'Medium Maintenance'
        ELSE 'Low Maintenance'
    END AS maintenance_level
FROM environmental_operations
GROUP BY site_name;

WITH SiteEnergy AS (
    SELECT
        site_name,
        SUM(energy_kwh) AS total_energy,
        SUM(runtime_hours) AS total_runtime
    FROM environmental_operations
    GROUP BY site_name
)
SELECT
    site_name,
    ROUND(total_energy / total_runtime, 2)
    AS energy_per_hour
FROM SiteEnergy
ORDER BY energy_per_hour DESC;

SELECT
    site_name,
    total_energy,
    RANK() OVER (
        ORDER BY total_energy DESC
    ) AS energy_rank
FROM (
    SELECT
        site_name,
        SUM(energy_kwh) AS total_energy
    FROM environmental_operations
    GROUP BY site_name
) AS site_summary;

SELECT
    e.site_code,
    e.site_name,
    e.energy_kwh,
    e.runtime_hours,
    e.maintenance_events
FROM environmental_operations e
INNER JOIN (
    SELECT site_code
    FROM environmental_operations
    GROUP BY site_code
) s
ON e.site_code = s.site_code
LIMIT 10;

SELECT
    COUNT(*) AS total_records,
    SUM(energy_kwh) AS total_energy,
    SUM(maintenance_events) AS total_maintenance
FROM environmental_operations;
