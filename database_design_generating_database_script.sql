DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS product;

CREATE TABLE customers (
  id INT PRIMARY KEY,
  username VARCHAR(50) NOT NULL,
  email VARCHAR(100) NULL,
  password VARCHAR(255) NOT NULL
);

CREATE TABLE product (
  id INT PRIMARY KEY,
  product_name VARCHAR(50) NOT NULL,
  price DECIMAL(10,2)
);

CREATE TABLE orders (
  id INT PRIMARY KEY,
  customer_id INT,
  product_id INT,
  order_price DECIMAL(10,2),
  FOREIGN KEY (customer_id) REFERENCES customers(id),
  FOREIGN KEY (product_id) REFERENCES product(id)
);



INSERT INTO customers (id, username, email, password) VALUES
(1, 'john_doe', 'john@email.com', 'password'),
(2, 'jane_smith', 'jane@email.com', 'password'),
(3, 'mike_jones', NULL, 'password');

INSERT INTO product (id, product_name, price) VALUES
(1, 'Laptop', 999.99),
(2, 'Headphones', 199.99),
(3, 'Mouse', 49.99),
(4, 'Keyboard', 89.99);

INSERT INTO orders (id, customer_id, product_id, order_price) VALUES
(1, 1, 1, 99.99),
(2, 1, 3, 49.99),
(3, 2, 2, 199.99),
(4, 3, 4, 149.99),
(5, 2, 1, 249.99);