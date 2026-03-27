-- 1. Create table products (id, name, price)
CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2)
);

-- 2. Add a new column stock INT
ALTER TABLE products
ADD stock INT;

-- 3. Rename column price to unit_price
ALTER TABLE products
RENAME COLUMN price TO unit_price;

-- 4. Insert 5 products into the table
INSERT INTO products (id, name, unit_price, stock) VALUES
(1, 'Laptop', 75000.00, 10),
(2, 'Mobile', 25000.00, 20),
(3, 'Headphones', 2000.00, 50),
(4, 'Keyboard', 1500.00, 30),
(5, 'Mouse', 800.00, 40);

-- 5. Update the stock of one product
UPDATE products
SET stock = 25
WHERE id = 2;

-- 6. Delete one product from the table
DELETE FROM products
WHERE id = 5;