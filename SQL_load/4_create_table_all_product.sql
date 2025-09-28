-- Create a consolidated table for all products with sub-category information
CREATE TABLE products_all (
    id BIGINT,
    name TEXT,
    description TEXT,
    original_price BIGINT,
    price BIGINT,
    fulfillment_type TEXT,
    brand TEXT,
    review_count BIGINT,
    rating_average DOUBLE PRECISION,
    favourite_count BIGINT,
    pay_later BOOLEAN,
    current_seller TEXT,
    date_created BIGINT,
    number_of_images BIGINT,
    vnd_cashback BIGINT,
    has_video BOOLEAN,
    category TEXT,
    quantity_sold BIGINT,
    sub_category TEXT,
    PRIMARY KEY (id, sub_category)
);

-- Insert data into the consolidated table
INSERT INTO products_all
SELECT p.*, 'backpacks' AS sub_category FROM products_backpacks p
UNION ALL
SELECT p.*, 'fashion' AS sub_category FROM products_fashion p
UNION ALL
SELECT p.*, 'men_bags' AS sub_category FROM products_men_bags p
UNION ALL
SELECT p.*, 'men_shoes' AS sub_category FROM products_men_shoes p
UNION ALL
SELECT p.*, 'women_bags' AS sub_category FROM products_women_bags p
UNION ALL
SELECT p.*, 'women_shoes' AS sub_category FROM products_women_shoes p
ON CONFLICT (id, sub_category) DO NOTHING;

-- Create new feature 
UPDATE products_all
SET discount_rate = 
    ROUND(((original_price - price) * 100.0) / original_price, 2)
WHERE original_price > 0;

ALTER TABLE products_all ADD COLUMN is_branded BOOLEAN;
UPDATE products_all SET is_branded = ( brand != 'OEM');


-- Delete null
DELETE FROM products_all
WHERE id IS NULL
   OR fulfillment_type IS NULL
   OR brand IS NULL;

