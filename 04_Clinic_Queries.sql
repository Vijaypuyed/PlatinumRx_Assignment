-- Q1 Revenue by channel
SELECT sales_channel, SUM(amount) revenue
FROM clinic_sales
WHERE YEAR(datetime)=2021
GROUP BY sales_channel;

-- Q2 Top 10 customers
SELECT uid, SUM(amount) total
FROM clinic_sales
GROUP BY uid
ORDER BY total DESC
LIMIT 10;

-- Q3 Month-wise profit
SELECT r.month,
       r.revenue,
       e.expense,
       (r.revenue - e.expense) profit,
       CASE WHEN (r.revenue - e.expense) > 0 THEN 'Profitable'
            ELSE 'Not Profitable' END status
FROM 
(SELECT MONTH(datetime) month, SUM(amount) revenue
 FROM clinic_sales GROUP BY MONTH(datetime)) r
JOIN
(SELECT MONTH(datetime) month, SUM(amount) expense
 FROM expenses GROUP BY MONTH(datetime)) e
ON r.month = e.month;

-- Q4 Most profitable clinic per city
SELECT *
FROM (
    SELECT c.city, cs.cid,
           SUM(cs.amount) - IFNULL(SUM(e.amount),0) profit,
           RANK() OVER(PARTITION BY c.city ORDER BY SUM(cs.amount) DESC) rnk
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid=c.cid
    LEFT JOIN expenses e ON cs.cid=e.cid
    GROUP BY c.city, cs.cid
) t
WHERE rnk=1;

-- Q5 Second least profitable clinic per state
SELECT *
FROM (
    SELECT c.state, cs.cid,
           SUM(cs.amount) - IFNULL(SUM(e.amount),0) profit,
           DENSE_RANK() OVER(PARTITION BY c.state ORDER BY SUM(cs.amount) ASC) rnk
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid=c.cid
    LEFT JOIN expenses e ON cs.cid=e.cid
    GROUP BY c.state, cs.cid
) t
WHERE rnk=2;