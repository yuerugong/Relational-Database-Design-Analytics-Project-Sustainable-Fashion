DROP DATABASE IF EXISTS sf;
CREATE DATABASE sf;
USE sf;



-- Create Tables:
-- COMPANY
DROP TABLE IF EXISTS company;
CREATE TABLE company (
	company_id INT AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    year_established YEAR NOT NULL,
    fast_fashion TINYINT NOT NULL,
    physical_store TINYINT NOT NULL,
    annual_emissions_tons INT UNSIGNED,
    PRIMARY KEY (company_id)
);

-- PRODUCT
DROP TABLE IF EXISTS product;
CREATE TABLE product (
	product_id INT AUTO_INCREMENT,
	clothing_type VARCHAR(50) NOT NULL,
	price DOUBLE UNSIGNED,
	`biodegradable_packaging?` TINYINT,
	fair_trade_certification TINYINT,
	PRIMARY KEY (product_id)
);

-- MATERIAL
DROP TABLE IF EXISTS material;
CREATE TABLE material (
	material_id INT AUTO_INCREMENT,
	name VARCHAR(50) NOT NULL,
	`animal_derived?` TINYINT NOT NULL,
	type ENUM ('Recycled', 'Natural', 'Synthetic') NOT NULL,
	`machine_washable?` TINYINT NOT NULL,
	global_organic_textile_standard TINYINT,
	PRIMARY KEY (material_id)
);

-- MATERIAL IN PRODUCT
DROP TABLE IF EXISTS material_in_product;
CREATE TABLE material_in_product (
	material_id INT,
	product_id INT,
	percentage DECIMAL(3, 0) UNSIGNED,
	PRIMARY KEY (material_id, product_id),
	FOREIGN KEY (material_id) REFERENCES material(material_id),
	FOREIGN KEY (product_id) REFERENCES product(product_id) 
);

DELIMITER //
CREATE TRIGGER valid_percentage
BEFORE INSERT ON material_in_product
FOR EACH ROW
BEGIN
    IF NEW.percentage > 100 THEN
        SIGNAL SQLSTATE 'HY000'
        SET MESSAGE_TEXT = 'Percentage must be between 0 and 100';
    END IF;
END //
DELIMITER ;

-- FACTORY
DROP TABLE IF EXISTS factory;
CREATE TABLE factory (
	factory_id INT AUTO_INCREMENT,
	city VARCHAR(50) NOT NULL,
	country VARCHAR(50) NOT NULL,
	avg_employee_wage_per_hr DECIMAL(10, 2) UNSIGNED NOT NULL,
	safety_rating ENUM('Low', 'Medium', 'High') NOT NULL,
	PRIMARY KEY (factory_id)
);

-- PRODUCTION
DROP TABLE IF EXISTS production;
CREATE TABLE production (
	factory_id INT,
	product_id INT,
    company_id INT,
	num_produced INT UNSIGNED NOT NULL,
    num_sales INT UNSIGNED NOT NULL,
	num_returns INT UNSIGNED NOT NULL,
	PRIMARY KEY (factory_id, product_id, company_id),
	FOREIGN KEY (factory_id) REFERENCES factory(factory_id),
	FOREIGN KEY (product_id) REFERENCES product(product_id),
    FOREIGN KEY (company_id) REFERENCES company(company_id)
);

-- SUSTAINABILITY PRACTICE
DROP TABLE IF EXISTS sustainability_practice;
CREATE TABLE sustainability_practice (
	sustainability_practice_id INT AUTO_INCREMENT,
	description VARCHAR(300) NOT NULL,
	rating ENUM('Poor', 'Standard', 'Excellent') NOT NULL,
	PRIMARY KEY (sustainability_practice_id)
);

-- SUSTAINABILITY POLICY
DROP TABLE IF EXISTS sustainability_policy;
CREATE TABLE sustainability_policy (
	company_id INT,
	sustainability_practice_id INT,
	PRIMARY KEY (company_id, sustainability_practice_id),
	FOREIGN KEY (company_id) REFERENCES company(company_id),
	FOREIGN KEY (sustainability_practice_id) REFERENCES sustainability_practice(sustainability_practice_id) 
);



