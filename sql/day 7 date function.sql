Business question
The analytics team wants a daily report showing successful transaction activity.

Your query should return:
1. Transaction date
2. Total number of successful transactions
3. Total successful transaction amount
Requirements:
- Include only successful transactions.
- Group the data by transaction date, ignoring the time component.
- Count the successful transactions.
- Calculate the total successful transaction amount.
- Sort by transaction date in ascending order.

CREATE TABLE txn (
    transaction_id INT PRIMARY KEY,
    merchant_id INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    transaction_date TIMESTAMP NOT NULL
);

INSERT INTO txn (transaction_id, merchant_id, status, amount, transaction_date)
VALUES
    (201, 1, 'SUCCESS', 500.00, '2026-12-01 09:15:00'),
    (202, 1, 'FAILED',  100.00, '2026-12-01 10:30:00'),
    (203, 2, 'SUCCESS', 800.00, '2026-12-01 14:20:00'),
    (204, 2, 'SUCCESS', 300.00, '2026-12-02 11:10:00'),
    (205, 3, 'SUCCESS', 400.00, '2026-12-02 16:45:00'),
    (206, 3, 'FAILED',  200.00, '2026-12-03 08:30:00'),
    (207, 1, 'SUCCESS', 600.00, '2026-12-03 12:00:00'),
    (208, 2, 'SUCCESS', 700.00, '2026-12-03 18:20:00'),
    (209, 3, 'SUCCESS', 900.00, '2026-12-04 10:15:00'),
    (210, 1, 'FAILED',  150.00, '2026-12-04 13:40:00');

SELECT * FROM txn;

SELECT date_trunc('day', transaction_date) as txn_date, COUNT(transaction_id) as success_count,
SUM(amount) as success_amount
FROM txn
WHERE status = 'SUCCESS'
GROUP BY date_trunc('day', transaction_date)
ORDER BY txn_date ASC;

output:
txn_date	            success_count	success_amount
2026-12-01 00:00:00	  2	             1300.00
2026-12-02 00:00:00	  2	             700.00
2026-12-03 00:00:00	  2	             1300.00
2026-12-04 00:00:00	  1	             900.00
