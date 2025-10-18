-- Query: Identify Premium Clients (for business meeting)
SELECT 
    c.name AS ClientName,
    COUNT(t.transaction_id) AS TransactionCount,
    AVG(a.balance) AS AverageBalance
FROM clients c
JOIN accounts a ON c.client_id = a.client_id
JOIN transactions t ON a.account_id = t.account_id
WHERE t.transaction_date >= DATEADD(DAY, -7, GETDATE())
GROUP BY c.client_id, c.name
HAVING COUNT(t.transaction_id) > 3 AND AVG(a.balance) > 1000;