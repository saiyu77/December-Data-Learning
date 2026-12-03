Table 1: merchants
merchant_id	merchant_name	bank
1	ABC Store	Nabil
2	XYZ Mart	Global IME
3	Fresh Shop	NIC Asia
4	Smart Store	NMB

  Table 2: transactions
transaction_id	merchant_id	status	amount
101	1	SUCCESS	500
102	1	FAILED	100
103	2	SUCCESS	800
104	3	SUCCESS	400
105	3	SUCCESS	200

CREATE TABLE merchants (
    merchant_id INT PRIMARY KEY,
    merchant_name VARCHAR(100) NOT NULL,
    bank VARCHAR(100) NOT NULL
);

CREATE TABLE transaction (
    transaction_id INT PRIMARY KEY,
    merchant_id INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL
);

INSERT INTO merchants (merchant_id, merchant_name, bank) VALUES
(1, 'ABC Store', 'Nabil'),
(2, 'XYZ Mart', 'Global IME'),
(3, 'Fresh Shop', 'NIC Asia'),
(4, 'Smart Store', 'NMB');

INSERT INTO transaction (transaction_id, merchant_id, status, amount) VALUES
(101, 1, 'SUCCESS', 500.00),
(102, 1, 'FAILED', 100.00),
(103, 2, 'SUCCESS', 800.00),
(104, 3, 'SUCCESS', 400.00),
(105, 3, 'SUCCESS', 200.00);


SELECT m.merchant_name, m.bank, count(*) as total_count,
COUNT(CASE WHEN t.status = 'SUCCESS' THEN 1 ELSE NULL END) as success_count,
SUM(CASE WHEN t.status = 'SUCCESS' THEN amount ELSE 0 END) as sucess_amount
FROM merchants m 
INNER JOIN transaction t 
ON m.merchant_id = t.merchant_id
GROUP BY m.merchant_id, m.merchant_name, m.bank;
