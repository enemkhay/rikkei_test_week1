/*
Phân tích mô tả các sản phẩm
 -Vì sao các sản phẩm lại không bán được 
*/

-- Tổng số sản phẩm, số danh mục
SELECT 
    COUNT(*) AS total_products,
    COUNT(DISTINCT sub_category) AS total_sub_categories
FROM products_all;

-- Tổng số lượng bán và tỷ lệ sản phẩm không bán
SELECT 
    SUM(quantity_sold) AS total_sold_units,
    SUM(CASE WHEN quantity_sold = 0 THEN 1 ELSE 0 END) AS unsold_products,
    ROUND(100.0 * SUM(CASE WHEN quantity_sold = 0 THEN 1 ELSE 0 END) / COUNT(*), 2) AS unsold_rate
FROM products_all;


-- Tổng doanh thu theo danh mục
SELECT 
    sub_category,
    SUM(price * quantity_sold) AS total_revenue
FROM products_all
GROUP BY sub_category
ORDER BY total_revenue DESC;




