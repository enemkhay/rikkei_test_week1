/*
-phản hồi khách hàng ảnh hưởng thế nào đến số lượng sản phẩm bán được
-Liệu số lượng review cao thì không cần giảm giá vẫn bán được hàng ?
*/

--phản hồi khách hàng lên từng danh mục
SELECT 
    sub_category,
    CASE 
        WHEN review_count = 0 THEN '0 review'
        WHEN review_count BETWEEN 1 AND 5 THEN '1-5 reviews'
        WHEN review_count BETWEEN 6 AND 20 THEN '6-20 reviews'
        WHEN review_count BETWEEN 21 AND 100 THEN '21-100 reviews'
        ELSE '100+ reviews'
    END AS review_group,
    COUNT(*) AS total_products,
    SUM(quantity_sold) AS total_sold,
    ROUND(AVG(quantity_sold),2) AS avg_sold
FROM products_all
GROUP BY sub_category, review_group
ORDER BY sub_category, review_group;

--Liệu số lượng review cao thì không cần giảm giá vẫn có thể bán được hàng? 
SELECT 
    sub_category,
    CASE 
        WHEN review_count = 0 THEN '0 review'
        WHEN review_count BETWEEN 1 AND 5 THEN '1-5 reviews'
        WHEN review_count BETWEEN 6 AND 20 THEN '6-20 reviews'
        WHEN review_count BETWEEN 21 AND 100 THEN '21-100 reviews'
        ELSE '100+ reviews'
    END AS review_group,
    CASE 
        WHEN discount_rate = 0 THEN 'No discount'
        WHEN discount_rate BETWEEN 1 AND 20 THEN '1-20% discount'
        WHEN discount_rate BETWEEN 21 AND 50 THEN '21-50% discount'
        ELSE '50%+ discount'
    END AS discount_group,
    COUNT(*) AS total_products,
    SUM(quantity_sold) AS total_sold,
    ROUND(AVG(quantity_sold),2) AS avg_sold
FROM products_all
GROUP BY sub_category, review_group, discount_group
ORDER BY sub_category, review_group, discount_group;


--tác động của phản hồi lên logictics
SELECT 
    sub_category,
    fulfillment_type,
    CASE 
        WHEN review_count BETWEEN 0 AND 5 THEN '0-5 reviews'
        WHEN review_count BETWEEN 6 AND 20 THEN '6-20 reviews'
        WHEN review_count BETWEEN 21 AND 100 THEN '21-100 reviews'
        ELSE '100+ reviews'
    END AS review_group,
    SUM(quantity_sold) AS total_sold,
    ROUND(AVG(quantity_sold),2) AS avg_sold
FROM products_all
GROUP BY sub_category, fulfillment_type, review_group
ORDER BY sub_category, fulfillment_type, review_group;

