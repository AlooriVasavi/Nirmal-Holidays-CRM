
-- Confirmed leads analysis
SELECT 
    COUNT(s_no) AS total_leads,
    SUM(pax) AS total_travelers,
    SUM(rooms) AS total_rooms_requested,
    ROUND(AVG(pax), 1) AS avg_group_size
FROM crm_analytics.travel_crm_import_ready
where status = 'Confirmed';


-- Total leads and pax based on Desination
SELECT 
    destination,
    COUNT(s_no) AS total_leads,
    SUM(pax) AS total_pax
FROM crm_analytics.travel_crm_import_ready
GROUP BY destination
ORDER BY total_leads DESC;

-- Type of leads based on Dom/Int
SELECT 
    lead_type,
    domestic_international,
    COUNT(s_no) AS lead_count
FROM crm_analytics.travel_crm_import_ready
GROUP BY lead_type, domestic_international;