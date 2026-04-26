DROP DATABASE IF EXISTS shop_db;
CREATE DATABASE shop_db;
USE shop_db;

CREATE TABLE customers (
    customer_id  INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(40) NOT NULL,
    email VARCHAR(40) UNIQUE NOT NULL,
    phone VARCHAR(40),
    city VARCHAR(40),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id   INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
    product_id   INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(40) NOT NULL,
    category_id  INT,
    price DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_price DECIMAL(10, 2),
    status VARCHAR(40) DEFAULT 'pending',
    address TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    price      DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10, 2) NOT NULL,
    payment_method VARCHAR(40),
    status VARCHAR(30) DEFAULT 'pending',
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO categories (category_name) VALUES
('Electronics'),
('Clothes'),
('Makeup');

INSERT INTO customers (name, email, phone, city) VALUES
('Ali',    'ali@gmail.com',   '03637383737', 'Lahore'),
('Ahmed',  'ahmed@gmail.com', '0373737337',  'chunian'),
('Ayesha', 'aysha@gmail.com', '03378373837', 'multan');

INSERT INTO products (product_name, category_id, price, stock) VALUES
('Iphone',  1, 5000,  5),
('Shirt',   2, 5000,  10),
('Makeup',  3, 19000, 20),
('Perfume', 3, 35009, 50);

INSERT INTO orders (customer_id, total_price, status, address) VALUES
(1, 5000,  'confirmed', 'House No 05 Gulberg, Lahore'),
(2, 19000, 'confirmed', 'Chunian City'),
(3, 35009, 'confirmed', 'Multan Road');

INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 5000),
(1, 3, 1, 5000),
(2, 3, 1, 19000),
(3, 4, 1, 35009);

INSERT INTO payments (order_id, amount, payment_method, status) VALUES
(1, 5000,  'easypaisa', 'success'),
(2, 19000, 'jazzcash',  'success'),
(3, 35009, 'easypaisa', 'success');

SELECT * FROM customers;

SELECT product_name, price, stock
FROM products;

SELECT product_name, price
FROM products
WHERE category_id = 1;

SELECT
    products.product_name,
    categories.category_name,
    products.price
FROM products
JOIN categories ON products.category_id = categories.category_id;

SELECT
    orders.order_id,
    orders.order_date,
    orders.total_price,
    orders.status
FROM orders
WHERE customer_id = 1;

SELECT
    orders.order_id,
    customers.name AS customer_name,
    products.product_name,
    order_items.quantity,
    order_items.price
FROM orders
JOIN customers   ON orders.customer_id      = customers.customer_id
JOIN order_items ON orders.order_id         = order_items.order_id
JOIN products    ON order_items.product_id  = products.product_id;

SELECT
    products.product_name,
    SUM(order_items.quantity) AS total_sold,
    SUM(order_items.quantity * order_items.price) AS total_revenue
FROM order_items
JOIN products ON order_items.product_id = products.product_id
GROUP BY products.product_id, products.product_name;

SELECT product_name, stock, price
FROM products
WHERE stock < 10;

SELECT
    products.product_name,
    SUM(order_items.quantity) AS total_sold
FROM order_items
JOIN products ON order_items.product_id = products.product_id
GROUP BY products.product_id, products.product_name
ORDER BY total_sold DESC
LIMIT 1;

SELECT SUM(amount) AS total_revenue
FROM payments
WHERE status = 'success';