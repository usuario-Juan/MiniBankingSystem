-- Table: clients
CREATE TABLE clients (
    client_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(150),
    registration_date DATE
);

-- Table: accounts
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    client_id INT,
    account_type VARCHAR(20), -- "Savings", "Checking"
    balance DECIMAL(12,2),
    FOREIGN KEY (client_id) REFERENCES clients(client_id)
);

-- Table: transactions
CREATE TABLE transactions (
    transaction_id INT IDENTITY(1,1) PRIMARY KEY, -- Auto-increment, add IDENTITY(1,1) to transaction_id to avoid NULL errors.
    account_id INT,
    amount DECIMAL(12,2),
    transaction_type VARCHAR(10), -- "Debit", "Credit"
    transaction_date DATETIME,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);