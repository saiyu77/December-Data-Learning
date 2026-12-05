Your business question
The business team wants to identify successful transactions whose amount is greater than the average amount of all successful transactions.

Your SQL query should return:
- transaction_id
- merchant_id
- amount
Requirements:
1. Use a subquery.
2. Calculate the average using only successful transactions.
3. Return only successful transactions.
4. Return transactions with amounts strictly greater than the calculated average.
5. Sort the result by amount in descending order.

CREATE TABLE transactions_v2 (
    transaction_id INT PRIMARY KEY,
    merchant_id INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL
);

INSERT INTO transactions_v2 (transaction_id, merchant_id, status, amount) VALUES
(101, 1, 'SUCCESS', 500.00),
(102, 1, 'FAILED', 100.00),
(103, 2, 'SUCCESS', 800.00),
(104, 2, 'FAILED', 200.00),
(105, 3, 'SUCCESS', 400.00),
(106, 3, 'SUCCESS', 600.00),
(107, 4, 'SUCCESS', 1000.00),
(108, 4, 'FAILED', 300.00);

SELECT transaction_id, merchant_id, amount
FROM transactions_v2
WHERE amount > (
    SELECT AVG(amount) from transactions_v2
    WHERE status = 'SUCCESS')
GROUP BY merchant_id, transaction_id
ORDER BY amount DESC;

correct query:
  SELECT
    transaction_id,
    merchant_id,
    amount
FROM transactions_v2
WHERE status = 'SUCCESS'
  AND amount > (
      SELECT AVG(amount)
      FROM transactions_v2
      WHERE status = 'SUCCESS'
  )
ORDER BY amount DESC;
