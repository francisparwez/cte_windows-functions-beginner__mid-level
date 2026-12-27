-- 11. Highest Order Per Customer
-- Return the largest order for each customer.
-- Output:
--     customer_id
--     order_id
--     amount
-- Constraint:
-- Don't use:
--     MAX(amount)
--     GROUP BY customer_id
-- You need to return the entire order row.
-- Hint:
-- Think:
--     ROW_NUMBER()
--     ↓
--     CTE
--     ↓
--     WHERE row_number = 1

USE CTE_WindowFunctions_Practice;

WITH
    ranked_customer AS (
        SELECT c.customer_id, o.order_id, o.amount, ROW_NUMBER() OVER (
                PARTITION BY
                    c.customer_id
                ORDER BY o.amount DESC, o.order_id ASC
            ) AS row_num
        FROM customers c
            JOIN orders o ON c.customer_id = o.customer_id
    )
SELECT customer_id, order_id, amount
FROM ranked_customer
WHERE
    row_num = 1

--12 Second Highest Order Per Customer
--Return the second-largest order for every customer.
--For example:
--	Customer 1
--	800 → #1
--	500 → #2 ← return this
--	300 → #3
--Think about:
--	ROW_NUMBER()
--or
--	DENSE_RANK()
--Which one would be safer if duplicate amounts exist?

USE CTE_WindowFunctions_Practice;

WITH
    ranked_customer AS (
        SELECT c.customer_id, o.order_id, o.amount, ROW_NUMBER() OVER (
                PARTITION BY
                    c.customer_id
                ORDER BY o.amount DESC, o.order_id ASC
            ) AS row_num
        FROM customers c
            JOIN orders o ON c.customer_id = o.customer_id
    )
SELECT customer_id, order_id, amount
FROM ranked_customer
WHERE
    row_num = 2

-- 13 Customers With Above-Average Orders
-- Find orders whose amount is greater than that customer's average order amount.
-- Example:
-- customer_id | order_id | amount | customer_avg
-- Then return only orders where:
-- amount > customer_avg
-- Recommended structure:
-- CTE
-- ↓
-- Window Function
-- ↓
-- Filter
-- This is a very common analytics pattern.

USE CTE_WindowFunctions_Practice;

WITH
    customer_avg AS (
        SELECT c.customer_id, o.order_id, o.amount, AVG(o.amount) OVER (
                PARTITION BY
                    c.customer_id
            ) AS customer_avg
        FROM customers c
            JOIN orders o ON c.customer_id = o.customer_id
    )
SELECT
    customer_id,
    order_id,
    amount,
    customer_avg
FROM customer_avg
WHERE
    amount > customer_avg

-- 14 Order Difference From Previous Order

-- For every customer, calculate:
--     current order amount
--     -
--     previous order amount
--     Example:
--         800 - 500 = 300
--         300 - 800 = -500
-- Output:
--     customer_id
--     order_id
--     amount
--     previous_amount
--     difference
-- Skills:
--     LAG()
--     calculated columns

USE CTE_WindowFunctions_Practice;

SELECT
    customer_id,
    order_id,
    amount,
    LAG(amount, 1, 0) OVER (
        PARTITION BY
            customer_id
        ORDER BY order_date, order_id
    ) AS previous_amount,
    amount - LAG(amount, 1, 0) OVER (
        PARTITION BY
            customer_id
        ORDER BY order_date, order_id
    ) AS difference
FROM orders
ORDER BY
    customer_id,
    order_date,
    order_id;

-- 15. Top 2 Orders Per Customer
-- Return the top 2 highest-value orders for every customer.
-- Not:
--     Top 2 orders overall.
-- But:
--     Top 2 orders inside each customer.
--     This distinction is extremely important.
-- Think:
--     PARTITION BY customer_id

USE CTE_WindowFunctions_Practice;

WITH
    RankedOrder AS (
        SELECT
            customer_id,
            order_id,
            order_date,
            amount,
            ROW_NUMBER() OVER (
                PARTITION BY
                    customer_id
                ORDER BY amount DESC, order_date DESC
            ) AS rn
        FROM orders
    )
SELECT
    customer_id,
    order_id,
    order_date,
    amount
FROM RankedOrder
WHERE
    rn <= 2
