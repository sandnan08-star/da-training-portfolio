
CREATE TABLE products_sandbox AS SELECT * FROM products;

----------------------------------------------------------------
INSERT into products_sandbox 
(product_id, product_name, category, list_price, unit_cost )
VALUES (99999, 'Test Product', 'Test Cat', 10.99, 5.99);

select * from products_sandbox where product_id = 99999;
----------------------------------------------------------------

update products_sandbox
SET list_price = 11.99
WHERE product_id = 99999;

select * from products_sandbox where product_id = 99999;
----------------------------------------------------------------

DELETE FROM products_sandbox
WHERE product_id = 99999;

select * from products_sandbox where product_id = 99999;
----------------------------------------------------------------