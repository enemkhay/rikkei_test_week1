/* 
-Tác động của các chương trình khuyến mãi thế nào lên các danh mục 
*/

--yếu tố discount
SELECT 
    sub_category,
    CASE 
        WHEN (original_price - price) * 100.0 / NULLIF(original_price,0) >= 10 
             THEN 'high_discount'
        ELSE 'low_discount'
    END AS discount_group,
    COUNT(*) FILTER (WHERE quantity_sold > 0) AS sold_products,
    COUNT(*) FILTER (WHERE quantity_sold = 0) AS unsold_products,
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent
FROM products_all
GROUP BY sub_category, discount_group
ORDER BY sub_category, discount_group;


--yếu tố cashback 
SELECT 
    sub_category,
    CASE 
        WHEN vnd_cashback >= 1000 THEN 'high_cashback'
        ELSE 'low_cashback'
    END AS cashback_group,
    COUNT(*) FILTER (WHERE quantity_sold > 0) AS sold_products,
    COUNT(*) FILTER (WHERE quantity_sold = 0) AS unsold_products,
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent,
    ROUND(AVG((original_price - price) * 100.0 / NULLIF(original_price,0))::numeric,2) AS avg_discount_rate
FROM products_all
GROUP BY sub_category, cashback_group
ORDER BY sub_category, cashback_group;


--yếu tố pay_later
SELECT 
    sub_category,
    pay_later,
    COUNT(*) FILTER (WHERE quantity_sold > 0) AS sold_products,
    COUNT(*) FILTER (WHERE quantity_sold = 0) AS unsold_products,
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent
FROM products_all
GROUP BY sub_category, pay_later
ORDER BY sub_category, pay_later;






