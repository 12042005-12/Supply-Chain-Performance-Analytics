
-- =====================================================
-- SUPPLY CHAIN ANALYTICS
-- FILE: 04_advanced_sql.sql
-- ADVANCED SQL ANALYSIS
-- =====================================================


-- 1. RANK REGIONS BY PROFIT

SELECT
    order_region,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    RANK() OVER (
        ORDER BY SUM(recorded_profit) DESC
    ) AS profit_rank
FROM supply_chain
GROUP BY order_region
ORDER BY profit_rank;


-- 2. RANK PRODUCTS BY PROFIT

SELECT
    product_name,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    DENSE_RANK() OVER (
        ORDER BY SUM(recorded_profit) DESC
    ) AS profit_rank
FROM supply_chain
GROUP BY product_name
ORDER BY profit_rank;


-- 3. TOP 5 PRODUCTS BY REVENUE

SELECT *
FROM (
    SELECT
        product_name,
        ROUND(SUM(sales), 2) AS total_revenue,
        DENSE_RANK() OVER (
            ORDER BY SUM(sales) DESC
        ) AS revenue_rank
    FROM supply_chain
    GROUP BY product_name
) AS ranked_products
WHERE revenue_rank <= 5
ORDER BY revenue_rank;


-- 4. TOP 5 REGIONS BY PROFIT

SELECT *
FROM (
    SELECT
        order_region,
        ROUND(SUM(recorded_profit), 2) AS total_profit,
        DENSE_RANK() OVER (
            ORDER BY SUM(recorded_profit) DESC
        ) AS profit_rank
    FROM supply_chain
    GROUP BY order_region
) AS ranked_regions
WHERE profit_rank <= 5
ORDER BY profit_rank;


-- 5. RUNNING MONTHLY REVENUE

SELECT
    order_month,
    total_revenue,
    ROUND(
        SUM(total_revenue) OVER (
            ORDER BY month_date
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS cumulative_revenue
FROM (
    SELECT
        DATE_TRUNC('month', order_date) AS month_date,
        TO_CHAR(order_date, 'YYYY-MM') AS order_month,
        SUM(sales) AS total_revenue
    FROM supply_chain
    GROUP BY DATE_TRUNC('month', order_date),
             TO_CHAR(order_date, 'YYYY-MM')
) AS monthly_sales
ORDER BY month_date;


-- 6. REGION PROFITABILITY CATEGORY COMPARISON

SELECT
    order_region,
    category_name,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    ROUND(
        SUM(recorded_profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin,
    DENSE_RANK() OVER (
        PARTITION BY order_region
        ORDER BY SUM(recorded_profit) DESC
    ) AS category_profit_rank
FROM supply_chain
GROUP BY order_region, category_name
ORDER BY order_region, category_profit_rank;


-- 7. SHIPPING MODE RANKING WITHIN EACH REGION

WITH region_shipping AS (
    SELECT
        order_region,
        shipping_mode,
        COUNT(DISTINCT order_id) AS total_orders,
        COUNT(DISTINCT order_id) FILTER (
            WHERE delivery_performance = 'Delayed'
        ) AS delayed_orders
    FROM supply_chain
    WHERE delivery_performance <> 'Canceled'
    GROUP BY order_region, shipping_mode
)
SELECT
    order_region,
    shipping_mode,
    total_orders,
    delayed_orders,
    ROUND(
        delayed_orders * 100.0 /
        NULLIF(total_orders, 0), 2
    ) AS delay_rate,
    RANK() OVER (
        PARTITION BY order_region
        ORDER BY
        delayed_orders * 100.0 /
        NULLIF(total_orders, 0) DESC
    ) AS delay_rank
FROM region_shipping
ORDER BY order_region, delay_rank;


-- 8. ORDERS WITH HIGH DELIVERY DELAYS

SELECT DISTINCT
    order_id,
    order_region,
    shipping_mode,
    delivery_delay,
    delivery_performance
FROM supply_chain
WHERE delivery_performance = 'Delayed'
  AND delivery_delay >= 2
ORDER BY delivery_delay DESC;


-- 9. OVERALL DELIVERY STATUS DISTRIBUTION

SELECT
    delivery_performance,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        COUNT(DISTINCT order_id) * 100.0 /
        NULLIF(
            (SELECT COUNT(DISTINCT order_id)
             FROM supply_chain), 0
        ), 2
    ) AS percentage
FROM supply_chain
GROUP BY delivery_performance
ORDER BY total_orders DESC;


-- 10. REVENUE CONTRIBUTION BY REGION

SELECT
    order_region,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(
        SUM(sales) * 100.0 /
        NULLIF(
            (SELECT SUM(sales) FROM supply_chain), 0
        ), 2
    ) AS revenue_contribution_percentage
FROM supply_chain
GROUP BY order_region
ORDER BY total_revenue DESC;


-- 11. PROFIT CONTRIBUTION BY CATEGORY

SELECT
    category_name,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    ROUND(
        SUM(recorded_profit) * 100.0 /
        NULLIF(
            (SELECT SUM(recorded_profit) FROM supply_chain), 0
        ), 2
    ) AS profit_contribution_percentage
FROM supply_chain
GROUP BY category_name
ORDER BY total_profit DESC;


-- 12. COMPARE ACTUAL AND SCHEDULED SHIPPING DAYS

SELECT
    shipping_mode,
    ROUND(AVG(actual_shipping_days), 2) AS avg_actual_days,
    ROUND(AVG(scheduled_shipping_days), 2) AS avg_scheduled_days,
    ROUND(AVG(delivery_delay), 2) AS avg_delay_days
FROM supply_chain
WHERE delivery_performance <> 'Canceled'
GROUP BY shipping_mode
ORDER BY avg_delay_days DESC;
