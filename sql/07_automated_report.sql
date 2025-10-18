-- Stored Procedure: GenerateWeeklyReport
CREATE PROCEDURE dbo.GenerateWeeklyReport
AS
BEGIN
    PRINT '=== WEEKLY TRANSACTION REPORT ===';
    PRINT 'Generated on: ' + CONVERT(VARCHAR, GETDATE(), 120);
    PRINT '';

    SELECT 
        ClientName,
        TransactionType,
        TotalAmount,
        TransactionCount
    FROM dbo.vw_WeeklyTransactionReport
    ORDER BY ClientName, TransactionType;

    PRINT '';
    PRINT '=== END OF REPORT ===';
END;
GO