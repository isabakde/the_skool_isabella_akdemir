-- Uppgift 1 - Grundläggande EDA

-- 1a. Antal ansökningar per utbildningsområde
SELECT
    "Utbildningsområde",
    COUNT(*) AS antal_ansokningar
FROM applications
GROUP BY "Utbildningsområde"
ORDER BY antal_ansokningar DESC;