-- Create Mock Data:
-- COMPANY
INSERT INTO company (name, year_established, fast_fashion, physical_store, annual_emissions_tons) 
VALUES
	('Fashion Corp', 2005, 1, 1, 120000),
	('Trendy Apparel', 2012, 1, 1, 80000),
	('EcoWear Ltd', 2017, 0, 1, 30000),
	('Vintage Vibes', 2001, 0, 1, 400),
	('ModernStyles Inc.', 2010, 1, 0, 110000),
	('Urban Chic', 2015, 1, 1, 95000),
	('Sustainable Threads', 2018, 0, 1, 2000),
    ('Classic Boutique', 2020, 0, 1, NULL);

-- PRODUCT
INSERT INTO product (clothing_type, price, `biodegradable_packaging?`, fair_trade_certification)
VALUES
    ("T-Shirt", 20.99, 1, 1),
    ("Jacket", 90, 0, 1),
    ("Jeans", 75, 1, 1),
    ("Sneakers", 55, 1, 0),
    ("Scarf", 35.99, 0, 0),
    ("Dress", 120, 1, 1),
    ("Hat", 25.50, 0, 1),
    ("Gloves", 18.75, 1, 0);

-- MATERIAL
INSERT INTO material (name, `animal_derived?`, type, `machine_washable?`, global_organic_textile_standard)
VALUES
	("Cotton", 0, "Natural", 1, 1),
	("Polyester", 0, "Synthetic", 1, 0),
	("Wool", 1, "Natural", 0, 0),
	("Nylon", 0, "Synthetic", 1, 0),
	("Recycled Nylon", 0, "Recycled", 1, 1),
	("Mulesed Wool", 1, "Natural", 0, 0),
	("Leather", 1, "Natural", 0, 0),
	("Silk", 1, "Natural", 0, 1);

-- MATERIAL IN PRODUCT
INSERT INTO material_in_product (material_id, product_id, percentage)
VALUES
	(1, 1, 70.0),
	(2, 1, 30.0),
	(3, 2, 100.0),
	(2, 3, 60.0),
	(4, 3, 40.0),
	(5, 4, 100.0),
	(8, 5, 100.0);

-- FACTORY
INSERT INTO factory (city, country, avg_employee_wage_per_hr, safety_rating)
VALUES
	("Guangzhou", "China", 12.50, "Low"),
	("Dhaka", "Bangladesh", 10.35, "Medium"),
	("Ho Chi Minh City", "Vietnam", 16.00, "High"),
	("Mexico City", "Mexico", 16.00, "Medium"),
	("Barcelona", "Spain", 15.00, "High");

-- PRODUCTION 
INSERT INTO production (factory_id, product_id, company_id, num_produced, num_sales, num_returns) 
VALUES
	(1, 1, 1, 4000, 1500, 350),
	(1, 2, 2, 500, 500, 17),
	(2, 3, 1, 850, 700, 90),
	(3, 4, 3, 600, 400, 2),
	(4, 5, 7, 400, 200, 3),
	(5, 1, 6, 200, 100, 11),
	(5, 2, 4, 50, 20, 0),
	(2, 6, 1, 300, 300, 25),
    (5, 6, 8, 10, 3, 1);

-- SUSTAINABILITY PRACTICE
INSERT INTO sustainability_practice (description, rating) 
VALUES
	('Use of recycled materials' , 'Excellent'),
	('Carbon offset initiatives' , 'Standard'),
	('Water-saving manufacturing processes', 'Excellent'),
	('Minimal plastic packaging', 'Poor'), 
	('Fair trade certified labor practices', 'Standard'),
	('Non-toxic dyes and chemicals in manufacturing', 'Standard'),
	('Employee health and safety programs', 'Excellent'),
    ('Carbon Neutral Shipping', 'Excellent');

-- SUSTAINABILITY POLICY
INSERT INTO sustainability_policy (company_id, sustainability_practice_id) 
VALUES
	(1, 1),
	(1, 2),
	(1, 3),
	(1, 4),
	(2, 1),
	(2, 8),
	(3, 8),
	(3, 4),
	(3, 5),
	(3, 7),
	(4, 5),
	(5, 2),
	(6, 1),
	(6, 5),
	(7, 3),
	(7, 6),
	(7, 7);
    