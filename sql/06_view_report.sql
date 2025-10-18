-- View: Weekly Transaction Report
CREATE VIEW dbo.vw_WeeklyTransactionReport AS
SELECT 
    c.name AS ClientName,
    t.transaction_type AS TransactionType,
    SUM(t.amount) AS TotalAmount,
    COUNT(*) AS TransactionCount
FROM clients c
JOIN accounts a ON c.client_id = a.client_id
JOIN transactions t ON a.account_id = t.account_id
WHERE t.transaction_date >= DATEADD(DAY, -7, GETDATE())
GROUP BY c.client_id, c.name, t.transaction_type;