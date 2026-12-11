-- Q7. Which genres drive revenue?
SELECT g.Name                                                         AS genre,
       SUM(il.Quantity)                                               AS tracks_sold,
       ROUND(SUM(il.UnitPrice * il.Quantity), 2)                      AS revenue,
       ROUND(100.0 * SUM(il.UnitPrice * il.Quantity)
             / (SELECT SUM(UnitPrice * Quantity) FROM InvoiceLine), 1) AS revenue_share_pct,
       ROUND(100.0 * SUM(SUM(il.UnitPrice * il.Quantity)) OVER (ORDER BY SUM(il.UnitPrice * il.Quantity) DESC, g.Name ROWS UNBOUNDED PRECEDING)
             / (SELECT SUM(UnitPrice * Quantity) FROM InvoiceLine), 1) AS cumulative_share_pct
FROM InvoiceLine il
JOIN Track t ON t.TrackId = il.TrackId
JOIN Genre g ON g.GenreId = t.GenreId
GROUP BY g.GenreId
ORDER BY revenue DESC, genre;
