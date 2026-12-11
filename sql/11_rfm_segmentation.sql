-- Q11. Segment customers by Recency, Frequency and Monetary value (RFM).
-- Scores run 1 (worst) to 4 (best) using quartiles.
WITH base AS (
    SELECT c.CustomerId,
           c.FirstName || ' ' || c.LastName                                        AS customer,
           c.Country,
           JULIANDAY((SELECT MAX(InvoiceDate) FROM Invoice)) - JULIANDAY(MAX(i.InvoiceDate)) AS recency_days,
           COUNT(i.InvoiceId)                                                      AS frequency,
           SUM(i.Total)                                                            AS monetary
    FROM Customer c
    JOIN Invoice  i ON i.CustomerId = c.CustomerId
    GROUP BY c.CustomerId
),
scored AS (
    SELECT *,
           NTILE(4) OVER (ORDER BY recency_days DESC) AS r_score,
           NTILE(4) OVER (ORDER BY frequency)         AS f_score,
           NTILE(4) OVER (ORDER BY monetary)          AS m_score
    FROM base
)
SELECT CASE
           WHEN r_score >= 3 AND m_score >= 3 THEN 'Champions'
           WHEN r_score >= 3 AND m_score <  3 THEN 'Recent, lower spend'
           WHEN r_score <  3 AND m_score >= 3 THEN 'High value, at risk'
           ELSE 'Lapsing, lower spend'
       END                              AS segment,
       COUNT(*)                         AS customers,
       ROUND(AVG(recency_days), 0)      AS avg_recency_days,
       ROUND(AVG(frequency), 1)         AS avg_invoices,
       ROUND(AVG(monetary), 2)          AS avg_spend,
       ROUND(SUM(monetary), 2)          AS segment_revenue
FROM scored
GROUP BY segment
ORDER BY segment_revenue DESC;
