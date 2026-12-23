CREATE DATABASE sales ;
USE sales ;

CREATE TABLE products (
	product_id INT, 
    product_Name VARCHAR(25),
    Product_Price DECIMAL(10,2)
) ;

ALTER TABLE products ADD COLUMN Category VARCHAR(25) ;
ALTER TABLE products DROP COLUMN Category ;
ALTER TABLE products MODIFY COLUMN id CHAR(7) ;
ALTER TABLE products RENAME COLUMN product_id TO id ;

-- insert command
INSERT INTO products (id, product_Name, Product_Price) 
VALUES ("anb26", "Laptop", 50000.00) ;

INSERT INTO products (id, product_Name, Product_Price) 
VALUES 
("anb21", "Pencil", 10.00),
("fnb11", "Chair", 1700.00) ;

-- SELECT --> * All
SELECT * FROM products;

UPDATE products
SET product_Name = "Charger" 
WHERE id = "fnb11" ;

UPDATE products 
SET Product_Price = 500.00 ;

-- id --> fnb11 --> anb18
UPDATE products 
SET id = "anb18"
WHERE id = "fnb11" ;

DELETE FROM products
WHERE id = "anb21" ;

DROP TABLE products ; 
