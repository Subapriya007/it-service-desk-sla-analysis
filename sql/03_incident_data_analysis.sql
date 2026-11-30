USE incident_db;

-- SECTION 1: OVERALL KPIs
-- How is the service desk performing overall?

SELECT COUNT(*) AS total_incidents,
       ROUND(AVG(made_sla = 1) * 100, 1) AS sla_met_pct,
       ROUND(AVG(made_sla = 0) * 100, 1) AS sla_breached_pct,
       ROUND(AVG(reassignment_count), 2) AS avg_transfers,
       ROUND(AVG(reopen_count), 2) AS avg_reopens,
       ROUND(AVG(CASE WHEN resolved_at IS NOT NULL
                 THEN TIMESTAMPDIFF(HOUR, opened_at, resolved_at) END), 1) AS avg_resolution_hours
FROM incident;

-- FINDING: 1. 63.4% of 24,918 incidents met SLA; 36.6% breached.
--          2. Average resolution is 177.8 hours (about 7.4 days); reopens are rare (0.01), transfers average 0.94.


-- SECTION 2: SLA ANALYSIS (GROUP BY)

-- SLA by priority
SELECT priority,
       COUNT(*) AS incidents,
       ROUND(AVG(made_sla = 1) * 100, 1) AS sla_met_pct,
       ROUND(AVG(CASE WHEN resolved_at IS NOT NULL
                 THEN TIMESTAMPDIFF(HOUR, opened_at, resolved_at) END), 1) AS avg_resolution_hours,
       MAX(CASE WHEN resolved_at IS NOT NULL
           THEN TIMESTAMPDIFF(HOUR, opened_at, resolved_at) END) AS max_resolution_hours
FROM incident
GROUP BY priority
ORDER BY priority;

-- FINDING: 1. Critical and High incidents almost never meet SLA (1.9% and 0.5%), while Low meets it 84.1% of the time.
--          2. Moderate is 94% of volume and 91% of all breaches (8,321 of 9,115), so it drives the overall result.

-- Worst categories for SLA (min 100 incidents)
SELECT category,
       COUNT(*) AS incidents,
       ROUND(AVG(made_sla = 1) * 100, 1) AS sla_met_pct,
       ROUND(AVG(reassignment_count), 2) AS avg_transfers
FROM incident
GROUP BY category
HAVING COUNT(*) >= 100
ORDER BY sla_met_pct ASC;

-- FINDING: 1. Category 55 has the lowest SLA (20.8%), followed by Category 45 (25.9%).
--          2. Category 46 is the biggest weak spot: 2,432 incidents at only 48.4% SLA.

-- SECTION 3: TOP N
-- Which teams handle the most incidents?

SELECT assignment_group, COUNT(*) AS incidents
FROM incident
GROUP BY assignment_group
ORDER BY incidents DESC
LIMIT 10;

-- FINDING: 1. Group 70 handles 9,444 incidents (37.9% of all), over four times any other team.
--          2. 2,157 incidents (8.7%) have no assigned group.

-- SECTION 4: CTE
-- Which teams breach SLA more than the desk average?

WITH overall AS (
    SELECT AVG(made_sla = 0) AS avg_breach FROM incident
),
by_group AS (
    SELECT assignment_group,
           COUNT(*) AS incidents,
           AVG(made_sla = 0) AS breach_rate
    FROM incident
    GROUP BY assignment_group
)
SELECT g.assignment_group,
       g.incidents,
       ROUND(g.breach_rate * 100, 1) AS breach_pct,
       ROUND(o.avg_breach * 100, 1) AS overall_breach_pct
FROM by_group g
CROSS JOIN overall o
WHERE g.breach_rate > o.avg_breach
  AND g.incidents >= 100
ORDER BY g.breach_rate DESC;

-- FINDING: 1. 27 teams breach SLA above the 36.6% desk average; Group 12 is worst at 87% (123 incidents).
--          2. Group 25 stands out on volume: 1,243 incidents at a 57.2% breach rate.

-- SECTION 5: WINDOW FUNCTION
-- How does incident volume change month over month?

WITH monthly AS (
    SELECT DATE_FORMAT(opened_at, '%Y-%m') AS ym, COUNT(*) AS incidents
    FROM incident
    GROUP BY ym
)
SELECT ym,
       incidents,
       LAG(incidents) OVER (ORDER BY ym) AS prev_month,
       incidents - LAG(incidents) OVER (ORDER BY ym) AS change_in_incidents,
       ROUND((incidents - LAG(incidents) OVER (ORDER BY ym)) * 100
             / LAG(incidents) OVER (ORDER BY ym), 1) AS pct_change
FROM monthly;

-- FINDING: 1. 98% of incidents (24,437 of 24,918) were opened in just three months, Mar-May 2016.
--          2. From Jun 2016 onward volume drops to under 100 a month, so month-over-month % changes are not meaningful.