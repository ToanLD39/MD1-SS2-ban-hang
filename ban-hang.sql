CREATE DATABASE LibraryDB;

CREATE SCHEMA sales;

CREATE TABLE sales.Products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0
);

CREATE TABLE sales.Orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    member_id INTEGER REFERENCES library.Members(member_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE sales.OrderDetails (
    order_detail_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES sales.Orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    product_id INTEGER REFERENCES sales.Products(product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    quantity INTEGER NOT NULL
);
