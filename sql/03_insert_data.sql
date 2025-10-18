-- Insert sample clients
INSERT INTO clients (client_id, name, email, registration_date)
VALUES 
(1, 'Ana López', 'ana.lopez@email.com', '2024-01-15'),
(2, 'Carlos Ruiz', 'carlos.ruiz@email.com', '2024-02-10'),
(3, 'Marta Fernández', 'marta.fernandez@email.com', '2024-03-05');

-- Insert sample accounts
INSERT INTO accounts (account_id, client_id, account_type, balance)
VALUES 
(101, 1, 'Savings', 5000.00),
(102, 1, 'Checking', 1200.00),
(103, 2, 'Savings', 8000.00),
(104, 3, 'Checking', 3500.00);

-- Insert sample transactions
INSERT INTO transactions (account_id, amount, transaction_type, transaction_date)
VALUES 
(101, 200.00, 'Credit', '2025-10-10 10:30:00'),
(101, 50.00, 'Debit', '2025-10-11 14:20:00'),
(102, 300.00, 'Credit', '2025-10-12 09:15:00'),
(103, 1000.00, 'Credit', '2025-10-13 16:45:00'),
(104, 200.00, 'Debit', '2025-10-14 11:00:00');