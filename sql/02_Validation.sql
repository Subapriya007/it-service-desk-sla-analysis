-- DATA VALIDATION: To Confirm the import is complete and clean before running any analysis
-- Validate (the three checks) total rows-24918, unique incidents - 24918, first opened 2016-02-29 01:16:00, last opened 2017-02-16 14:17:00, no resolution time 1556

Use incident_db;
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT number) AS unique_incidents,
       MIN(opened_at) AS first_opened,
       MAX(opened_at) AS last_opened,
       SUM(resolved_at IS NULL) AS no_resolution_time
FROM incident;

-- Find missing values in the columns the analysis depends on

SELECT SUM(priority IS NULL) AS null_priority,
       SUM(category IS NULL) AS null_category,
       SUM(assignment_group IS NULL) AS null_group,
       SUM(closed_at IS NULL) AS null_closed
FROM incident;

-- Find impossible dates (resolved before opened)

SELECT COUNT(*) AS bad_date_rows
FROM incident
WHERE resolved_at < opened_at;

-- Find out why 1,556 incidents have no resolution time
SELECT incident_state,
       COUNT(*) AS incidents,
       SUM(resolved_at IS NULL) AS no_resolved_at
FROM incident
GROUP BY incident_state
ORDER BY incidents DESC;


SELECT made_sla, COUNT(*) AS incidents
FROM incident
GROUP BY made_sla;

SELECT made_sla, is_breached, sla_status, COUNT(*) AS incidents
FROM incident
GROUP BY made_sla, is_breached, sla_status;

