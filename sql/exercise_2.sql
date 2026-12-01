-- Question 1 (set operation): Which providers applied for Data/IT programmes
-- but did not get a single one approved?

-- The Skool competes with other providers for the same government funding.
-- Knowing how many providers fail completely shows how hard the competition is
-- within Data/IT, and which providers are likely to apply again next year.

SELECT "Utbildningsanordnare administrativ enhet" AS provider FROM myh_2025
WHERE Utbildningsområde = 'Data/IT'
EXCEPT
SELECT "Utbildningsanordnare administrativ enhet" FROM myh_2025
WHERE Utbildningsområde = 'Data/IT' AND Beslut = 'Beviljad'
ORDER BY provider;

-- Compared with the total amount of providers applying for Data/IT programs:

SELECT COUNT(DISTINCT "Utbildningsanordnare administrativ enhet") AS total_providers FROM myh_2025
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
    WHEN regexp_matches(Utbildningsnamn,'\bAI\b|machine learning|maskininlärning', 'i') THEN 'AI'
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