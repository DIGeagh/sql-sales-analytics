-- Q4. Which countries generate the most revenue, and how valuable is each customer there?
SELECT c.Country                                              AS country,
       COUNT(DISTINCT c.CustomerId)                           AS customers,
       ROUND(SUM(i.Total), 2)                                 AS revenue,
       ROUND(SUM(i.Total) / COUNT(DISTINCT c.CustomerId), 2)  AS revenue_per_customer,
       ROUND(100.0 * SUM(i.Total) / (SELECT SUM(Total) FROM Invoice), 1) AS revenue_share_pct
FROM Customer c
JOIN Invoice  i ON i.CustomerId = c.CustomerId
GROUP BY c.Country
ORDER BY revenue DESC;
