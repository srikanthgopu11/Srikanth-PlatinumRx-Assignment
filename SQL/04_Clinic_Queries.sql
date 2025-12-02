-- 1. Find the revenue we got from each sales channel in a given year (e.g., 2021)
SELECT 
    sales_channel, 
    SUM(amount) as total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

-- 2. Find top 10 most valuable customers for a given year (e.g., 2021)
SELECT 
    c.name, 
    SUM(cs.amount) as total_spend
FROM clinic_sales cs
JOIN customer c ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY c.uid, c.name
ORDER BY total_spend DESC
LIMIT 10;

-- 3. Find month wise revenue, expense, profit, status for a given year (e.g., 2021)
WITH MonthlyRevenue AS (
    SELECT MONTH(datetime) as mth, SUM(amount) as rev
    FROM clinic_sales WHERE YEAR(datetime) = 2021 GROUP BY MONTH(datetime)
),
MonthlyExpense AS (
    SELECT MONTH(datetime) as mth, SUM(amount) as exp
    FROM expenses WHERE YEAR(datetime) = 2021 GROUP BY MONTH(datetime)
)
SELECT 
    r.mth,
    COALESCE(r.rev, 0) as revenue,
    COALESCE(e.exp, 0) as expenses,
    (COALESCE(r.rev, 0) - COALESCE(e.exp, 0)) as profit,
    CASE 
        WHEN (COALESCE(r.rev, 0) - COALESCE(e.exp, 0)) > 0 THEN 'Profitable'
        ELSE 'Not-Profitable'
    END as status
FROM MonthlyRevenue r
LEFT JOIN MonthlyExpense e ON r.mth = e.mth;

-- 4. For each city find the most profitable clinic for a given month (e.g., September)
WITH ClinicProfits AS (
    SELECT 
        c.city,
        c.clinic_name,
        SUM(cs.amount) as revenue
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    WHERE MONTH(cs.datetime) = 9 AND YEAR(cs.datetime) = 2021
    GROUP BY c.city, c.clinic_name
),
RankedClinics AS (
    SELECT 
        city, clinic_name, revenue,
        RANK() OVER(PARTITION BY city ORDER BY revenue DESC) as rn
    FROM ClinicProfits
)
SELECT city, clinic_name, revenue 
FROM RankedClinics 
WHERE rn = 1;

-- 5. For each state find the second least profitable clinic for a given month (e.g., September)
WITH ClinicProfits AS (
    SELECT 
        c.state,
        c.clinic_name,
        SUM(cs.amount) as revenue
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    WHERE MONTH(cs.datetime) = 9 AND YEAR(cs.datetime) = 2021
    GROUP BY c.state, c.clinic_name
),
RankedClinics AS (
    SELECT 
        state, clinic_name, revenue,
        DENSE_RANK() OVER(PARTITION BY state ORDER BY revenue ASC) as rn
    FROM ClinicProfits
)
SELECT state, clinic_name, revenue 
FROM RankedClinics 
WHERE rn = 2;