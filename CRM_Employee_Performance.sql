-- employees' leads status 
SELECT
    lead_of,
    status,
    COUNT(*) AS total_leads
FROM crm_analytics.travel_crm_import_ready
GROUP BY lead_of, status
ORDER BY lead_of, status;


-- employee overall leads and status using coalesce 
SELECT
    COALESCE(NULLIF(TRIM(lead_of), ''), 'Blank Employee') AS employee,
    status,
    COUNT(*) AS total_leads
FROM crm_analytics.travel_crm_import_ready
WHERE LOWER(TRIM(status)) = 'confirmed'
GROUP BY employee, status
ORDER BY total_leads DESC;


-- employee leads status using trim and case
SELECT
    CASE
        WHEN TRIM(lead_of) = ''
          OR TRIM(lead_of) = '-'
          OR lead_of IS NULL
        THEN 'Unknown Employee'
        ELSE TRIM(lead_of)
    END AS employee,
    status,
    COUNT(*) AS total_leads
FROM crm_analytics.travel_crm_import_ready
GROUP BY employee, status;