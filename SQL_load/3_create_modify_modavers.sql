-- Load data into individual product tables from CSV files
COPY products_backpacks
FROM 'C:\rikkei_test_week1\dataset\products_backpacks_suitcases.csv'
DELIMITER ',' CSV HEADER;

COPY products_fashion
FROM 'C:\rikkei_test_week1\dataset\products_fashion_accessories.csv'
DELIMITER ',' CSV HEADER;

COPY products_men_bags
FROM 'C:\rikkei_test_week1\dataset\products_men_bags.csv'
DELIMITER ',' CSV HEADER;

COPY products_men_shoes
FROM 'C:\rikkei_test_week1\dataset\products_men_shoes.csv'
DELIMITER ',' CSV HEADER;

COPY products_women_bags
FROM 'C:\rikkei_test_week1\dataset\products_women_bags.csv'
DELIMITER ',' CSV HEADER;

COPY products_women_shoes
FROM 'C:\rikkei_test_week1\dataset\products_women_shoes.csv'
DELIMITER ',' CSV HEADER;




    