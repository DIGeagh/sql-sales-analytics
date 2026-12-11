-- Q14. How concentrated is revenue? What share comes from the top 20% of customers?
WITH spend AS (
    SELECT CustomerId, SUM(Total) AS lifetime_value
    FROM Invoice
    GROUP BY CustomerId
),
ranked AS (
    SELECT lifetime_value,
           NTILE(5) OVER (ORDER BY lifetime_value DESC) AS quintile
    FROM spend
)
SELECT quintile                                                       AS customer_quintile,
       COUNT(*)                                                       AS customers,
       ROUND(SUM(lifetime_value), 2)                                  AS revenue,
       ROUND(100.0 * SUM(lifetime_value) / (SELECT SUM(Total) FROM Invoice), 1) AS revenue_share_pct,
       ROUND(MIN(lifetime_value), 2)                                  AS min_customer_value,
       ROUND(MAX(lifetime_value), 2)                                  AS max_customer_value
FROM ranked
GROUP BY quintile
ORDER BY quintile;
