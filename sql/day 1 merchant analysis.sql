CREATE DATABASE december_data_learning;

CREATE TABLE transactions (
    merchant_id INT NOT NULL,
    status VARCHAR(10) NOT NULL,
    transaction_amount NUMERIC(10, 2) NOT NULL
);

INSERT INTO transactions (merchant_id, status, transaction_amount) VALUES
(1, 'SUCCESS', 500),
(1, 'SUCCESS', 200),
(1, 'FAILED', 100),
(2, 'SUCCESS', 800),
(2, 'FAILED', 300),
(3, 'SUCCESS', 400),
(3, 'SUCCESS', 300),
(3, 'SUCCESS', 200);

SELECT merchant_id, count(merchant_id), sum(transaction_amount)
FROM transactions
WHERE status = 'SUCCESS' 
GROUP BY merchant_id
HAVING count(*) >= 2;
