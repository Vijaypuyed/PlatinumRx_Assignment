SELECT *
FROM (
    SELECT 
        EXTRACT(MONTH FROM bc.bill_date) AS month,
        b.user_id,
        SUM(bc.item_quantity * i.item_rate) total,
        DENSE_RANK() OVER (
            PARTITION BY EXTRACT(MONTH FROM bc.bill_date)
            ORDER BY SUM(bc.item_quantity * i.item_rate) DESC
        ) rnk
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE EXTRACT(YEAR FROM bc.bill_date) = 2021
    GROUP BY EXTRACT(MONTH FROM bc.bill_date), b.user_id
) t
WHERE rnk = 2;