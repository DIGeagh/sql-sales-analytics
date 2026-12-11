-- Q10. How often do customers come back, and how long between purchases?
WITH gaps AS (
    SELECT CustomerId,
           JULIANDAY(InvoiceDate)
             - JULIANDAY(LAG(InvoiceDate) OVER (PARTITION BY CustomerId ORDER BY InvoiceDate)) AS days_since_previous
    FROM Invoice
)
SELECT COUNT(DISTINCT CustomerId)                         AS customers,
       ROUND(COUNT(*) * 1.0 / COUNT(DISTINCT CustomerId), 1) AS avg_invoices_per_customer,
       ROUND(AVG(days_since_previous), 0)                 AS avg_days_between_purchases,
       MIN(days_since_previous)                           AS min_gap_days,
       MAX(days_since_previous)                           AS max_gap_days
FROM gaps;
