# 🛠️ Technical Documentation: Mini Banking System

## 🗃️ Database Schema

### Tables

#### `clients`
- `client_id` (INT, PK)
- `name` (VARCHAR)
- `email` (VARCHAR)
- `registration_date` (DATE)

#### `accounts`
- `account_id` (INT, PK)
- `client_id` (INT, FK)
- `account_type` (VARCHAR: "Savings", "Checking")
- `balance` (DECIMAL)

#### `transactions`
- `transaction_id` (INT, PK, IDENTITY)
- `account_id` (INT, FK)
- `amount` (DECIMAL)
- `transaction_type` (VARCHAR: "Credit", "Debit")
- `transaction_date` (DATETIME)

---

## 🔧 Key Procedures & Functions

### 1. `dbo.RecordTransaction`

**Purpose**: Record a transaction and update account balance.

**Validation**:
- Prevents debit if insufficient funds.
- Uses transaction blocks (`BEGIN TRANSACTION`, `COMMIT`, `ROLLBACK`).
- Logs success/failure.

**Example Call**:
```sql
EXEC dbo.RecordTransaction @account_id = 101, @amount = 500.00, @transaction_type = 'Credit';