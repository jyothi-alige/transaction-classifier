-- Q1 revenue by plan
SELECT p.plan_name, SUM(r.amount_inr) FROM recharges r JOIN subscribers s ON r.subscriber_id=s.subscriber_id JOIN plans p ON s.plan_id=p.plan_id WHERE r.status='success' GROUP BY p.plan_name;

-- Q2 never recharged
SELECT s.* FROM subscribers s LEFT JOIN recharges r ON s.subscriber_id=r.subscriber_id AND r.status='success' WHERE r.recharge_id IS NULL;

-- Q3 ranking
SELECT city, subscriber_id, SUM(amount_inr) as total, RANK() OVER (PARTITION BY city ORDER BY SUM(amount_inr) DESC) as rnk FROM subscribers JOIN recharges USING(subscriber_id) WHERE status='success' GROUP BY city, subscriber_id;

-- Q4 running total TP00310
SELECT recharge_date, amount_inr, SUM(amount_inr) OVER (ORDER BY recharge_date) as running FROM recharges WHERE subscriber_id='TP00310' AND status='success' ORDER BY recharge_date;
