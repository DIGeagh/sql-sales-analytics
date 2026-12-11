-- Q8. Which 10 artists earn the most?
SELECT ar.Name                                      AS artist,
       COUNT(DISTINCT al.AlbumId)                   AS albums_sold_from,
       SUM(il.Quantity)                             AS tracks_sold,
       ROUND(SUM(il.UnitPrice * il.Quantity), 2)    AS revenue
FROM InvoiceLine il
JOIN Track  t  ON t.TrackId   = il.TrackId
JOIN Album  al ON al.AlbumId  = t.AlbumId
JOIN Artist ar ON ar.ArtistId = al.ArtistId
GROUP BY ar.ArtistId
ORDER BY revenue DESC
LIMIT 10;