ORDER BY customer_id, rn;

-- 16. Running Percentage of Customer Spending
-- For each order, calculate:
--     running customer spending
--     /
--     total customer spending
--     × 100
-- Example:
--     Customer 1
--     500 → 31.25%
--     1300 → 81.25%
--     1600 → 100%
-- Skills:
--     SUM() OVER
--     partitioning
--     ordering
--     combining window functions

USE CTE_WindowFunctions_Practice;

WITH
    CustomerSpending AS (
        SELECT
            customer_id,
            order_id,
            order_date,
            amount,
            SUM(amount) OVER (
                PARTITION BY
                    customer_id
                ORDER BY
                    order_date,
                    order_id ROWS BETWEEN UNBOUNDED PRECEDING
                    AND CURRENT ROW
            ) AS running_spending,
            SUM(amount) OVER (
                PARTITION BY
                    customer_id
            ) AS total_customer_spending
        FROM orders
    )
SELECT
    customer_id,
    order_id,
    order_date,
    running_spending,
    total_customer_spending,
    CAST(
        running_spending * 100.0 / total_customer_spending AS DECIMAL(5, 2)
    ) AS running_percentage
FROM CustomerSpending
ORDER BY
    customer_id,
    order_date,
    order_id;

-- 17. Compare Each Order With
-- Customer's Previous Order
-- Return:
--     customer_id
--     order_id
--     order_date
--     amount
--     previous_amount
--     percentage_change
-- For example:
--     Previous = 500
--     Current = 800

--     Percentage change =
--     (800 - 500) / 500 × 100
-- Skills:
-- LAG() + calculations.
-- This is a very realistic data analyst interview problem.

USE CTE_WindowFunctions_Practice;

WITH
    OrderHistory AS (
        SELECT
            customer_id,
            order_id,
            order_date,
            amount,
            LAG(amount) OVER (
                PARTITION BY
                    customer_id
                ORDER BY order_date, order_id
            ) AS previous_amount
        FROM orders
    )
SELECT
    customer_id,
    order_id,
    order_date,
    amount,
    COALESCE(
        CAST(
            previous_amount AS VARCHAR(20)
        ),
        'N/A'
    ) AS previous_amount,
    CASE
        WHEN previous_amount IS NULL
        OR previous_amount = 0 THEN 'N/A'
        ELSE CONCAT(
            CAST(
                CAST(
                    (amount - previous_amount) * 100.0 / previous_amount AS DECIMAL(10, 2)
                ) AS VARCHAR(20)
            ),
            '%'
        )
    END AS percentage_change
FROM OrderHistory
ORDER BY
    customer_id,
    order_date,
    order_id;

-- 18. Find Customers Whose Latest Order
-- Is Their Largest
-- For every customer:
--     1. Find their latest order.
--     2. Find their largest order.
--     3. Compare them.
--     4. Return customers where they are the same order.
--     This one requires you to think in multiple stages.
--     A possible mental structure:
--         CTE 1
--         Find latest order
--         ↓
--         CTE 2
--         Find largest order
--         ↓
--         Compare
--     You can also solve it differently.
--     The important thing is understanding why multiple CTEs might be useful.

USE CTE_WindowFunctions_Practice;

WITH
    LatestOrders AS (
        SELECT
            customer_id,
            order_id,
            order_date,
            amount,
            ROW_NUMBER() OVER (
                PARTITION BY
                    customer_id
                ORDER BY order_date DESC, order_id DESC
            ) AS date_rank
        FROM orders
    ),
    LargestOrders AS (
        SELECT
            customer_id,
            order_id,
            amount,
            ROW_NUMBER() OVER (
                PARTITION BY
                    customer_id
                ORDER BY amount DESC, order_date DESC
            ) AS amount_rank
        FROM orders
    )
SELECT
    c.customer_id,
    c.customer_name,
    lo.order_id AS latest_and_largest_order_id,
    lo.order_date,
    lo.amount
FROM
    LatestOrders lo
    JOIN LargestOrders lgo ON lo.customer_id = lgo.customer_id
    JOIN customers c ON lo.customer_id = c.customer_id
WHERE
    lo.date_rank = 1
    AND lgo.amount_rank = 1
    AND lo.order_id = lgo.order_id
ORDER BY c.customer_id;