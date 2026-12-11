-- Q12. Do customers acquired in each year keep spending in later years? (cohort view)
WITH first_purchase AS (
    SELECT CustomerId, STRFTIME('%Y', MIN(InvoiceDate)) AS cohort_year
    FROM Invoice
    GROUP BY CustomerId
)
SELECT f.cohort_year,
       COUNT(DISTINCT f.CustomerId)                                                       AS cohort_size,
       ROUND(SUM(CASE WHEN STRFTIME('%Y', i.InvoiceDate) = '2021' THEN i.Total END), 2) AS rev_2021,
       ROUND(SUM(CASE WHEN STRFTIME('%Y', i.InvoiceDate) = '2022' THEN i.Total END), 2) AS rev_2022,
       ROUND(SUM(CASE WHEN STRFTIME('%Y', i.InvoiceDate) = '2023' THEN i.Total END), 2) AS rev_2023,
       ROUND(SUM(CASE WHEN STRFTIME('%Y', i.InvoiceDate) = '2024' THEN i.Total END), 2) AS rev_2024,
       ROUND(SUM(CASE WHEN STRFTIME('%Y', i.InvoiceDate) = '2025' THEN i.Total END), 2) AS rev_2025
FROM first_purchase f
JOIN Invoice i ON i.CustomerId = f.CustomerId
GROUP BY f.cohort_year
ORDER BY f.cohort_year;
