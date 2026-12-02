-- 13-апта SQL сұраныстары (JOIN және GROUP BY аналитика)

-- 1. Пайдаланушылар мен олардың тексерген сілтемелерін біріктіру (JOIN)
SELECT u.full_name, c.original_url, c.risk_score, c.status, c.checked_at
FROM users u
JOIN url_checks c ON u.id = c.user_id;

-- 2. Статустар бойынша сілтемелерді топтау және санау (GROUP BY - Screen 06 үшін)
SELECT status, COUNT(*) AS total_count, AVG(risk_score) AS avg_risk
FROM url_checks
GROUP BY status;
