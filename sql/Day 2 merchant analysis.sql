Your manager wants a report containing:
- Merchant ID
- Total number of transactions
- Successful transaction count
- Failed transaction count
- Successful transaction amount

SELECT merchant_id, COUNT(*) AS total_count,
COUNT(CASE WHEN status = 'SUCCESS' THEN 1 ELSE NULL END) AS success_count, 
COUNT(CASE WHEN status = 'FAILED' THEN 1 ELSE NULL END) AS failed_count,
SUM(CASE WHEN status = 'SUCCESS' THEN transaction_amount ELSE 0 END) AS success_amount
FROM transactions
GROUP BY merchant_id;
