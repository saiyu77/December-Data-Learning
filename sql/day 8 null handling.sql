Business question

The analytics team wants to identify merchants with missing transaction amounts and understand how many successful transactions have usable amount data.
Create a merchant-level report containing:
merchant_id
total_transactions
successful_transactions
successful_with_amount
successful_missing_amount
successful_amount_total

Requirements
Include all transactions when calculating total_transactions.
Count only successful transactions for successful_transactions.
Count successful transactions with a non-NULL amount for successful_with_amount.
Count successful transactions with a NULL amount for successful_missing_amount.
Calculate the total of available successful amounts.
Group the results by merchant.

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    merchant_id INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    amount DECIMAL(10, 2) NULL
);

INSERT INTO transactions (transaction_id, merchant_id, status, amount) VALUES
    (201, 1, 'SUCCESS', 500),
    (202, 1, 'SUCCESS', NULL),
    (203, 1, 'FAILED', 100),
    (204, 2, 'SUCCESS', 300),
    (205, 2, 'FAILED', 200),
    (206, 3, 'SUCCESS', NULL),
    (207, 3, 'FAILED', 150),
    (208, 4, 'SUCCESS', 700);

SELECT merchant_id, COUNT(*) as total_transactions, 
COUNT(CASE WHEN status = 'SUCCESS' THEN 1 END) as successful_transactions,
COUNT(CASE WHEN status = 'SUCCESS' AND amount IS NOT NULL THEN 1 END) as successful_with_amount,
COUNT(CASE WHEN status = 'SUCCESS' AND amount IS NULL THEN 1 END) as successful_missing_amount,
SUM(CASE WHEN status = 'SUCCESS' THEN amount ELSE 0 END) as successful_amount_total
FROM NULL_TXN
GROUP BY merchant_id;

merchant_id	total_transactions	successful_transactions	successful_with_amount	successful_missing_amount	successful_amount_total   
3         	2	                  1	                       0	                    1	                        0
4	          1                 	1	                       1	                    0	                        700.00
2         	2                 	1	                       1	                    0                        	300.00
1         	3                 	2                        1	                    1	                        500.00
