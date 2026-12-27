# 🧠 CTE & Window Functions SQL Practice

A structured **Microsoft SQL Server (T-SQL)** practice project designed to build confidence with **Common Table Expressions (CTEs)** and **Window Functions** through progressively challenging SQL problems.

The project contains **20 practice questions**:

- 🟢 10 Beginner-level questions
- 🟡 10 Mid-level questions
- 🔥 A combination of CTEs and Window Functions

The goal is not only to learn the syntax, but to develop the ability to recognize **when and why** CTEs and Window Functions should be used.

---

## 🎯 Project Objective

The main objective of this project is to strengthen SQL analytical thinking by practicing:

- Common Table Expressions (CTEs)
- Window Functions
- `PARTITION BY`
- `ORDER BY` inside Window Functions
- `ROW_NUMBER()`
- `RANK()`
- `DENSE_RANK()`
- `LAG()`
- `LEAD()`
- Windowed aggregate functions
- Running totals
- Ranking within groups
- Top-N-per-group problems
- Comparing rows within groups
- Multi-step SQL transformations
- Combining CTEs with Window Functions

A major focus of the project is learning to translate a business requirement into:

```text
Business Problem
       ↓
Logical SQL Steps
       ↓
CTE / Window Function
       ↓
Final Result
```

---

# 🗄️ Database

**Database Name:**

```text
CTE_WindowFunctions_Practice
```

**Database Engine:**

```text
Microsoft SQL Server
```

**Language:**

```text
T-SQL
```

---

# 🏗️ Database Schema

The practice database currently contains two tables:

```text
customers
    │
    │ 1
    │
    │ many
    ▼
orders
```

### `customers`

Stores basic customer information.

| Column          | Data Type      | Description     |
| --------------- | -------------- | --------------- |
| `customer_id`   | `INT`          | Primary key     |
| `customer_name` | `VARCHAR(100)` | Customer name   |
| `city`          | `VARCHAR(50)`  | Customer's city |

### `orders`

Stores customer order information.

| Column        | Data Type       | Description                         |
| ------------- | --------------- | ----------------------------------- |
| `order_id`    | `INT`           | Primary key                         |
| `customer_id` | `INT`           | Foreign key referencing `customers` |
| `order_date`  | `DATE`          | Date of the order                   |
| `amount`      | `DECIMAL(10,2)` | Order amount                        |

---

# 📊 Practice Dataset

The database contains:

- **25 customers**
- **60 orders**
- Orders distributed across multiple customers
- Multiple orders per customer
- Different order values
- Repeated order amounts
- Orders across January, February, and March 2026

The dataset is intentionally structured to support analytical SQL problems involving:

- Customer-level calculations
- Ranking
- Running totals
- Previous/next row comparisons
- Top-N analysis
- Monthly analysis
- Customer spending analysis

---

# 📁 Project Structure

```text
cte_windows-functions-beginner__mid-level/
│
├── 00_schema__data_insertion.sql
├── 01_level_beginner.sql
├── 02_level_2_mid_level.sql
└── README.md
```

### `00_schema__data_insertion.sql`

Contains:

1. Database creation
2. Table creation
3. Customer data insertion
4. Order data insertion
5. Basic data verification queries
6. Basic aggregation checks
7. Initial Window Function demonstration

### `01_level_beginner.sql`

Contains the solutions for the **Beginner-level CTE & Window Function practice questions**.

#### Completed

- ✅ Question 01 — First CTE
- ✅ Question 02 — CTE + Filtering
- ✅ Question 03 — `ROW_NUMBER()`
- ✅ Question 04 — `ROW_NUMBER()` Without `PARTITION BY`
- ✅ Question 05 — `RANK()`
- ✅ Question 06 — Customer Total Using Window Function
- ✅ Question 07 — Customer Average Order Value
- ✅ Question 08 — Running Total
- ✅ Question 09 — Previous Order Amount
- ✅ Question 10 — First Order Per Customer

### `02_level_2_mid_level.sql`

Contains the solutions for the **Mid-Level CTE & Window Function practice questions**.

#### Completed

