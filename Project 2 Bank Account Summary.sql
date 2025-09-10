CREATE TABLE bank_account_summary (
    accountNumber INT,
    accountHolderName VARCHAR(50),
    transactionDate DATE,
    transactionType VARCHAR(50),
    transactionAmount NUMERIC(10,2));

INSERT INTO public.bank_account_summary 
    (accountNumber, accountHolderName, transactionDate, transactionType, transactionAmount)
VALUES 
    (1001, 'Ravi Sharma', '2023-07-01', 'Deposit', 5000.00),
    (1001, 'Ravi Sharma', '2023-07-05', 'Withdrawal', 1000.00),
    (1001, 'Ravi Sharma', '2023-07-10', 'Deposit', 2000.00),
    (1002, 'Priya Gupta', '2023-07-02', 'Deposit', 3000.00),
    (1002, 'Priya Gupta', '2023-07-08', 'Withdrawal', 500.00),
    (1003, 'Vikram Patel', '2023-07-04', 'Deposit', 10000.00),
    (1003, 'Vikram Patel', '2023-07-09', 'Withdrawal', 2000.00);

SELECT * FROM public.bank_account_summary;
SELECT accountNumber,accountHolderName,
SUM(CASE WHEN transactionType = 'Deposit' THEN transactionAmount WHEN transactionType = 'Withdrawal' THEN -transactionAmount ELSE 0 END) AS totalBalance
FROM bank_account_summary
GROUP BY accountNumber, accountHolderName
ORDER BY accountNumber;




