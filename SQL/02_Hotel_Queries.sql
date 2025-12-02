-- 1. For every user in the system, get the user_id and last booked room_no
WITH RankedBookings AS (
    SELECT 
        user_id, 
        room_no, 
        booking_date,
        ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY booking_date DESC) as rn
    FROM bookings
)
SELECT user_id, room_no 
FROM RankedBookings 
WHERE rn = 1;

-- 2. Get booking_id and total billing amount of every booking created in November, 2021
SELECT 
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) as total_amount
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE b.booking_date >= '2021-11-01' AND b.booking_date < '2021-12-01'
GROUP BY b.booking_id;

-- 3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount > 1000
SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) as bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01' AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;

-- 4. Determine the most ordered and least ordered item of each month of year 2021
WITH MonthlyItemCounts AS (
    SELECT 
        MONTH(bc.bill_date) as mth,
        i.item_name,
        SUM(bc.item_quantity) as total_qty
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY MONTH(bc.bill_date), i.item_name
),
RankedItems AS (
    SELECT 
        mth, item_name, total_qty,
        RANK() OVER(PARTITION BY mth ORDER BY total_qty DESC) as rank_most,
        RANK() OVER(PARTITION BY mth ORDER BY total_qty ASC) as rank_least
    FROM MonthlyItemCounts
)
SELECT 
    mth as month_num,
    MAX(CASE WHEN rank_most = 1 THEN item_name END) as most_ordered_item,
    MAX(CASE WHEN rank_least = 1 THEN item_name END) as least_ordered_item
FROM RankedItems
GROUP BY mth;

-- 5. Find the customers with the second highest bill value of each month of year 2021
WITH BillTotals AS (
    SELECT 
        b.user_id,
        MONTH(bc.bill_date) as mth,
        bc.bill_id,
        SUM(bc.item_quantity * i.item_rate) as total_bill
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY b.user_id, MONTH(bc.bill_date), bc.bill_id
),
RankedBills AS (
    SELECT 
        user_id, mth, total_bill,
        DENSE_RANK() OVER(PARTITION BY mth ORDER BY total_bill DESC) as rn
    FROM BillTotals
)
SELECT mth, user_id, total_bill
FROM RankedBills
WHERE rn = 2;