- ✅ Question 11 — Highest Order Per Customer
- ✅ Question 12 — Second Highest Order Per Customer
- ✅ Question 13 — Customers With Above-Average Orders
- ✅ Question 14 — Order Difference From Previous Order
- ✅ Question 15 — Top 2 Orders Per Customer
- ✅ Question 16 — Running Percentage of Customer Spending
- ✅ Question 17 — Compare Each Order With Previous Order
- ✅ Question 18 — Latest Order vs Largest Order

#### Currently working on

- 🚧 Questions 19–20

---

# 🔎 Current Progress

## Phase 1 — Database & Dataset Setup ✅

- [x] Create database
- [x] Create `customers` table
- [x] Create `orders` table
- [x] Create primary keys
- [x] Create foreign key relationship
- [x] Insert 25 customers
- [x] Insert 60 orders
- [x] Verify inserted data

## Phase 2 — Basic SQL Validation ✅

- [x] Count customers
- [x] Count orders
- [x] Calculate total sales
- [x] Analyze orders by month
- [x] Calculate total spending by customer
- [x] Compare `GROUP BY` aggregation with Window Functions

## Phase 3 — CTE & Window Function Practice 🚧

### 🟢 Beginner

- [x] Question 01 — First CTE
- [x] Question 02 — CTE + Filtering
- [x] Question 03 — `ROW_NUMBER()`
- [x] Question 04 — `ROW_NUMBER()` Without `PARTITION BY`
- [x] Question 05 — `RANK()`
- [x] Question 06 — Customer Total Using Window Function
- [x] Question 07 — Customer Average Order Value
- [x] Question 08 — Running Total
- [x] Question 09 — Previous Order Amount
- [x] Question 10 — First Order Per Customer

### 🟡 Mid-Level

- [x] Question 11 — Highest Order Per Customer
- [x] Question 12 — Second Highest Order Per Customer
- [x] Question 13 — Customers With Above-Average Orders
- [x] Question 14 — Order Difference From Previous Order
- [x] Question 15 — Top 2 Orders Per Customer
- [x] Question 16 — Running Percentage of Customer Spending
- [x] Question 17 — Compare Each Order With Previous Order
- [x] Question 18 — Latest Order vs Largest Order
- [ ] Question 19 — Monthly Sales + Month-over-Month Change
- [ ] Question 20 — Customer Ranking + Top Customers

---

# 🧩 Planned Practice Levels

## 🟢 Level 1 — Beginner

The first 10 problems focus on developing the fundamental mental models for CTEs and Window Functions.

Topics include:

- Basic CTE creation
- CTE filtering
- `ROW_NUMBER()`
- `PARTITION BY`
- `RANK()`
- Windowed `SUM()`
- Windowed `AVG()`
- Running totals
- `LAG()`
- First-row-per-group problems

### Progress

**10 / 10 completed — 100%**

---

## 🟡 Level 2 — Mid-Level

The next 10 problems combine multiple concepts and require more analytical thinking.

Topics include:

- Highest order per customer
- Second-highest order
- Above-average orders
- Previous-order comparisons
- Top 2 orders per customer
- Running percentage of spending
- Percentage change
- Latest vs. largest order
- Month-over-month analysis
- Customer ranking

### Progress

**8 / 10 completed — 80%**

---

# 🧠 Key Concepts

## CTE

A **Common Table Expression** creates a temporary named result that can be referenced by the query that follows.

Example from Question 01:

```sql
WITH customer_orders AS (
    SELECT
        customer_id,
        order_id,
        amount
    FROM orders
)
SELECT *
FROM customer_orders;
```

### Question 01 — What Was Practiced?

The first exercise focuses on understanding the basic structure:

```text
WITH
    CTE_Name AS (
        SELECT ...
    )
SELECT ...
FROM CTE_Name;
```

The CTE creates an intermediate result named `customer_orders`, which can then be queried by the main `SELECT` statement.

### Question 02 — What Was Practiced?

Question 02 focuses on using a CTE to create a **filtered intermediate result**.

The selected approach was:

```sql
WITH orders_more_than_800 AS (
    SELECT *
    FROM orders
    WHERE amount > 800
)
SELECT *
FROM orders_more_than_800;
```

