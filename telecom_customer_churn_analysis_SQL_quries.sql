-- 1. Overall churn rate and revenue lost
SELECT
  COUNT(*) AS total_customers,
  COUNT(*) FILTER (WHERE churn = 'Yes') AS "churned customers",
  ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 2) AS "churn rate",
  ROUND((SUM(monthlycharges) FILTER (WHERE churn = 'Yes'))::numeric, 2) AS "monthly revenue lost"
FROM telco_churn;

-- Churn by contract type
SELECT contract,
  COUNT(*) AS customers,
  ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 2) AS "churn rate"
FROM telco_churn
GROUP BY contract
ORDER BY "churn rate" DESC;

-- Churn by tenure band
SELECT
  CASE
    WHEN tenure <= 12 THEN '0-12 months'
    WHEN tenure <= 24 THEN '13-24 months'
    WHEN tenure <= 48 THEN '25-48 months'
    ELSE '49-72 months'
  END AS "tenure band",
  COUNT(*) AS customers,
  ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 2) AS "churn rate"
FROM telco_churn
GROUP BY "tenure band"
ORDER BY MIN(tenure);

-- Churn by internet service type, with average bill
SELECT internetservice,
  COUNT(*) AS customers,
  ROUND(AVG(monthlycharges)::numeric, 2) AS "avg monthly charge",
  ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 2) AS "churn rate"
FROM telco_churn
GROUP BY internetservice
ORDER BY "churn rate" DESC;

-- Churn by payment method and paperless billing
SELECT paymentmethod, paperlessbilling,
  COUNT(*) AS customers,
  ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 2) AS "churn rate"
FROM telco_churn
GROUP BY paymentmethod, paperlessbilling
ORDER BY churn_rate DESC;

-- Which add-on services reduce churn?
SELECT a.addon, a.status,
  COUNT(*) AS customers,
  ROUND(100.0 * COUNT(*) FILTER (WHERE t.churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn t
CROSS JOIN LATERAL (VALUES
  ('MultipleLines', t.multiplelines),
  ('OnlineSecurity', t.onlinesecurity),
  ('OnlineBackup', t.onlinebackup),
  ('DeviceProtection', t.deviceprotection),
  ('TechSupport', t.techsupport),
  ('StreamingTV', t.streamingtv),
  ('StreamingMovies', t.streamingmovies)
) AS a(addon, status)
WHERE a.status IN ('Yes', 'No')
GROUP BY a.addon, a.status
ORDER BY a.addon, a.status;

-- Churn by number of add-on services
SELECT
  (CASE WHEN multiplelines = 'Yes' THEN 1 ELSE 0 END
 + CASE WHEN onlinesecurity = 'Yes' THEN 1 ELSE 0 END
 + CASE WHEN onlinebackup = 'Yes' THEN 1 ELSE 0 END
 + CASE WHEN deviceprotection = 'Yes' THEN 1 ELSE 0 END
 + CASE WHEN techsupport = 'Yes' THEN 1 ELSE 0 END
 + CASE WHEN streamingtv = 'Yes' THEN 1 ELSE 0 END
 + CASE WHEN streamingmovies = 'Yes' THEN 1 ELSE 0 END) AS total_addons,
  COUNT(*) AS customers,
  ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY total_addons
ORDER BY total_addons;

-- Churn by customer profile (senior citizen, partner, dependents)
SELECT seniorcitizen, partner, dependents,
  COUNT(*) AS customers,
  ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY seniorcitizen, partner, dependents
HAVING COUNT(*) >= 30
ORDER BY churn_rate_pct DESC;

-- The riskiest segments (combining the main drivers)
SELECT contract, internetservice, techsupport,
  COUNT(*) AS customers,
  ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 2) AS churn_rate_pct,
  ROUND((SUM(monthlycharges) FILTER (WHERE churn = 'Yes'))::numeric, 2) AS monthly_revenue_lost
FROM telco_churn
WHERE internetservice <> 'No'
GROUP BY contract, internetservice, techsupport
HAVING COUNT(*) >= 30
ORDER BY churn_rate_pct DESC
LIMIT 10;

-- Current customers at high risk (retention target list)
SELECT customerid, tenure, contract, internetservice, paymentmethod, monthlycharges,
  ( (contract = 'Month-to-month')::int
  + (tenure <= 12)::int
  + (internetservice = 'Fiber optic')::int
  + (techsupport = 'No')::int
  + (paymentmethod = 'Electronic check')::int ) AS risk_score
FROM telco_churn
WHERE churn = 'No'
ORDER BY risk_score DESC, monthlycharges DESC
LIMIT 50;









