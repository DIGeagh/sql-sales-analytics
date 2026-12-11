-- Q3. What does the monthly revenue trend look like once short-term noise is smoothed out?
WITH monthly AS (
    SELECT STRFTIME('%Y-%m', InvoiceDate) AS month,
           ROUND(SUM(Total), 2)           AS revenue
    FROM Invoice
    GROUP BY month
)
SELECT month,
       revenue,
       ROUND(AVG(revenue) OVER (ORDER BY month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS moving_avg_3m,
       ROUND(SUM(revenue) OVER (ORDER BY month), 2)                                           AS running_total
FROM monthly
ORDER BY month;
