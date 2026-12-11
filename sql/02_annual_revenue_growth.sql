-- Q2. How has revenue changed year on year?
WITH yearly AS (
    SELECT STRFTIME('%Y', InvoiceDate) AS year,
           COUNT(*)                    AS invoices,
           ROUND(SUM(Total), 2)        AS revenue
    FROM Invoice
    GROUP BY year
)
SELECT year,
       invoices,
       revenue,
       LAG(revenue) OVER (ORDER BY year)                                   AS prior_year_revenue,
       ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY year))
             / LAG(revenue) OVER (ORDER BY year), 1)                        AS yoy_growth_pct
FROM yearly
ORDER BY year;
