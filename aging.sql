WITH settings(as_of) AS (
    VALUES ('2026-11-29')
), balances AS (
    SELECT
        i.id,
        i.customer,
        i.amount_cents - COALESCE(SUM(p.amount_cents), 0) AS balance_cents,
        CAST(julianday(s.as_of) - julianday(i.due_on) AS INTEGER) AS days_past_due
    FROM invoices AS i
    CROSS JOIN settings AS s
    LEFT JOIN payments AS p
        ON p.invoice_id = i.id AND p.paid_on <= s.as_of
    GROUP BY i.id, i.customer, i.amount_cents, i.due_on, s.as_of
), bucketed AS (
    SELECT customer, balance_cents,
        CASE
            WHEN days_past_due <= 0 THEN 'current'
            WHEN days_past_due <= 30 THEN '1-30 days'
            WHEN days_past_due <= 60 THEN '31-60 days'
            ELSE '61+ days'
        END AS aging_bucket
    FROM balances
    WHERE balance_cents > 0
)
SELECT customer, aging_bucket, SUM(balance_cents) AS outstanding_cents
FROM bucketed
GROUP BY customer, aging_bucket
ORDER BY customer, aging_bucket;
