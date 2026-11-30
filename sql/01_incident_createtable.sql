CREATE DATABASE IF NOT EXISTS incident_db;
USE incident_db;

DROP TABLE IF EXISTS stg_incident;

CREATE TABLE stg_incident (
  event_id VARCHAR(20), number VARCHAR(20), incident_state VARCHAR(30),
  reassignment_count VARCHAR(10), reopen_count VARCHAR(10), made_sla VARCHAR(10),
  caller_id VARCHAR(30), opened_by VARCHAR(40), opened_at VARCHAR(30),
  contact_type VARCHAR(30), location VARCHAR(40), category VARCHAR(40),
  subcategory VARCHAR(40), impact VARCHAR(20), urgency VARCHAR(20),
  priority VARCHAR(20), assignment_group VARCHAR(30), knowledge VARCHAR(10),
  closed_code VARCHAR(20), resolved_by VARCHAR(40), resolved_at VARCHAR(30),
  closed_at VARCHAR(30), sla_status VARCHAR(15), priority_code VARCHAR(5),
  priority_label VARCHAR(20), resolution_hours VARCHAR(20), closure_hours VARCHAR(20),
  opened_date VARCHAR(20), opened_month VARCHAR(10), opened_weekday VARCHAR(10),
  opened_hour VARCHAR(5), is_reassigned VARCHAR(5), is_reopened VARCHAR(5),
  is_breached VARCHAR(5), reassignment_band VARCHAR(10), reopen_status VARCHAR(20),
  weekday_label VARCHAR(15)
);

-- Check the staging load

SELECT COUNT(*) AS rows_loaded FROM stg_incident;

DROP TABLE IF EXISTS incident;
CREATE TABLE incident (
  event_id INT PRIMARY KEY,
  number VARCHAR(12) NOT NULL,
  incident_state VARCHAR(20),
  reassignment_count TINYINT UNSIGNED,
  reopen_count TINYINT UNSIGNED,
  made_sla TINYINT(1),
  caller_id VARCHAR(20),
  opened_by VARCHAR(30),
  opened_at DATETIME,
  contact_type VARCHAR(20),
  location VARCHAR(30),
  category VARCHAR(30),
  subcategory VARCHAR(30),
  impact VARCHAR(15),
  urgency VARCHAR(15),
  priority VARCHAR(15),
  assignment_group VARCHAR(20),
  knowledge TINYINT(1),
  closed_code VARCHAR(15),
  resolved_by VARCHAR(30),
  resolved_at DATETIME,
  closed_at DATETIME,
  sla_status VARCHAR(10),
  priority_code TINYINT,
  priority_label VARCHAR(15),
  resolution_hours DECIMAL(10,2),
  closure_hours DECIMAL(10,2),
  opened_date DATE,
  opened_month CHAR(7),
  opened_weekday CHAR(3),
  opened_hour TINYINT,
  is_reassigned TINYINT(1),
  is_reopened TINYINT(1),
  is_breached TINYINT(1),
  reassignment_band VARCHAR(5),
  reopen_status VARCHAR(15),
  weekday_label VARCHAR(10)
);

-- Convert and load the final table

INSERT INTO incident
SELECT
  CAST(event_id AS UNSIGNED),
  TRIM(number),
  TRIM(incident_state),
  CAST(reassignment_count AS UNSIGNED),
  CAST(reopen_count AS UNSIGNED),
  CASE UPPER(TRIM(made_sla)) WHEN 'TRUE' THEN 1 ELSE 0 END,
  NULLIF(TRIM(caller_id), ''),
  NULLIF(TRIM(opened_by), ''),
  STR_TO_DATE(NULLIF(TRIM(opened_at), ''), '%d-%m-%Y %H:%i'),
  TRIM(contact_type),
  TRIM(location),
  TRIM(category),
  TRIM(subcategory),
  TRIM(impact),
  TRIM(urgency),
  TRIM(priority),
  TRIM(assignment_group),
  CASE UPPER(TRIM(knowledge)) WHEN 'TRUE' THEN 1 ELSE 0 END,
  NULLIF(TRIM(closed_code), ''),
  NULLIF(TRIM(resolved_by), ''),
  STR_TO_DATE(NULLIF(TRIM(resolved_at), ''), '%d-%m-%Y %H:%i'),
  STR_TO_DATE(NULLIF(TRIM(closed_at), ''), '%d-%m-%Y %H:%i'),
  TRIM(sla_status),
  CAST(priority_code AS SIGNED),
  TRIM(priority_label),
  CAST(NULLIF(TRIM(resolution_hours), '') AS DECIMAL(10,2)),
  CAST(NULLIF(TRIM(closure_hours), '') AS DECIMAL(10,2)),
  STR_TO_DATE(TRIM(opened_date), '%d-%b-%Y'),
  TRIM(opened_month),
  TRIM(opened_weekday),
  CAST(opened_hour AS SIGNED),
  CAST(is_reassigned AS SIGNED),
  CAST(is_reopened AS SIGNED),
  CAST(is_breached AS SIGNED),
  TRIM(reassignment_band),
  TRIM(reopen_status),
  TRIM(REPLACE(weekday_label, '\r', ''))
FROM stg_incident;

USE incident_db;
SELECT COUNT(*) FROM incident;

SELECT * FROM incident;

