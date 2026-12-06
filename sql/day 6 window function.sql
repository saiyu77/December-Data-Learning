Business question
The analytics team wants to identify the highest-value successful transactions for each merchant.

Write a query that returns:
transaction_id
merchant_id
amount
transaction_rank
Requirements:
Include only successful transactions.
Rank transactions separately for each merchant.
Give the highest transaction amount rank 1.
Use ROW_NUMBER().
Sort the final results by merchant ID and transaction rank.

SELECT transaction_id, merchant_id, amount,
row_number() OVER( 
    PARTITION BY merchant_id
    ORDER BY amount DESC
) AS transaction_rank
FROM transactions_v2
WHERE status = 'SUCCESS'
ORDER BY merchant_id, transaction_rank;

output:
transaction_id	merchant_id	amount	transaction_rank
101            	1	          500.00	1
103	            2	          800.00	1
106           	3	          600.00	1
105	            3	          400.00	2
107	            4	          1000.00	1
