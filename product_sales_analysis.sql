CREATE DATABASE ProductSalesDB;
CREATE SCHEMA sales;

CREATE TABLE sales.products
(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price NUMERIC(10,2) NOT NULL
);

CREATE TABLE sales.order_details
(
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    CONSTRAINT fk_order_details_products FOREIGN KEY(product_id) references sales.products(id)
);


INSERT INTO sales.products
(
    name,
    category,
    price
)
VALUES
    ('Laptop Dell', 'Electronics', 25000000),
    ('IPhone 15', 'Electronics', 30000000),
    ('Ban Hoc', 'Furniture', 5000000),
    ('Ghe Xoay', 'Furniture', 3000000),
    ('Sach SQL', 'Books', 200000);

INSERT INTO sales.order_details
(
    order_id,
    product_id,
    quantity
)
VALUES
    (1, 1, 2),
    (1, 2, 1),
    (2, 3, 5),
    (3, 4, 8),
    (4, 5, 50);

SELECT
    id,
    name,
    category,
    price
FROM sales.products;

SELECT
    id,
    order_id,
    product_id,
    quantity
FROM sales.order_details;

SELECT
    p.name AS product_name,
    SUM(p.price * od.quantity) AS total_sales
FROM sales.products AS p
         INNER JOIN sales.order_details AS od ON p.id = od.product_id
GROUP BY
    p.id,
    p.name
ORDER BY
    total_sales DESC;

SELECT
    p.category,
    AVG(p.price * od.quantity) AS average_revenue
FROM sales.products AS p
         INNER JOIN sales.order_details AS od ON p.id = od.product_id
GROUP BY
    p.category
ORDER BY
    average_revenue DESC;

SELECT
    p.category,
    AVG(p.price * od.quantity) AS average_revenue
FROM sales.products AS p
         INNER JOIN sales.order_details AS od ON p.id = od.product_id
GROUP BY
    p.category
HAVING
    AVG(p.price * od.quantity) > 20000000
ORDER BY
    average_revenue DESC;

SELECT
    product_name,
    total_sales
FROM
    (
        SELECT
            p.name AS product_name,
            SUM(p.price * od.quantity) AS total_sales
        FROM sales.products AS p
                 INNER JOIN sales.order_details AS od ON p.id = od.product_id
        GROUP BY
            p.id,
            p.name
    ) AS product_revenue
WHERE
    total_sales >
    (
        SELECT
            AVG(product_total)
        FROM
            (
                SELECT
                    SUM(p.price * od.quantity) AS product_total
                FROM sales.products AS p
                         INNER JOIN sales.order_details AS od ON p.id = od.product_id
                GROUP BY
                    p.id
            ) AS average_table
    );

SELECT
    p.name AS product_name,
    COALESCE(SUM(od.quantity), 0) AS total_quantity_sold
FROM sales.products AS p
         LEFT JOIN sales.order_details AS od ON p.id = od.product_id
GROUP BY
    p.id,
    p.name
ORDER BY
    total_quantity_sold DESC;
