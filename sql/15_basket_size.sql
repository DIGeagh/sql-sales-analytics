-- Q15. How does basket size (tracks per invoice) relate to revenue?
WITH baskets AS (
    SELECT i.InvoiceId, i.Total, SUM(il.Quantity) AS tracks
    FROM Invoice i
    JOIN InvoiceLine il ON il.InvoiceId = i.InvoiceId
    GROUP BY i.InvoiceId
)
SELECT CASE
           WHEN tracks = 1  THEN '1 track'
           WHEN tracks <= 3 THEN '2-3 tracks'
           WHEN tracks <= 6 THEN '4-6 tracks'
           WHEN tracks <= 9 THEN '7-9 tracks'
           ELSE '10+ tracks'
       END                                                         AS basket_size,
       COUNT(*)                                                    AS invoices,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM Invoice), 1) AS invoice_share_pct,
       ROUND(SUM(Total), 2)                                        AS revenue,
       ROUND(100.0 * SUM(Total) / (SELECT SUM(Total) FROM Invoice), 1) AS revenue_share_pct,
       ROUND(AVG(Total), 2)                                        AS avg_invoice_value
FROM baskets
GROUP BY basket_size
ORDER BY MIN(tracks);
