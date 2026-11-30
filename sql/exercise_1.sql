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