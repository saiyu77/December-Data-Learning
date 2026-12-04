  Your task
Create a SQL query using a CTE that produces a merchant-level report with:
- merchant_id
- merchant_name
- bank
- Total number of successful transactions
- Total successful transaction amount
Requirements:
1. Use a CTE to calculate successful transaction metrics.
2. Join the CTE with the merchants table.
3. Include all four merchants, even if a merchant has no successful transactions.
4. Show zero rather than NULL for missing transaction counts and amounts.
5. Group the results correctly.

with merchant_transaction_details as(
    SELECT m.merchant_id, m.merchant_name, m.bank, 
    COUNT(CASE WHEN status = 'SUCCESS' THEN 1 END) as success_count,
    SUM(CASE WHEN status = 'SUCCESS' THEN amount ELSE 0 END) as success_amount 
    FROM merchants m
    LEFT JOIN transaction t
    ON m.merchant_id = t.merchant_id
    GROUP BY m.merchant_id,m.merchant_name,m.bank
    ORDER BY 5 DESC
)

correct answer:
with merchant_transaction_details as(
    SELECT m.merchant_id, m.merchant_name, m.bank, 
    COUNT(CASE WHEN status = 'SUCCESS' THEN 1 END) as success_count,
    SUM(CASE WHEN status = 'SUCCESS' THEN amount ELSE 0 END) as success_amount 
    FROM merchants m
    LEFT JOIN transaction t
    ON m.merchant_id = t.merchant_id
    GROUP BY m.merchant_id,m.merchant_name,m.bank
    ORDER BY 5 DESC
)

SELECT * FROM merchant_transaction_details;

WITH merchant_transaction_details AS (
    SELECT
        merchant_id,
        COUNT(*) AS success_count,
        SUM(amount) AS success_amount
    FROM transaction
    WHERE status = 'SUCCESS'
    GROUP BY merchant_id
)

SELECT
    m.merchant_id,
    m.merchant_name,
    m.bank,
    COALESCE(mt.success_count, 0) AS success_count,
    COALESCE(mt.success_amount, 0) AS success_amount
FROM merchants m
LEFT JOIN merchant_transaction_details mt
    ON m.merchant_id = mt.merchant_id
ORDER BY success_amount DESC;
SELECT * FROM merchant_transaction_details;
