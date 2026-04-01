-- Tables with Data:
select * from company;
select * from product;
select * from material;
select * from material_in_product;
select * from factory;
select * from production;
select * from sustainability_practice;
select * from sustainability_policy;



-- Questions:
-- What companies use GOTS materials and make fair trade certified products?
SELECT 
	c.name AS 'company', 
    prod.clothing_type, 
    mat.name AS 'material_name'
FROM company c
JOIN production USING (company_id)
JOIN product prod USING (product_id)
JOIN material_in_product USING (product_id)
JOIN material mat USING (material_id)
WHERE prod.fair_trade_certification = 1
AND mat.global_organic_textile_standard = 1;

-- What products, and from which companies, are made in factories with 'High' safety and above average wages?
SELECT 
	p.clothing_type,
	c.name AS 'company',
	f.city AS 'factory_city',
	f.country AS 'factory_country',
	f.avg_employee_wage_per_hr
FROM product p
JOIN production prod USING (product_id)
JOIN company c USING (company_id)
JOIN factory f USING (factory_id)
WHERE f.safety_rating = 'High'
AND f.avg_employee_wage_per_hr > (SELECT AVG (avg_employee_wage_per_hr) FROM factory);

-- What sustainability practices does the given company follow?
DROP PROCEDURE IF EXISTS find_company_practices;
DELIMITER //
CREATE PROCEDURE find_company_practices
(
	IN company_name_param VARCHAR(300)
)
BEGIN
	SELECT 
		description AS 'sustainability_practices'
	FROM company c
	JOIN sustainability_policy spolicy USING (company_id)
	JOIN sustainability_practice sp USING (sustainability_practice_id)
    WHERE c.name = company_name_param;
END //
DELIMITER ;
CALL find_company_practices('Fashion Corp');

-- Which products are sold by which companies that implement the given sustainable practice?
DROP PROCEDURE IF EXISTS find_by_sustainability_practice;
DELIMITER //
CREATE PROCEDURE find_by_sustainability_practice
(
	IN practice_name_param VARCHAR(300)
)
BEGIN
	SELECT DISTINCT prod.clothing_type, c.name as 'company'
	FROM product prod
	JOIN production p USING (product_id)
	JOIN company c USING (company_id)
	JOIN sustainability_policy spolicy USING (company_id)
	JOIN sustainability_practice sp USING (sustainability_practice_id)
	WHERE sp.description = practice_name_param;
END //
DELIMITER ;
CALL find_by_sustainability_practice('Carbon Neutral Shipping');

-- Which factories produce a product that uses recycled materials and is sold in biodegradable packaging? 
SELECT DISTINCT f.city, f.country
FROM factory f
JOIN production p USING (factory_id)
JOIN product prod USING (product_id)
JOIN material_in_product mp USING (product_id)
JOIN material m USING (material_id)
WHERE m.name LIKE '%Recycled%'
AND prod.`biodegradable_packaging?` = 1;

-- What products are made out of animal-derived material?
SELECT 
    p.clothing_type,
    m.name AS 'material'
FROM product p
JOIN material_in_product mp USING (product_id)
JOIN material m USING (material_id)
WHERE m.`animal_derived?` = 1;

-- Which companies have the most 'Excellent' sustainable practices? 
SELECT 
    c.name AS 'company',
    COUNT(sp.sustainability_practice_id) AS excellent_practices_count
FROM company c
JOIN sustainability_policy spolicy USING (company_id)
JOIN sustainability_practice sp USING (sustainability_practice_id)
WHERE sp.rating = 'Excellent'
GROUP BY c.company_id
HAVING excellent_practices_count = 
	(SELECT COUNT(sp_inner.sustainability_practice_id)
    FROM company c_inner
    JOIN sustainability_policy spolicy_inner USING (company_id)
    JOIN sustainability_practice sp_inner USING (sustainability_practice_id)
    WHERE sp_inner.rating = 'Excellent'
    GROUP BY c_inner.company_id
    ORDER BY COUNT(sp_inner.sustainability_practice_id) DESC
    LIMIT 1);

-- What is the average emissions amount per product sold for each company?
SELECT
	c.name as 'company',
    IFNULL(ROUND(c.annual_emissions_tons / total_sales), 'Unknown') as avg_emissions_per_sale
FROM company c
LEFT JOIN 
	(SELECT
		c.company_id,
		SUM(p.num_sales) as 'total_sales'
	FROM company c
	JOIN production p USING (company_id)
	JOIN product prod USING (product_id)
	GROUP BY c.company_id) as company_sales
USING (company_id)
ORDER BY IFNULL(ROUND(c.annual_emissions_tons / total_sales), 0) DESC;

-- How much inventory (number of unsold or returned products) does each company have?
SELECT 
	c.name as 'company', 
    IFNULL(SUM(p.num_produced - p.num_sales + p.num_returns), 0) AS 'num_inventory'
FROM product prod
RIGHT JOIN production p USING (product_id)
RIGHT JOIN company c USING (company_id)
GROUP BY c.name;

-- What is each company's average return rate for their products?
SELECT
	c.name AS 'company', 
	IFNULL(ROUND(AVG(p.num_returns / p.num_sales) * 100, 2), 'N/A') AS '%_return_rate'
FROM company c
LEFT JOIN production p USING (company_id)
LEFT JOIN product prod USING (product_id)
GROUP BY c.name
ORDER BY IFNULL(ROUND(AVG(p.num_returns / p.num_sales) * 100, 2), 0) DESC;
