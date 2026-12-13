-- Uppgift 2 - Datadrivna beslut

-- 2a. Window functions
-- Vilken studieform har högst beviljandegrad
-- inom respektive utbildningsområde?

-- Motivering:
-- Analysen hjälper The Skool att jämföra distans
-- och bunden undervisning inför framtida ansökningar.

WITH studieform_statistik AS (
    SELECT
        "Utbildningsområde",
        "Studieform",
        COUNT(*) AS antal_ansokningar,
        COUNT(*) FILTER (
            WHERE "Beslut" = 'Beviljad'
        ) AS antal_beviljade,
        ROUND(
            100.0 * COUNT(*) FILTER (
                WHERE "Beslut" = 'Beviljad'
            ) / COUNT(*), 2
        ) AS beviljandegrad
    FROM applications
    GROUP BY "Utbildningsområde", "Studieform"
)

SELECT
    *,
    RANK() OVER (
        PARTITION BY "Utbildningsområde"
        ORDER BY beviljandegrad DESC
    ) AS ranking
FROM studieform_statistik
ORDER BY "Utbildningsområde", ranking;


-- 2b. Set operations (EXCEPT)
-- Vilka utbildningsnamn inom Data/IT har fått avslag
-- men inte blivit beviljade under 2025?

-- Motivering:
-- Analysen hjälper The Skool att identifiera
-- utbildningar som behöver undersökas närmare
-- inför framtida ansökningar.

SELECT
    LOWER(TRIM("Utbildningsnamn")) AS utbildningsnamn
FROM applications
WHERE "Utbildningsområde" = 'Data/IT'
    AND "Beslut" = 'Avslag'

EXCEPT

SELECT
    LOWER(TRIM("Utbildningsnamn")) AS utbildningsnamn
FROM applications
WHERE "Utbildningsområde" = 'Data/IT'
    AND "Beslut" = 'Beviljad'

ORDER BY utbildningsnamn;


-- 2c. Regex functions
-- Hur hög är beviljandegraden för AI-relaterade
-- utbildningar jämfört med övriga Data/IT?

-- Motivering:
-- Analysen hjälper The Skool att undersöka
-- om AI-inriktade utbildningar är ett
-- strategiskt intressant utbildningsalternativ.

SELECT
    CASE
        WHEN regexp_matches(
            "Utbildningsnamn", '\bAI\b', 'i'
        ) THEN 'AI-relaterad'
        ELSE 'Övriga Data/IT'
    END AS utbildningskategori,

    COUNT(*) AS antal_ansokningar,

    COUNT(*) FILTER (
        WHERE "Beslut" = 'Beviljad'
    ) AS antal_beviljade,

    COUNT(*) FILTER (
        WHERE "Beslut" = 'Avslag'
    ) AS antal_avslag,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE "Beslut" = 'Beviljad'
        ) / COUNT(*), 2
    ) AS beviljandegrad

FROM applications
WHERE "Utbildningsområde" = 'Data/IT'
GROUP BY utbildningskategori
ORDER BY beviljandegrad DESC;