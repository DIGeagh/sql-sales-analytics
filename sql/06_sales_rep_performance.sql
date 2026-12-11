-- Q6. How do the sales support reps compare on customers and revenue managed?
SELECT e.FirstName || ' ' || e.LastName                                  AS sales_rep,
       DATE(e.HireDate)                                                  AS hire_date,
       COUNT(DISTINCT c.CustomerId)                                      AS customers,
       COUNT(i.InvoiceId)                                                AS invoices,
       ROUND(SUM(i.Total), 2)                                            AS revenue,
       ROUND(SUM(i.Total) / COUNT(DISTINCT c.CustomerId), 2)             AS revenue_per_customer,
       ROUND(100.0 * SUM(i.Total) / (SELECT SUM(Total) FROM Invoice), 1) AS revenue_share_pct
FROM Employee e
JOIN Customer c ON c.SupportRepId = e.EmployeeId
JOIN Invoice  i ON i.CustomerId   = c.CustomerId
GROUP BY e.EmployeeId
ORDER BY revenue DESC;