The key mental model is:

```text
What should my intermediate result represent?
                    ↓
Orders where amount > 800
                    ↓
Create that result with a CTE
                    ↓
Query the CTE
```

The exercise also demonstrates that filtering can technically be placed outside the CTE, but when the purpose of the CTE is specifically to represent the filtered dataset, placing the `WHERE` condition inside the CTE makes the intermediate result clearer.

### Question 03 — What Was Practiced?

Question 03 focuses on using `ROW_NUMBER()` to number each customer's orders based on `order_date`.

The solution uses:

```sql
ROW_NUMBER() OVER(
    PARTITION BY c.customer_id
    ORDER BY o.order_date, o.order_id
) AS order_by_date
```

The key mental model is:

```text
PARTITION BY
        ↓
"Start numbering again for each customer"

ORDER BY
        ↓
"Decide the order in which each customer's rows are numbered"
```

This produces numbering such as:

```text
Customer 1
Order 101 → 1
Order 102 → 2
Order 105 → 3

Customer 2
Order 103 → 1
Order 106 → 2
```

The important distinction is that `PARTITION BY` determines **when the numbering restarts**, while `ORDER BY` determines **how the rows are ordered before numbering**.

If two orders for the same customer have the same `order_date`, adding `order_id` as a second ordering column can be used as a tie-breaker for deterministic numbering.

### Question 04 — What Was Practiced?

Question 04 focuses on using `ROW_NUMBER()` **without `PARTITION BY`**.

The solution uses:

```sql
ROW_NUMBER() OVER (
    ORDER BY order_date
) AS row_num
```

The key mental model is:

```text
No PARTITION BY
        ↓
Treat all orders as one group
        ↓
Number every order continuously
        ↓
1, 2, 3, 4, ... 60
```

Unlike Question 03, the numbering does **not restart for each customer**.

### Question 03 vs Question 04

```text
Question 03
PARTITION BY customer_id
        ↓
Numbering restarts for each customer

Customer 1 → 1, 2, 3
Customer 2 → 1, 2
Customer 3 → 1, 2, 3


Question 04
No PARTITION BY
        ↓
One continuous sequence across all customers

All customers → 1, 2, 3, 4, 5, ... 60
```

The important lesson is that `PARTITION BY` controls **whether the window calculation restarts for each group**.

Question 04 also reinforces the difference between the `ORDER BY` inside `OVER()` and the final `ORDER BY`:

- `ORDER BY` inside `OVER()` determines how `ROW_NUMBER()` assigns numbers.
- The final `ORDER BY` determines how the query results are displayed.

The final query was:

```sql
SELECT
    order_id,
    customer_id,
    amount,
    order_date,
    ROW_NUMBER() OVER (
        ORDER BY order_date
    ) AS row_num
FROM orders
ORDER BY order_date ASC;
```

### Question 05 — What Was Practiced?

Question 05 focuses on ranking each customer's orders by amount, from highest to lowest, using `RANK()`.

The solution uses:

```sql
RANK() OVER (
    PARTITION BY c.customer_id
    ORDER BY o.amount DESC
) AS amount_rank
```

- `PARTITION BY c.customer_id` starts the ranking separately for each customer.
- `ORDER BY o.amount DESC` ranks the highest order amount first.
- `RANK()` assigns the same rank to tied amounts and skips subsequent rank positions when a tie occurs.

For example, amounts `800, 500, 500, 300` receive ranks `1, 2, 2, 4`.

### `ROW_NUMBER()` vs `RANK()` vs `DENSE_RANK()`

| Amount | `ROW_NUMBER()` | `RANK()` | `DENSE_RANK()` |
| -----: | -------------: | -------: | -------------: |
|    800 |              1 |        1 |              1 |
|    500 |              2 |        2 |              2 |
|    500 |              3 |        2 |              2 |
|    300 |              4 |        4 |              3 |

- `ROW_NUMBER()` gives each row a unique number.
- `RANK()` assigns equal ranks to ties and leaves gaps after ties.
- `DENSE_RANK()` assigns equal ranks to ties without leaving gaps.

### Question 06 — What Was Practiced?

