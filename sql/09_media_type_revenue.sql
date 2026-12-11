-- Q9. How does revenue split between audio and video formats?
SELECT m.Name                                                          AS media_type,
       SUM(il.Quantity)                                                AS units_sold,
       ROUND(AVG(il.UnitPrice), 2)                                     AS avg_price,
       ROUND(SUM(il.UnitPrice * il.Quantity), 2)                       AS revenue,
       ROUND(100.0 * SUM(il.UnitPrice * il.Quantity)
             / (SELECT SUM(UnitPrice * Quantity) FROM InvoiceLine), 1) AS revenue_share_pct
FROM InvoiceLine il
JOIN Track     t ON t.TrackId     = il.TrackId
JOIN MediaType m ON m.MediaTypeId = t.MediaTypeId
GROUP BY m.MediaTypeId
ORDER BY revenue DESC;
