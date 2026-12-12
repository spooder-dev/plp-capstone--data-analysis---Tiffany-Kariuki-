-- =====================================================
-- Healthcare Resource Allocation Analysis
-- =====================================================

---------------------------------------------------------
-- Query 1
-- Average waiting time by county
---------------------------------------------------------

SELECT
    c.county,
    ROUND(AVG(h.waiting_time_minutes),2) AS average_waiting_time
FROM hospital_statistics h
JOIN counties c
ON h.county_id = c.county_id
GROUP BY c.county
ORDER BY average_waiting_time DESC;


---------------------------------------------------------
-- Query 2
-- Counties with high patient volumes
---------------------------------------------------------

SELECT
    c.county,
    SUM(h.patients) AS total_patients
FROM hospital_statistics h
JOIN counties c
ON h.county_id = c.county_id
GROUP BY c.county
ORDER BY total_patients DESC;


---------------------------------------------------------
-- Query 3
-- GROUP BY with HAVING
---------------------------------------------------------

SELECT
    c.county,
    ROUND(AVG(h.waiting_time_minutes),2) AS avg_waiting
FROM hospital_statistics h
JOIN counties c
ON h.county_id = c.county_id
GROUP BY c.county
HAVING avg_waiting > 45
ORDER BY avg_waiting DESC;


---------------------------------------------------------
-- Query 4
-- Window Function
---------------------------------------------------------

SELECT

    county,

    average_waiting_time,

    RANK() OVER(
        ORDER BY average_waiting_time DESC
    ) AS waiting_time_rank

FROM(

SELECT

    c.county,

    ROUND(
        AVG(h.waiting_time_minutes),
        2
    ) AS average_waiting_time

FROM hospital_statistics h

JOIN counties c

ON h.county_id=c.county_id

GROUP BY c.county

);


---------------------------------------------------------
-- Query 5
-- Bed Occupancy
---------------------------------------------------------

SELECT

    c.county,

    ROUND(
        AVG(
            occupied_beds*100.0/hospital_beds
        ),
        2
    ) AS occupancy_rate

FROM hospital_statistics h

JOIN counties c

ON h.county_id=c.county_id

GROUP BY c.county

ORDER BY occupancy_rate DESC;