Question 06 focuses on showing every order alongside the total spending for that customer's orders, without using `GROUP BY`.

The solution uses:

```sql
SUM(o.amount) OVER (
    PARTITION BY c.customer_id
) AS customer_total
```

The key mental model is:

```text
PARTITION BY customer_id
        ↓
Calculate a total for each customer
        ↓
Keep every individual order row
        ↓
Repeat that customer's total on each of their orders
```

Unlike `GROUP BY`, which normally returns one row per customer when grouping by customer, the windowed `SUM()` preserves the individual order rows while displaying the customer-level total on each row.

Question 06 also establishes the distinction between a customer total and a running total:

- `SUM(amount) OVER (PARTITION BY customer_id)` calculates the full total for each customer.
- Adding `ORDER BY order_date` inside `OVER()` changes the calculation to a running total, ordered by date.

### Question 07 — What Was Practiced?

Question 07 focuses on calculating each customer's **average order amount** while keeping every individual order visible.

The solution uses:

```sql
AVG(o.amount) OVER (
    PARTITION BY c.customer_id
) AS avg_customer_order_amount
```

The query also casts both `amount` and the calculated average to `DECIMAL(13, 2)` so that the displayed values use two decimal places.

The key mental model is:

```text
PARTITION BY customer_id
        ↓
Calculate the average for each customer
        ↓
Keep every individual order row
        ↓
Repeat that customer's average on each of their orders
```

Unlike a grouped `AVG()` query, the windowed `AVG()` does not collapse the result into one row per customer. It preserves each order and displays the customer's average alongside it.

### Question 08 — What Was Practiced?

Question 08 focuses on calculating each customer's **cumulative spending over time** using a running total.

The solution uses:

```sql
SUM(o.amount) OVER (
    PARTITION BY c.customer_id
    ORDER BY o.order_date, o.order_id
    ROWS BETWEEN UNBOUNDED PRECEDING
             AND CURRENT ROW
) AS cumulative_spending
```

- `PARTITION BY c.customer_id` restarts the running total for each customer.
- `ORDER BY o.order_date, o.order_id` processes each customer's orders chronologically, using `order_id` as a tie-breaker when order dates match.
- `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW` includes every row from the customer's first order through the current order.

The key mental model is:

```text
Start with the customer's first order
        ↓
Add the current order amount
        ↓
Carry the accumulated total forward
        ↓
Restart when the next customer begins
```

The windowed `SUM()` preserves every individual order while displaying the cumulative spending at each point in the customer's order history.

### Question 09 — What Was Practiced?

Question 09 focuses on retrieving each customer's **previous order amount** using `LAG()`.

The solution uses:

```sql
LAG(amount) OVER (
    PARTITION BY customer_id
    ORDER BY order_date, order_id
) AS previous_amount
```

- `LAG(amount)` retrieves the amount from the preceding row in the window.
- `PARTITION BY customer_id` keeps each customer's order history separate.
- `ORDER BY order_date, order_id` defines the chronological sequence and uses `order_id` as a tie-breaker.
- The first order for each customer returns `NULL` because no previous order exists.

The key mental model is:

```text
Separate orders by customer
        ↓
Arrange each customer's orders chronologically
        ↓
Look back one row
        ↓
Return the previous order amount
```

Unlike `GROUP BY`, which aggregates rows into grouped results, `LAG()` preserves every order row and retrieves a value from the preceding row. This makes it useful for comparing transactions across time.

### Question 10 — What Was Practiced?

Question 10 combines a **CTE with `ROW_NUMBER()`** to return only the first order for each customer.

The CTE assigns a row number to each customer's orders:

```sql
WITH ranked_orders AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date ASC, order_id ASC
        ) AS rn
    FROM orders
)
SELECT
    customer_id,
    order_id,
    order_date
FROM ranked_orders
WHERE rn = 1;
```

- `PARTITION BY customer_id` restarts row numbering for each customer.
- `ORDER BY order_date ASC, order_id ASC` places the earliest order first and provides a tie-breaker.
- `ROW_NUMBER()` assigns `1` to the first order in each customer's sequence.
- The outer query filters the CTE using `WHERE rn = 1`.

