


-- 1. OVERALL BUSINESS PERFORMANCE

SELECT
    COUNT(*) AS total_order_items,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT order_region) AS total_regions,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    ROUND(
        SUM(recorded_profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin
FROM supply_chain;


-- 2. REGIONAL SALES AND PROFITABILITY

SELECT
    order_region,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    ROUND(
        SUM(recorded_profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin
FROM supply_chain
GROUP BY order_region
ORDER BY total_revenue DESC;


-- 3. REGIONAL DELIVERY PERFORMANCE

SELECT
    order_region,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT order_id) FILTER (
        WHERE delivery_performance = 'Delayed'
    ) AS delayed_orders,
    ROUND(
        COUNT(DISTINCT order_id) FILTER (
            WHERE delivery_performance = 'Delayed'
        ) * 100.0 /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS delay_rate,
    ROUND(AVG(delivery_delay), 2) AS average_delay_days
FROM supply_chain
WHERE delivery_performance <> 'Canceled'
GROUP BY order_region
ORDER BY delay_rate DESC;


-- 4. SHIPPING MODE PERFORMANCE

SELECT
    shipping_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT order_id) FILTER (
        WHERE delivery_performance = 'Delayed'
    ) AS delayed_orders,
    ROUND(
        COUNT(DISTINCT order_id) FILTER (
            WHERE delivery_performance = 'Delayed'
        ) * 100.0 /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS delay_rate,
    ROUND(AVG(delivery_delay), 2) AS average_delay_days
FROM supply_chain
WHERE delivery_performance <> 'Canceled'
GROUP BY shipping_mode
ORDER BY delay_rate DESC;


-- 5. REGIONAL SHIPPING MODE COMPARISON

WITH order_delivery AS (
    SELECT DISTINCT
        order_id,
        order_region,
        shipping_mode,
        delivery_performance
    FROM supply_chain
)
SELECT
    order_region,
    shipping_mode,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE delivery_performance = 'Delayed'
    ) AS delayed_orders,
    ROUND(
        COUNT(*) FILTER (
            WHERE delivery_performance = 'Delayed'
        ) * 100.0 /
        NULLIF(COUNT(*), 0), 2
    ) AS delay_rate
FROM order_delivery
WHERE delivery_performance <> 'Canceled'
GROUP BY order_region, shipping_mode
ORDER BY delay_rate DESC;


-- 6. SHIPPING MODE SUMMARY ACROSS ALL REGIONS

WITH order_delivery AS (
    SELECT DISTINCT
        order_id,
        order_region,
        shipping_mode,
        delivery_performance
    FROM supply_chain
)
SELECT
    shipping_mode,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE delivery_performance = 'Delayed'
    ) AS delayed_orders,
    ROUND(
        COUNT(*) FILTER (
            WHERE delivery_performance = 'Delayed'
        ) * 100.0 /
        NULLIF(COUNT(*), 0), 2
    ) AS overall_delay_rate,
    COUNT(DISTINCT order_region) AS regions_served
FROM order_delivery
WHERE delivery_performance <> 'Canceled'
GROUP BY shipping_mode
ORDER BY overall_delay_rate DESC;


-- 7. CATEGORY SALES AND PROFITABILITY

SELECT
    category_name,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    ROUND(
        SUM(recorded_profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin
FROM supply_chain
GROUP BY category_name
ORDER BY total_revenue DESC;


-- 8. CATEGORY PROFIT MARGIN RANKING

SELECT
    category_name,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    ROUND(
        SUM(recorded_profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin,
    DENSE_RANK() OVER (
        ORDER BY
        SUM(recorded_profit) * 100.0 /
        NULLIF(SUM(sales), 0) DESC
    ) AS margin_rank
FROM supply_chain
GROUP BY category_name
ORDER BY margin_rank;


-- 9. CATEGORY DELIVERY PERFORMANCE

SELECT
    category_name,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT order_id) FILTER (
        WHERE delivery_performance = 'Delayed'
    ) AS delayed_orders,
    ROUND(
        COUNT(DISTINCT order_id) FILTER (
            WHERE delivery_performance = 'Delayed'
        ) * 100.0 /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS delay_rate
FROM supply_chain
WHERE delivery_performance <> 'Canceled'
GROUP BY category_name
ORDER BY delay_rate DESC;


-- 10. PRODUCT SALES AND PROFITABILITY

SELECT
    product_name,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    ROUND(
        SUM(recorded_profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin
FROM supply_chain
GROUP BY product_name
ORDER BY total_profit DESC;


-- 11. MONTHLY SALES AND PROFIT ANALYSIS

SELECT
    TO_CHAR(order_date, 'YYYY-MM') AS order_month,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    ROUND(
        SUM(recorded_profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin
FROM supply_chain
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY order_month;


-- 12. MONTH-OVER-MONTH REVENUE GROWTH

SELECT
    order_month,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(previous_month_revenue, 2) AS previous_month_revenue,
    ROUND(
        (total_revenue - previous_month_revenue) * 100.0 /
        NULLIF(previous_month_revenue, 0), 2
    ) AS revenue_growth_percentage
FROM (
    SELECT
        DATE_TRUNC('month', order_date) AS month_date,
        TO_CHAR(
            DATE_TRUNC('month', order_date), 'YYYY-MM'
        ) AS order_month,
        SUM(sales) AS total_revenue,
        LAG(SUM(sales)) OVER (
            ORDER BY DATE_TRUNC('month', order_date)
        ) AS previous_month_revenue
    FROM supply_chain
    GROUP BY DATE_TRUNC('month', order_date)
) AS monthly_trends
ORDER BY month_date;


-- 13. PRODUCT LOSS ANALYSIS

SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    ROUND(
        SUM(recorded_profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin
FROM supply_chain
GROUP BY product_name
HAVING SUM(recorded_profit) < 0
ORDER BY total_profit ASC;


-- 14. CUSTOMER SEGMENT PERFORMANCE

SELECT
    customer_segment,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    ROUND(
        SUM(recorded_profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin
FROM supply_chain
GROUP BY customer_segment
ORDER BY total_revenue DESC;


-- 15. MARKET PERFORMANCE

SELECT
    market,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(recorded_profit), 2) AS total_profit,
    ROUND(
        SUM(recorded_profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin
FROM supply_chain
GROUP BY market
ORDER BY total_revenue DESC;
