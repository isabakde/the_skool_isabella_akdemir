-- Uppgift 1 - Grundläggande EDA

-- 1a. Antal ansökningar per utbildningsområde

SELECT
    "Utbildningsområde",
    COUNT(*) AS antal_ansokningar
FROM applications
GROUP BY "Utbildningsområde"
ORDER BY antal_ansokningar DESC;


-- 1b. Antal beviljade ansökningar per utbildningsområde

SELECT
    "Utbildningsområde",
    COUNT(*) AS antal_beviljade
FROM applications
WHERE "Beslut" = 'Beviljad'
GROUP BY "Utbildningsområde"
ORDER BY antal_beviljade DESC;


-- 1c. Antal avslagna ansökningar per utbildningsområde

SELECT
    "Utbildningsområde",
    COUNT(*) AS antal_avslag
FROM applications
WHERE "Beslut" = 'Avslag'
GROUP BY "Utbildningsområde"
ORDER BY antal_avslag DESC;


-- 1d. Antal beviljade ansökningar per utbildningsnamn inom Data/IT

SELECT
    "Utbildningsnamn",
    COUNT(*) AS antal_beviljade
FROM applications
WHERE "Beslut" = 'Beviljad'
    AND "Utbildningsområde" = 'Data/IT'
GROUP BY "Utbildningsnamn"
ORDER BY antal_beviljade DESC;


-- 1e. Antal avslagna ansökningar per utbildningsnamn inom Data/IT

SELECT
    "Utbildningsnamn",
    COUNT(*) AS antal_avslag
FROM applications
WHERE "Beslut" = 'Avslag'
    AND "Utbildningsområde" = 'Data/IT'
GROUP BY "Utbildningsnamn"
ORDER BY antal_avslag DESC;


-- 1f. Antal beviljade ansökningar per utbildningsanordnare
-- och utbildningsnamn inom Data/IT

SELECT
    "Utbildningsanordnare administrativ enhet",
    "Utbildningsnamn",
    COUNT(*) AS antal_beviljade
FROM applications
WHERE "Beslut" = 'Beviljad'
    AND "Utbildningsområde" = 'Data/IT'
GROUP BY
    "Utbildningsanordnare administrativ enhet",
    "Utbildningsnamn"
ORDER BY antal_beviljade DESC;


-- 1g. Topp 5 län efter antal beviljade ansökningar

SELECT
    "Län",
    COUNT(*) AS antal_beviljade
FROM applications
WHERE "Beslut" = 'Beviljad'
    AND "Län" != 'Flera kommuner'
GROUP BY "Län"
ORDER BY antal_beviljade DESC
LIMIT 5;


-- 1h. Andel distans och bundna utbildningar
-- inom respektive utbildningsområde

SELECT
    "Utbildningsområde",
    COUNT(*) AS antal_ansokningar,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE "Studieform" = 'Distans'
        ) / COUNT(*), 2
    ) AS andel_distans,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE "Studieform" = 'Bunden'
        ) / COUNT(*), 2
    ) AS andel_bunden
FROM applications
GROUP BY "Utbildningsområde"
ORDER BY andel_distans DESC;


-- 1i. Antal utbildningar som innehåller ordet AI

SELECT
    COUNT(*) AS antal_ai_utbildningar
FROM applications
WHERE regexp_matches(
    "Utbildningsnamn",
    '\bAI\b',
    'i'
);