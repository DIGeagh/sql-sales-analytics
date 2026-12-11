-- Q1. What are the headline numbers for the business?
SELECT
    COUNT(DISTINCT i.InvoiceId)                                   AS invoices,
    COUNT(DISTINCT i.CustomerId)                                  AS customers,
    COUNT(DISTINCT i.BillingCountry)                              AS countries,
    ROUND(SUM(i.Total), 2)                                        AS total_revenue,
    ROUND(AVG(i.Total), 2)                                        AS avg_invoice_value,
    ROUND((SELECT SUM(Quantity) FROM InvoiceLine) * 1.0
          / COUNT(DISTINCT i.InvoiceId), 2)                      AS avg_tracks_per_invoice,
    DATE(MIN(i.InvoiceDate))                                      AS first_sale,
    DATE(MAX(i.InvoiceDate))                                      AS last_sale
FROM Invoice i;