The key mental model is:

```text
Step 1: Number each customer's orders
        ↓
Step 2: Store the numbered rows in a CTE
        ↓
Step 3: Keep only rows where rn = 1
        ↓
Return the first order for every customer
```

The CTE is needed because the window-function result is calculated in the query's `SELECT` phase and cannot be filtered directly in that same query's `WHERE` clause. The outer query can filter the `rn` value produced by the CTE.

This is a reusable **first-row-per-group** pattern, useful for identifying each customer's first purchase, a user's first login, or an account's earliest transaction.

### Question 11 — What Was Practiced?

Question 11 focuses on returning the **highest-value order for each customer**, while preserving the complete order-level result rather than using `MAX()` with `GROUP BY`.

The solution uses:

```sql
ROW_NUMBER() OVER (
    PARTITION BY c.customer_id
    ORDER BY o.amount DESC, o.order_id ASC
) AS row_num
```

The CTE stores the ranked orders, and the outer query filters for `row_num = 1`.

- `PARTITION BY c.customer_id` ranks each customer's orders separately.
- `ORDER BY o.amount DESC` places the largest order first.
- `o.order_id ASC` provides a deterministic tie-breaker when a customer has orders with equal amounts.
- `WHERE row_num = 1` returns exactly one highest-ranked order per customer.

The key mental model is:

```text
Separate orders by customer
        ↓
Sort each customer's orders from highest to lowest
        ↓
Assign a row number
        ↓
Keep row_num = 1
        ↓
Return the highest order for each customer
```

`ROW_NUMBER()` is appropriate when exactly one order must be returned per customer. If all orders tied for the highest amount were required, `RANK()` or `DENSE_RANK()` over the amount alone would be more appropriate.

### Question 12 — What Was Practiced?

Question 12 focuses on returning the **second order in each customer's amount-ranked list** using `ROW_NUMBER()` and a CTE.

The solution uses:

```sql
ROW_NUMBER() OVER (
    PARTITION BY c.customer_id
    ORDER BY o.amount DESC, o.order_id ASC
) AS row_num
```

The outer query filters for `row_num = 2`.

- `PARTITION BY c.customer_id` restarts numbering for each customer.
- `ORDER BY o.amount DESC` ranks larger orders before smaller orders.
- `o.order_id ASC` breaks ties consistently.
- `WHERE row_num = 2` returns the second row in each customer's sorted order list.

The key mental model is:

```text
Separate orders by customer
        ↓
Sort each customer's orders by amount, highest first
        ↓
Assign a unique row number
        ↓
Keep row_num = 2
        ↓
Return the second order by position
```

**Important distinction:** Because the implementation uses `ROW_NUMBER()`, it returns the second order by position, even if the highest amount is duplicated. It does not necessarily return the second-highest distinct amount. To return every order with the second-highest distinct amount, use `DENSE_RANK()` ordered by `amount DESC` without adding `order_id` to that ranking, then filter for rank `2`.

### Question 13 — What Was Practiced?

Question 13 focuses on identifying orders whose amounts are **greater than their respective customer's average order amount**.

The solution uses a CTE with a windowed `AVG()`:

```sql
WITH customer_avg AS (
    SELECT
        c.customer_id,
        o.order_id,
        o.amount,
        AVG(o.amount) OVER (
            PARTITION BY c.customer_id
        ) AS customer_avg
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
)
SELECT
    customer_id,
    order_id,
    amount,
    customer_avg
FROM customer_avg
WHERE amount > customer_avg;
```

- `AVG(o.amount) OVER (PARTITION BY c.customer_id)` calculates the average order amount separately for each customer.
- The window function preserves every individual order row while adding the customer's average.
- The CTE makes the calculated `customer_avg` available to the outer query.
- `WHERE amount > customer_avg` returns only orders that exceed their customer's average.

The key mental model is:

```text
Calculate each customer's average order amount
        ↓
Keep each order alongside its customer's average
        ↓
Store the result in a CTE
        ↓
Filter where amount > customer_avg
        ↓
Return above-average orders
```

