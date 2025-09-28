-- Create tables for different product categories

-- Backpacks
CREATE TABLE products_backpacks (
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
    quantity_sold BIGINT
);

-- Fashion
CREATE TABLE products_fashion (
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
    quantity_sold BIGINT
);

-- Men Bags
CREATE TABLE products_men_bags (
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
    quantity_sold BIGINT
);

-- Men Shoes
CREATE TABLE products_men_shoes (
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
    quantity_sold BIGINT
);

-- Women Bags
CREATE TABLE products_women_bags (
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
    quantity_sold BIGINT
);

-- Women Shoes
CREATE TABLE products_women_shoes (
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
    quantity_sold BIGINT
);
