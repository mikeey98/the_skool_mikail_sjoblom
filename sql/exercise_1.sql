-- A)

SELECT
  Utbildningsområde,
  COUNT(*) AS number_of_applications
FROM myh_2025
GROUP BY Utbildningsområde
ORDER BY number_of_applications DESC;

-- B)

SELECT
  Utbildningsområde,
  COUNT(*) AS number_of_applications
FROM myh_2025
WHERE Beslut = 'Beviljad'
GROUP BY Utbildningsområde
ORDER BY number_of_applications DESC;

-- C)

SELECT
  Utbildningsområde,
  COUNT(*) AS number_of_applications
FROM myh_2025
WHERE Beslut = 'Avslag'
GROUP BY Utbildningsområde
ORDER BY number_of_applications DESC;

-- D)

SELECT
  Utbildningsnamn,
  COUNT(*) AS approved_applications
FROM myh_2025
WHERE Beslut = 'Beviljad' AND Utbildningsområde = 'Data/IT'
GROUP BY Utbildningsnamn
ORDER BY approved_applications DESC;

-- E)

SELECT
  Utbildningsnamn,
  COUNT(*) AS rejected_applications
FROM myh_2025
WHERE Beslut = 'Avslag' AND Utbildningsområde = 'Data/IT'
GROUP BY Utbildningsnamn
ORDER BY rejected_applications DESC;

-- F)

SELECT
  "Utbildningsanordnare administrativ enhet" AS provider,
  Utbildningsnamn,
  COUNT(*) AS approved_applications
FROM myh_2025
WHERE Beslut = 'Beviljad' AND Utbildningsområde = 'Data/IT'
GROUP BY provider, Utbildningsnamn
ORDER BY approved_applications DESC;

-- G)
-- Flera kommuner is excluded: it is not a county but 103 programmes
-- running in several municipalities.
SELECT
  Län,
  COUNT(*) AS approved_applications
FROM myh_2025
WHERE Beslut = 'Beviljad' AND Län != 'Flera kommuner'
GROUP BY Län
ORDER BY approved_applications DESC
LIMIT 5;

-- H)

SELECT
  Utbildningsområde,
  COUNT(*) AS total,
  COUNT(*) FILTER(WHERE Studieform = 'Bunden') AS on_site,
  COUNT(*) FILTER(WHERE Studieform = 'Distans') AS remote,
  ROUND(on_site / total * 100, 2) AS percent_on_site,
  ROUND(remote / total * 100, 2) AS percent_remote
FROM myh_2025
GROUP BY Utbildningsområde
ORDER BY percent_remote DESC;

-- I)

SELECT
COUNT(*) AS AI_programs
FROM myh_2025
WHERE Utbildningsnamn LIKE '%AI%';

-- Check, list the matching program names:

SELECT DISTINCT Utbildningsnamn
FROM myh_2025
WHERE Utbildningsnamn LIKE '%AI%'
ORDER BY Utbildningsnamn;