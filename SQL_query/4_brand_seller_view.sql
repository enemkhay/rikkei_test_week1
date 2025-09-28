/* 
-Nếu logistics tốt thì danh mục không cần giảm giá vẫn có thể bán được hàng phải không? 
-Nếu giảm giá cao mà không có hình ảnh/video tốt thì vẫn khó bán?
-Brand tốt thì khuyến mãi thấp vẫn bán được
*/

--Nếu logistics tốt thì danh mục không cần giảm giá vẫn có thể bán được hàng phải không? 
SELECT 
    sub_category,
    fulfillment_type,
    CASE 
        WHEN (original_price - price) * 100.0 / NULLIF(original_price,0) >= 10 THEN 'high_discount'
        ELSE 'low_discount'
    END AS discount_group,
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent,
    ROUND(AVG(rating_average)::numeric, 2) AS avg_rating
FROM products_all
GROUP BY sub_category, fulfillment_type, discount_group
ORDER BY sub_category, fulfillment_type, discount_group;


---Nếu giảm giá cao mà không có hình ảnh/video tốt thì vẫn khó bán?
SELECT 
    sub_category,
    fulfillment_type,
    has_video,
    CASE 
        WHEN number_of_images >= 5 THEN '5+ images' ELSE '<5 images' 
    END AS image_group,
    COUNT(*) FILTER (WHERE quantity_sold > 0) AS sold_products,       -- số sản phẩm bán được
    COUNT(*) FILTER (WHERE quantity_sold = 0) AS unsold_products,     -- số sản phẩm không bán được
    COUNT(*) AS total_products,                                       -- tổng số sản phẩm
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent
FROM products_all
GROUP BY sub_category, fulfillment_type, has_video, image_group
ORDER BY sub_category, sold_percent DESC;



---Brand tốt thì khuyến mãi thấp vẫn bán được
SELECT 
    sub_category,
    is_branded,
    CASE 
        WHEN (original_price - price) * 100.0 / NULLIF(original_price,0) >= 10 THEN 'high_discount'
        ELSE 'low_discount'
    END AS discount_group,
    COUNT(*) FILTER (WHERE quantity_sold > 0) AS sold_products,
    COUNT(*) FILTER (WHERE quantity_sold = 0) AS unsold_products,
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent
FROM products_all
GROUP BY sub_category, is_branded, discount_group
ORDER BY sub_category, is_branded, discount_group;

SELECT 
    sub_category,
    is_branded,
    pay_later,
    COUNT(*) FILTER (WHERE quantity_sold > 0) AS sold_products,
    COUNT(*) FILTER (WHERE quantity_sold = 0) AS unsold_products,
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent,
    ROUND(AVG(price)::numeric, 2) AS avg_price
FROM products_all
GROUP BY sub_category, is_branded, pay_later
ORDER BY sub_category, is_branded, pay_later;


