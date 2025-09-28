/* 
-Tác động của các chiến dịch marketing ảnh hưởng thế nào lên từng danh mục
-Chât lượng sản phẩm và người bán ảnh hưởng thế nào lên từng danh mục
*/

-- Marketing
SELECT 
    sub_category,
    CASE WHEN number_of_images >= 5 THEN '5+ images' ELSE '<5 images' END AS image_group,
    has_video,
    COUNT(*) FILTER (WHERE quantity_sold > 0) AS sold_products,
    COUNT(*) FILTER (WHERE quantity_sold = 0) AS unsold_products,
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent
FROM products_all
GROUP BY sub_category, image_group, has_video
ORDER BY sub_category, image_group, has_video;

--yếu tố brand
SELECT 
    sub_category,
    is_branded,
    COUNT(*) FILTER (WHERE quantity_sold > 0) AS sold_products,
    COUNT(*) FILTER (WHERE quantity_sold = 0) AS unsold_products,
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent,
    ROUND(AVG(price)::numeric, 2) AS avg_price
FROM products_all
GROUP BY sub_category, is_branded
ORDER BY sub_category, is_branded;

--yếu tố seller 
SELECT 
    sub_category,
    current_seller,
    COUNT(*) AS total_products,
    COUNT(*) FILTER (WHERE quantity_sold > 0) AS sold_products,
    COUNT(*) FILTER (WHERE quantity_sold = 0) AS unsold_products,
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent
FROM products_all
GROUP BY sub_category, current_seller
HAVING COUNT(*) >= 20   
ORDER BY sub_category, sold_percent DESC;

--Logistics
SELECT 
    sub_category,
    fulfillment_type,
    ROUND(AVG(rating_average)::numeric, 2) AS avg_rating,
    ROUND(AVG(review_count)::numeric, 2) AS avg_reviews,
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent
FROM products_all
GROUP BY sub_category, fulfillment_type
ORDER BY sub_category, avg_rating DESC;
