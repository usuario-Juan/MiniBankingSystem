-- Stored Procedure: RecordTransaction
CREATE PROCEDURE dbo.RecordTransaction
    @account_id INT,
    @amount DECIMAL(12,2),
    @transaction_type VARCHAR(10)
AS
BEGIN
    DECLARE @current_balance DECIMAL(12,2);
    DECLARE @new_balance DECIMAL(12,2);

    BEGIN TRANSACTION;

    BEGIN TRY
        SELECT @current_balance = balance 
        FROM accounts 
        WHERE account_id = @account_id;

        IF @transaction_type = 'Debit' AND @amount > @current_balance
        BEGIN
            RAISERROR('Insufficient funds for this debit operation.', 16, 1);
            ROLLBACK TRANSACTION;
            RETURN;
        END

        INSERT INTO transactions (account_id, amount, transaction_type, transaction_date)
        VALUES (@account_id, @amount, @transaction_type, GETDATE());

        IF @transaction_type = 'Credit'
            SET @new_balance = @current_balance + @amount;
        ELSE IF @transaction_type = 'Debit'
            SET @new_balance = @current_balance - @amount;

        UPDATE accounts 
        SET balance = @new_balance 
        WHERE account_id = @account_id;

        COMMIT TRANSACTION;

        PRINT 'Transaction recorded successfully. New balance: ' + CAST(@new_balance AS VARCHAR);

    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@ErrorMessage, 16, 1);
    END CATCH
END;
GO