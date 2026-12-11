-- Q5. Who are the 10 most valuable customers, and who looks after them?
SELECT RANK() OVER (ORDER BY SUM(i.Total) DESC)       AS rank,
       c.FirstName || ' ' || c.LastName                AS customer,
       c.Country                                       AS country,
       COUNT(i.InvoiceId)                              AS invoices,
       ROUND(SUM(i.Total), 2)                          AS lifetime_value,
       e.FirstName || ' ' || e.LastName                AS support_rep
FROM Customer c
JOIN Invoice  i ON i.CustomerId = c.CustomerId
LEFT JOIN Employee e ON e.EmployeeId = c.SupportRepId
GROUP BY c.CustomerId
ORDER BY lifetime_value DESC
LIMIT 10;
