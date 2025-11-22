CREATE SCHEMA IF NOT EXISTS `LibraryManagement`;
USE LibraryManagement;
-- 1
CREATE TABLE IF NOT EXISTS `authors` ( 
  author_id INT AUTO_INCREMENT PRIMARY KEY,
  author_name VARCHAR(50) NOT NULL
);
CREATE TABLE IF NOT EXISTS `genres` ( 
  genre_id INT AUTO_INCREMENT PRIMARY KEY,
  genre_name VARCHAR(50) NOT NULL
);
CREATE TABLE IF NOT EXISTS `books` (
  book_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(50) NOT NULL,
  publication_year YEAR,
  author_id INT NOT NULL,
  genre_id INT NOT NULL,
  FOREIGN KEY (author_id) REFERENCES authors(author_id),
  FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);
CREATE TABLE IF NOT EXISTS `users` ( 
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL,
  email VARCHAR(50) NOT NULL
);
CREATE TABLE IF NOT EXISTS `borrowed_books` (
  borrow_id INT AUTO_INCREMENT PRIMARY KEY,
  book_id INT NOT NULL,
  user_id INT NOT NULL,
  borrow_date DATE,
  return_date DATE,
  FOREIGN KEY (book_id) REFERENCES books(book_id),
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 2
INSERT INTO authors(author_name) VALUES ('Den Brown'), ('Paolo Koelio');
INSERT INTO genres(genre_name) VALUES ('Detective'), ('Roman');
INSERT INTO books(title, publication_year, author_id, genre_id) VALUES ('Angels and Demons', 2003, 1, 1), ('Alchemic', 2005, 2, 2);
INSERT INTO users (username, email) VALUES ('Oleksandr_K', 'oleksandr.k@example.com'), ('Iryna_V', 'iryna.v@example.com');
INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES (1, 1, '2025-10-15', NULL), (2, 2, '2025-10-01', '2025-10-20');

-- 3
USE hw03;
SELECT * FROM order_details AS od
INNER JOIN orders AS o ON od.order_id = o.id
INNER JOIN products AS pr ON od.product_id = pr.id
INNER JOIN customers AS cs ON o.customer_id = cs.id
INNER JOIN categories AS ct ON pr.category_id = ct.id
INNER JOIN employees AS em ON o.employee_id = em.employee_id
INNER JOIN shippers AS sh ON o.shipper_id = sh.id
INNER JOIN suppliers AS sp ON pr.supplier_id = sp.id;

-- 4_1
USE hw03;
SELECT COUNT(*) FROM order_details AS od
INNER JOIN orders AS o ON od.order_id = o.id
INNER JOIN products AS pr ON od.product_id = pr.id
INNER JOIN customers AS cs ON o.customer_id = cs.id
INNER JOIN categories AS ct ON pr.category_id = ct.id
INNER JOIN employees AS em ON o.employee_id = em.employee_id
INNER JOIN shippers AS sh ON o.shipper_id = sh.id
INNER JOIN suppliers AS sp ON pr.supplier_id = sp.id;

-- 4_2
USE hw03;
SELECT COUNT(*) FROM order_details AS od
RIGHT JOIN orders AS o ON od.order_id = o.id
RIGHT JOIN products AS pr ON od.product_id = pr.id
RIGHT JOIN customers AS cs ON o.customer_id = cs.id  
INNER JOIN categories AS ct ON pr.category_id = ct.id  
LEFT JOIN employees AS em ON o.employee_id = em.employee_id
INNER JOIN shippers AS sh ON o.shipper_id = sh.id
LEFT JOIN suppliers AS sp ON pr.supplier_id = sp.id;

-- 4_3
USE hw03;
SELECT COUNT(*) FROM order_details AS od
INNER JOIN orders AS o ON od.order_id = o.id
INNER JOIN products AS pr ON od.product_id = pr.id
INNER JOIN customers AS cs ON o.customer_id = cs.id
INNER JOIN categories AS ct ON pr.category_id = ct.id
INNER JOIN employees AS em ON o.employee_id = em.employee_id
INNER JOIN shippers AS sh ON o.shipper_id = sh.id
INNER JOIN suppliers AS sp ON pr.supplier_id = sp.id
WHERE em.employee_id > 3 AND em.employee_id <= 10;

-- 4_4
USE hw03;
SELECT 
    ct.name as category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details AS od
INNER JOIN orders AS o ON od.order_id = o.id
INNER JOIN products AS pr ON od.product_id = pr.id
INNER JOIN customers AS cs ON o.customer_id = cs.id
INNER JOIN categories AS ct ON pr.category_id = ct.id
INNER JOIN employees AS em ON o.employee_id = em.employee_id
INNER JOIN shippers AS sh ON o.shipper_id = sh.id
INNER JOIN suppliers AS sp ON pr.supplier_id = sp.id
GROUP BY ct.name;

-- 4_5
USE hw03;
SELECT 
    ct.name as category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details AS od
INNER JOIN orders AS o ON od.order_id = o.id
INNER JOIN products AS pr ON od.product_id = pr.id
INNER JOIN customers AS cs ON o.customer_id = cs.id
INNER JOIN categories AS ct ON pr.category_id = ct.id
INNER JOIN employees AS em ON o.employee_id = em.employee_id
INNER JOIN shippers AS sh ON o.shipper_id = sh.id
INNER JOIN suppliers AS sp ON pr.supplier_id = sp.id
GROUP BY ct.name
HAVING AVG(od.quantity) > 21;

-- 4_6
USE hw03;
SELECT 
    ct.name as category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details AS od
INNER JOIN orders AS o ON od.order_id = o.id
INNER JOIN products AS pr ON od.product_id = pr.id
INNER JOIN customers AS cs ON o.customer_id = cs.id
INNER JOIN categories AS ct ON pr.category_id = ct.id
INNER JOIN employees AS em ON o.employee_id = em.employee_id
INNER JOIN shippers AS sh ON o.shipper_id = sh.id
INNER JOIN suppliers AS sp ON pr.supplier_id = sp.id
GROUP BY ct.name
HAVING AVG(od.quantity) > 21
ORDER BY rows_in_group DESC;

-- 4_7
USE hw03;
SELECT 
    ct.name as category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details AS od
INNER JOIN orders AS o ON od.order_id = o.id
INNER JOIN products AS pr ON od.product_id = pr.id
INNER JOIN customers AS cs ON o.customer_id = cs.id
INNER JOIN categories AS ct ON pr.category_id = ct.id
INNER JOIN employees AS em ON o.employee_id = em.employee_id
INNER JOIN shippers AS sh ON o.shipper_id = sh.id
INNER JOIN suppliers AS sp ON pr.supplier_id = sp.id
GROUP BY ct.name
HAVING AVG(od.quantity) > 21
ORDER BY rows_in_group DESC
LIMIT 4 OFFSET 1;