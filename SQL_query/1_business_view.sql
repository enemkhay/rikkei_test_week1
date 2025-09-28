/* 
Phân tích mô tả dữ liệu sản phẩm
- Xem tổng số sản phẩm và số lượng danh mục có trong dữ liệu
- Kiểm tra số lượng bán ra và tỷ lệ sản phẩm không bán được
- Tính doanh thu theo từng danh mục để tìm danh mục mang lại nhiều tiền nhất
*/

-- Tổng số lượng bán ra và tỷ lệ sản phẩm không bán được
SELECT 
    SUM(quantity_sold) AS total_sold_units,
    SUM(CASE WHEN quantity_sold = 0 THEN 1 ELSE 0 END) AS unsold_products,
    ROUND(100.0 * SUM(CASE WHEN quantity_sold = 0 THEN 1 ELSE 0 END) / COUNT(*), 2) AS unsold_rate
FROM products_all;

-- Doanh thu theo danh mục (sắp xếp từ cao đến thấp)
SELECT 
    sub_category,
    SUM(price * quantity_sold) AS total_revenue
FROM products_all
GROUP BY sub_category
ORDER BY total_revenue DESC;





