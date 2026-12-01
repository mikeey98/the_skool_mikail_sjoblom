-- Question 1 (set operation): Which providers applied for Data/IT programmes
-- but did not get a single one approved?

SELECT "Utbildningsanordnare administrativ enhet" AS Provider FROM myh_2025
WHERE Utbildningsområde = 'Data/IT'
EXCEPT
SELECT "Utbildningsanordnare administrativ enhet" FROM myh_2025
WHERE Utbildningsområde = 'Data/IT' AND Beslut = 'Beviljad'
ORDER BY Provider;

-- Compared with the total amount of providers applying for Data/IT programs:

SELECT COUNT(DISTINCT "Utbildningsanordnare administrativ enhet") AS total_providers FROM myh_2025
WHERE Utbildningsområde = 'Data/IT';