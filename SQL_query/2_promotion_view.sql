/* 
Phân tích tác động của các chương trình khuyến mãi lên tình hình bán hàng theo từng danh mục:
1. Discount (giảm giá): so sánh nhóm sản phẩm có mức giảm giá cao và thấp.
2. Cashback (hoàn tiền): so sánh sản phẩm có mức hoàn tiền cao và thấp.
3. Pay_later (mua trước trả sau): so sánh sự khác biệt giữa sản phẩm có/không hỗ trợ trả sau.
*/

-- 1. Ảnh hưởng của Discount (giảm giá)
SELECT 
    sub_category,
    CASE 
        WHEN (original_price - price) * 100.0 / NULLIF(original_price,0) >= 10 
             THEN 'high_discount'        -- Giảm giá từ 10% trở lên
        ELSE 'low_discount'             -- Giảm giá dưới 10%
    END AS discount_group,
    COUNT(*) FILTER (WHERE quantity_sold > 0) AS sold_products,   -- Số sản phẩm bán được
    COUNT(*) FILTER (WHERE quantity_sold = 0) AS unsold_products, -- Số sản phẩm không bán được
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent -- % bán được
FROM products_all
GROUP BY sub_category, discount_group
ORDER BY sub_category, discount_group;

-- 2. Ảnh hưởng của Cashback (hoàn tiền)
SELECT 
    sub_category,
    CASE 
        WHEN vnd_cashback >= 1000 THEN 'high_cashback'  -- Hoàn tiền từ 1000 VND trở lên
        ELSE 'low_cashback'                             -- Hoàn tiền thấp hơn 1000 VND
    END AS cashback_group,
    COUNT(*) FILTER (WHERE quantity_sold > 0) AS sold_products,   -- Số sản phẩm bán được
    COUNT(*) FILTER (WHERE quantity_sold = 0) AS unsold_products, -- Số sản phẩm không bán được
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent, -- % bán được
    ROUND(AVG((original_price - price) * 100.0 / NULLIF(original_price,0))::numeric,2) AS avg_discount_rate 
        -- Tính trung bình % giảm giá
FROM products_all
GROUP BY sub_category, cashback_group
ORDER BY sub_category, cashback_group;

-- 3. Ảnh hưởng của Pay Later (mua trước trả sau)
SELECT 
    sub_category,
    pay_later,  -- Có hỗ trợ trả sau (true/false)
    COUNT(*) FILTER (WHERE quantity_sold > 0) AS sold_products,   -- Số sản phẩm bán được
    COUNT(*) FILTER (WHERE quantity_sold = 0) AS unsold_products, -- Số sản phẩm không bán được
    ROUND(100.0 * COUNT(*) FILTER (WHERE quantity_sold > 0) / COUNT(*), 2) AS sold_percent -- % bán được
FROM products_all
GROUP BY sub_category, pay_later
ORDER BY sub_category, pay_later;
