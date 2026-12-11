-- Q13. How much of the catalogue has never sold, by genre?
SELECT g.Name                                                     AS genre,
       COUNT(t.TrackId)                                           AS tracks_in_catalogue,
       SUM(CASE WHEN il.TrackId IS NULL THEN 1 ELSE 0 END)        AS tracks_never_sold,
       ROUND(100.0 * SUM(CASE WHEN il.TrackId IS NULL THEN 1 ELSE 0 END) / COUNT(t.TrackId), 1) AS never_sold_pct
FROM Track t
JOIN Genre g ON g.GenreId = t.GenreId
LEFT JOIN (SELECT DISTINCT TrackId FROM InvoiceLine) il ON il.TrackId = t.TrackId
GROUP BY g.GenreId
HAVING COUNT(t.TrackId) >= 20
ORDER BY tracks_never_sold DESC;
