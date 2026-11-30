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

