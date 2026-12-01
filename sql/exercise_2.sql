-- Question 1 (set operation): Which providers applied for Data/IT programmes
-- but did not get a single one approved?

-- The Skool competes with other providers for the same government funding.
-- Knowing how many providers fail completely shows how hard the competition is
-- within Data/IT, and which providers are likely to apply again next year.

-- EXCEPT: providers who applied minus providers with at least one approval.
-- A provider is an administrative unit, so one company can appear several
-- times.

SELECT "Utbildningsanordnare administrativ enhet" AS provider
FROM myh_2025
WHERE Utbildningsområde = 'Data/IT'
EXCEPT
SELECT "Utbildningsanordnare administrativ enhet"
FROM myh_2025
WHERE Utbildningsområde = 'Data/IT' AND Beslut = 'Beviljad'
ORDER BY provider;

-- Compared with the total amount of providers applying for Data/IT programs:

SELECT COUNT(DISTINCT "Utbildningsanordnare administrativ enhet") AS total_providers
FROM myh_2025
WHERE Utbildningsområde = 'Data/IT';

-- Result: 49 of 68 providers (about 7 of 10) got nothing approved within Data/IT.

-- Question 2 (regex): What is the approval rate for AI-related Data/IT programmes?

-- AI is a strong trend and many providers apply for AI programmes. Before
-- investing time in an AI application, The Skool should know how often such
-- applications are actually approved.

-- Regex: a program is AI-related if the name contains AI, machine learning
-- or maskininlärning. \bAI\b = AI as a separate word, so 'ai' inside words
-- are not matched. 'i' = case-insensitive.

SELECT
  CASE
    WHEN regexp_matches(Utbildningsnamn, '\bAI\b|machine learning|maskininlärning', 'i') THEN 'AI'
    ELSE 'Other'
  END AS theme,
  COUNT(*) AS applications,
  COUNT(*) FILTER(WHERE Beslut = 'Beviljad') AS approved,
  ROUND(approved / applications * 100, 1) AS approval_rate
FROM myh_2025
WHERE Utbildningsområde = 'Data/IT'
GROUP BY theme;

-- Result: 1 of 31 AI programmes approved (3.2 %), compared to 30 of 189 (15.9 %)
-- for other Data/IT programmes.

-- Question 3 (window function): Who is the leading provider within each education area?

-- Knowing the strongest competitor in each area
-- shows where competition is hardest, and which providers The Skool can learn from.

-- Inner query: approved applications per provider and education area (GROUP BY).
-- rank() OVER (PARTITION BY education_area ...) ranks the providers within each
-- area, restarting at 1 for every area. Window functions cannot be used in WHERE,
-- so the ranking is filtered in the outer query.
-- rank() gives tied providers the same place; row_number() would pick one at random.

SELECT
  provider,
  education_area,
  approved_applications
FROM (
  SELECT
    "Utbildningsanordnare administrativ enhet" AS provider,
    Utbildningsområde AS education_area,
    COUNT(*) AS approved_applications,
    rank() OVER (PARTITION BY education_area ORDER BY approved_applications DESC) AS provider_rank
  FROM myh_2025
  WHERE Beslut = 'Beviljad'
  GROUP BY provider, education_area
)
WHERE provider_rank = 1
ORDER BY approved_applications DESC;

-- Result: Nackademin leads Data/IT (7) and Samhällsbyggnad (6).
-- TUC Sweden leads three areas. Several areas have shared first places.