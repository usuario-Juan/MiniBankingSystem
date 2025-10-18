-- Function: GetClientTotalBalance
CREATE FUNCTION dbo.GetClientTotalBalance (@client_id INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @total_balance DECIMAL(12,2);

    SELECT @total_balance = SUM(balance)
    FROM accounts
    WHERE client_id = @client_id;

    RETURN ISNULL(@total_balance, 0);
END;
GO