This is a reusable **CTE + Window Function + Filter** pattern for comparing individual records against a group-level benchmark. The outer query is needed because the window-function alias cannot be referenced directly in the `WHERE` clause of the same query that calculates it.

### Question 14 — What Was Practiced?

Question 14 focuses on calculating the **difference between each order and the customer's previous order amount**.

The solution uses `LAG()` twice: once to return the previous amount and again to calculate the difference.

```sql
SELECT
    customer_id,
    order_id,
    amount,
    LAG(amount, 1, 0) OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
    ) AS previous_amount,
    amount - LAG(amount, 1, 0) OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
    ) AS difference
FROM orders
ORDER BY
    customer_id,
    order_date,
    order_id;
```

- `PARTITION BY customer_id` keeps each customer's order history separate.
- `ORDER BY order_date, order_id` defines the chronological order sequence and uses `order_id` as a tie-breaker.
- `LAG(amount, 1, 0)` retrieves the preceding order amount. The third argument, `0`, is the default returned when no previous row exists.
- `amount - previous_amount` calculates the change from the previous order. A positive result means the current order is larger; a negative result means it is smaller.
- The final `ORDER BY` controls how the result rows are displayed.

The key mental model is:

```text
Separate orders by customer
        ↓
Arrange each customer's orders chronologically
        ↓
Retrieve the previous order amount with LAG()
        ↓
Subtract previous_amount from the current amount
        ↓
Display the difference for each order
```

**Important distinction:** Because the query supplies `0` as the default value in `LAG()`, the first order for each customer has `previous_amount = 0`, so its `difference` equals the full current order amount. If the default argument were omitted, the first order's previous amount and difference would be `NULL`.

### Question 15 — What Was Practiced?

Question 15 focuses on returning the **two highest-value orders for every customer**, rather than the two highest-value orders across the entire table.

The solution uses a CTE with `ROW_NUMBER()`:

```sql
WITH RankedOrder AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        amount,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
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
WHERE rn <= 2
ORDER BY customer_id, rn;
```

- `PARTITION BY customer_id` restarts row numbering for each customer.
- `ORDER BY amount DESC` places each customer's highest-value order first.
- `order_date DESC` is the secondary ordering criterion when order amounts are equal.
- `ROW_NUMBER()` assigns a unique position to each order within its customer's partition.
- `WHERE rn <= 2` keeps the first two ranked orders for each customer.
- The final `ORDER BY customer_id, rn` displays each customer's selected orders together in rank order.

The key mental model is:

```text
Separate orders by customer
        ↓
Sort each customer's orders by amount, highest first
        ↓
Assign row numbers within each customer
        ↓
Keep rn <= 2
        ↓
Return up to two highest-value orders per customer
```

**Important distinction:** `PARTITION BY customer_id` makes this a **Top 2 per customer** problem. Without it, `ROW_NUMBER()` would rank all orders together and return only the top two orders overall. Because the implementation uses `ROW_NUMBER()`, it returns at most two rows per customer, even when multiple orders tie. The secondary `order_date DESC` ordering helps determine which tied order is placed first; if both amount and date can tie, adding a unique column such as `order_id` would make the ordering fully deterministic.

### Question 16 — What Was Practiced?

Question 16 focuses on calculating each customer's **cumulative spending as a percentage of their total spending**, for every order in chronological order.

The solution uses a CTE with two windowed `SUM()` calculations:

```sql
WITH CustomerSpending AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        amount,
        SUM(amount) OVER (
            PARTITION BY customer_id
            ORDER BY order_date, order_id
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS running_spending,
        SUM(amount) OVER (
            PARTITION BY customer_id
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
ORDER BY customer_id, order_date, order_id;
```

- `PARTITION BY customer_id` calculates spending separately for each customer.
- `ORDER BY order_date, order_id` processes orders chronologically, using `order_id` as a tie-breaker.
- `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW` makes the first `SUM()` a running total from the customer's first order through the current order.
- The second `SUM(amount) OVER (PARTITION BY customer_id)` calculates the customer's full spending total and repeats it on each order row.
- `running_spending * 100.0 / total_customer_spending` converts the cumulative share into a percentage; `100.0` ensures decimal arithmetic, and `DECIMAL(5, 2)` displays two decimal places.
- The CTE makes both calculated window values available to the outer query, where the percentage is calculated without collapsing the individual order rows.

