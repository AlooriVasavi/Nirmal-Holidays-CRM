-- ==========================================
-- NIRMAL HOLIDAYS - CRM DATA ANALYSIS
-- SQL Analysis Queries
-- ==========================================

-- 1. Customer Travel Advance Booking Analysis

-- 2. Negative Advance Booking Days Analysis

-- 3. CRM Missing Date Analysis

USE crm_analytics;

-- 1. Total CRM Leads
SELECT COUNT(*) AS total_leads
FROM travel_crm_import_ready;

-- 2. Lead Status Analysis
SELECT
    status,
    COUNT(*) AS total_leads
FROM travel_crm_import_ready
GROUP BY status
ORDER BY total_leads DESC;

-- 3. Destination Analysis
SELECT
    destination,
    COUNT(*) AS total_leads
FROM travel_crm_import_ready
GROUP BY destination
ORDER BY total_leads DESC
LIMIT 10;

-- 4. Sales Representative Performance
SELECT
    lead_of,
    COUNT(*) AS total_leads
FROM travel_crm_import_ready
GROUP BY lead_of
ORDER BY total_leads DESC;

-- 5. Monthly Lead Trends
SELECT
    DATE_FORMAT(date_added, '%Y-%m') AS lead_month,
    COUNT(*) AS total_leads
FROM travel_crm_import_ready
GROUP BY lead_month
ORDER BY lead_month;-- 