-- Lead Booking Advance Time Analysis
SELECT 
    s_no,
    destination,
    DATEDIFF(from_date, date_added) AS days_in_advance
FROM crm_analytics.travel_crm_import_ready
WHERE from_date IS NOT NULL AND date_added IS NOT NULL
ORDER BY days_in_advance DESC;


-- confirmed pax, leads out of total leads
SELECT
    DATE_FORMAT(date_added, '%Y-%m') AS inquiry_month,
    COUNT(s_no) AS total_leads,

    SUM(status = 'Confirmed') AS confirmed_leads,

    SUM(
        CASE
            WHEN LOWER(TRIM(status)) = 'confirmed'
            THEN COALESCE(pax, 0)
            ELSE 0
        END
    ) AS confirmed_pax

FROM travel_crm_import_ready
GROUP BY inquiry_month WITH ROLLUP
ORDER BY inquiry_month DESC;