The key mental model is:

```text
Calculate each customer's running spending
        ↓
Calculate each customer's total spending
        ↓
Divide running spending by total spending
        ↓
Multiply by 100 and round to two decimal places
        ↓
Show the cumulative percentage for every order
```

The running percentage increases as each customer places orders and reaches **100% on that customer's final order**.

### Question 17 — What Was Practiced?

Question 17 focuses on calculating the **percentage change between each order and the customer's previous order amount**.

The solution uses a CTE with `LAG()` to retrieve the previous order amount, then calculates the percentage change in the outer query:

```sql
WITH OrderHistory AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        amount,
        LAG(amount) OVER (
            PARTITION BY customer_id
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
        CAST(previous_amount AS VARCHAR(20)),
        'N/A'
    ) AS previous_amount,
    CASE
        WHEN previous_amount IS NULL OR previous_amount = 0
            THEN 'N/A'
        ELSE CONCAT(
            CAST(
                CAST(
                    (amount - previous_amount) * 100.0 / previous_amount
                    AS DECIMAL(10, 2)
                ) AS VARCHAR(20)
            ),
            '%'
        )
    END AS percentage_change
FROM OrderHistory
ORDER BY customer_id, order_date, order_id;
```

- `PARTITION BY customer_id` keeps each customer's order history separate.
- `ORDER BY order_date, order_id` establishes the chronological sequence and uses `order_id` as a tie-breaker.
- `LAG(amount)` retrieves the previous order amount for the same customer.
- `(amount - previous_amount) * 100.0 / previous_amount` calculates the percentage change from the previous order.
- `NULLIF` is not required here because the `CASE` expression checks for a missing or zero previous amount before performing the division.
- `COALESCE()` displays `N/A` when no previous order exists, while the `CASE` expression displays `N/A` when the previous amount is missing or zero.
- Valid percentage changes are converted to text and displayed with a `%` suffix. Consequently, `previous_amount` and `percentage_change` are display-oriented text columns in this result.

The key mental model is:

```text
Separate orders by customer
        ↓
Arrange each customer's orders chronologically
        ↓
Retrieve the previous amount with LAG()
        ↓
Calculate (current amount - previous amount)
        ÷ previous amount × 100
        ↓
Display the percentage change
```

The first order for each customer has no previous order, so its previous amount and percentage change are displayed as `N/A`. A zero previous amount is also handled as `N/A` to avoid division by zero.

### Question 18 — What Was Practiced?

Question 18 focuses on identifying customers whose **latest order is also their largest order**.

The solution uses two CTEs, each ranking a customer's orders for a different purpose:

```sql
WITH LatestOrders AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        amount,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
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
            PARTITION BY customer_id
            ORDER BY amount DESC, order_date DESC, order_id ASC
        ) AS amount_rank
    FROM orders
)
SELECT
    c.customer_id,
    c.customer_name,
    lo.order_id AS latest_and_largest_order_id,
    lo.order_date,
    lo.amount
FROM LatestOrders lo
JOIN LargestOrders lgo
    ON lo.customer_id = lgo.customer_id
JOIN customers c
    ON lo.customer_id = c.customer_id
WHERE
    lo.date_rank = 1
    AND lgo.amount_rank = 1
    AND lo.order_id = lgo.order_id
ORDER BY c.customer_id;
```

- `LatestOrders` uses `ROW_NUMBER()` to rank each customer's orders by date, newest first.
- `LargestOrders` uses `ROW_NUMBER()` to rank each customer's orders by amount, highest first.
- `PARTITION BY customer_id` restarts each ranking for every customer.
- The secondary ordering columns provide tie-breaking rules.
- The final query joins the two ranked CTEs and returns customers only when the order ranked first by date is also the order ranked first by amount.
- The join to `customers` retrieves the customer's name.

The key mental model is:

```text
CTE 1: Rank each customer's orders by latest date
                    ↓
CTE 2: Rank each customer's orders by largest amount
                    ↓
Keep the first-ranked order from each CTE
                    ↓
Compare their order_id values
                    ↓
Return customers where both order IDs match
```

