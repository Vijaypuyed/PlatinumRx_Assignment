-- Q1: Last booked room per user
SELECT user_id, room_no
FROM (
    SELECT *, ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY booking_date DESC) rn
    FROM bookings
) t
WHERE rn = 1;

-- Q2: Total billing for Nov 2021
SELECT bc.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
JOIN bookings b ON bc.booking_id = b.booking_id
WHERE EXTRACT(MONTH FROM b.booking_date) = 11
  AND EXTRACT(YEAR FROM b.booking_date) = 2021
GROUP BY bc.booking_id;

-- Q3: Bills >1000 in Oct 2021
SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(bc.bill_date)=10 AND YEAR(bc.bill_date)=2021
GROUP BY bc.bill_id
HAVING amount > 1000;

-- Q4: Most & least ordered item per month
SELECT *
FROM (
    SELECT MONTH(bill_date) m,
           item_id,
           SUM(item_quantity) qty,
           RANK() OVER(PARTITION BY MONTH(bill_date) ORDER BY SUM(item_quantity) DESC) r1,
           RANK() OVER(PARTITION BY MONTH(bill_date) ORDER BY SUM(item_quantity)) r2
    FROM booking_commercials
    GROUP BY MONTH(bill_date), item_id
) t
WHERE r1=1 OR r2=1;

-- Q5: 2nd highest bill customers each month
SELECT *
FROM (
    SELECT MONTH(bc.bill_date) m,
           b.user_id,
           SUM(bc.item_quantity * i.item_rate) total,
           DENSE_RANK() OVER(PARTITION BY MONTH(bc.bill_date) ORDER BY SUM(bc.item_quantity * i.item_rate) DESC) rnk
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id=b.booking_id
    JOIN items i ON bc.item_id=i.item_id
    GROUP BY MONTH(bc.bill_date), b.user_id
) t
WHERE rnk=2;