**SQL Server syntax note:** The uploaded SQL file contains standalone `ORDER BY` clauses inside both CTE definitions. These are not permitted in a CTE unless used with a construct such as `TOP` or `OFFSET`. The ordering is already defined inside each `ROW_NUMBER() OVER()` expression, so remove those two standalone `ORDER BY` clauses. Also include `order_id` in the `LargestOrders` window ordering as shown above to make the ranking deterministic when amount and order date are tied.

This exercise demonstrates how multiple CTEs can separate business logic into clear stages before comparing the results.

---

## Window Functions

Window Functions perform calculations across related rows **without collapsing the result set**.

Example:

```sql
SELECT
    customer_id,
    order_id,
    amount,
    SUM(amount) OVER (
        PARTITION BY customer_id
    ) AS total_spending
FROM orders;
```

This allows the individual orders to remain visible while calculating the customer's total spending.

---

# 📚 Learning Strategy

The problems are intentionally designed to become progressively harder.

For each problem, the preferred approach is:

```text
1. Understand the business requirement
            ↓
2. Describe the solution in plain English
            ↓
3. Break the problem into logical steps
            ↓
4. Identify whether GROUP BY, CTE, Window Function,
   or a combination is required
            ↓
5. Write the SQL
            ↓
6. Test the result
            ↓
7. Review and improve the query
```

The primary goal is **not memorizing SQL syntax**.

The goal is to recognize patterns such as:

```text
"Number rows within each customer"
        ↓
ROW_NUMBER()

"Compare with previous row"
        ↓
LAG()

"Calculate total but keep individual rows"
        ↓
Windowed SUM()

"Find Top N within each group"
        ↓
ROW_NUMBER() + CTE

"Calculate something first, then filter it"
        ↓
CTE + Window Function

"Aggregate first, then rank"
        ↓
CTE + Window Function
```

---

# 🛠️ Technologies

- **Microsoft SQL Server**
- **T-SQL**
- SQL Server Management Studio (SSMS)
- Git
- GitHub

---

# 📈 Project Progress

| Phase                     | Status         |
| ------------------------- | -------------- |
| Database Setup            | ✅ Complete    |
| Schema Creation           | ✅ Complete    |
| Data Insertion            | ✅ Complete    |
| Data Verification         | ✅ Complete    |
| Basic Aggregation         | ✅ Complete    |
| Beginner Question 01      | ✅ Complete    |
| Beginner Question 02      | ✅ Complete    |
| Beginner Question 03      | ✅ Complete    |
| Beginner Question 04      | ✅ Complete    |
| Beginner Question 05      | ✅ Complete    |
| Beginner Question 06      | ✅ Complete    |
| Beginner Question 07      | ✅ Complete    |
| Beginner Question 08      | ✅ Complete    |
| Beginner Question 09      | ✅ Complete    |
| Beginner Question 10      | ✅ Complete    |
| Mid-Level Question 11     | ✅ Complete    |
| Mid-Level Question 12     | ✅ Complete    |
| Mid-Level Question 13     | ✅ Complete    |
| Mid-Level Question 14     | ✅ Complete    |
| Mid-Level Question 15     | ✅ Complete    |
| Mid-Level Question 16     | ✅ Complete    |
| Mid-Level Question 17     | ✅ Complete    |
| Mid-Level Question 18     | ✅ Complete    |
| Mid-Level Questions 19–20 | 🚧 Not Started |

---

# 💡 Skills Demonstrated

By completing this project, the following SQL skills will be demonstrated:

- SQL querying
- Data aggregation
- Common Table Expressions
- Window Functions
- Analytical SQL
- Ranking
- Row comparison
- Running calculations
- Group-level analysis
- Time-based analysis
- Multi-step query design
- T-SQL problem solving

---

## 📌 Current Status

**Database & Data Setup: COMPLETE ✅**

**Beginner Questions 01–10: COMPLETE ✅**

**CTE & Window Function Practice: IN PROGRESS 🚧**

> Next step: Continue with **Question 19 — Monthly Sales + Month-over-Month Change**.
