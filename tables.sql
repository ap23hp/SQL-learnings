-- SELECT id, dealership_id, brand, model FROM cars;

/*
	Select the brand, model, price, sold, sold_price columns
		from sold_cars
	Left join with cars
		matching sold_cars.cars_id to cars.id
*/

-- SELECT brand, model, price, sold, sold_price 
--   FROM sold_cars SC
--   LEFT JOIN cars C ON SC.cars_id = C.id;

/*
	Select the brand, model, price, sold, sold_price columns
		from sold_cars
	Right join with cars
		matching sold_cars.cars_id to cars.id
*/

-- SELECT brand, model, price, sold, sold_price 
--   FROM sold_cars SC
--   RIGHT JOIN cars C ON SC.cars_id = C.id;

/*
	Select name, role, city, state
		From the staff table
	Left join with the dealerships table where the dealership_id in staff
			matches with the id in dealerships
*/

-- SELECT name, role, city, state FROM staff
--   LEFT JOIN dealerships ON dealership_id = dealerships.id;

-- SELECT name, role, city, state FROM staff
--   RIGHT JOIN dealerships ON dealership_id = dealerships.id;

-- SELECT * FROM staff;
-- SELECT * FROM dealerships;

/*
	Select name, role from staff and city, state from dealerships
	Join the staff table to dealerships using full join
		match the staff.dealership_id to dealerships.id
*/

-- SELECT name, role, city, state FROM staff
-- 	FULL JOIN dealerships ON dealership_id = dealerships.id;

-- SELECT name, role, city, state FROM staff
-- 	INNER JOIN dealerships ON dealership_id = dealerships.id;

-- SELECT * FROM sold_cars;
-- SELECT * FROM staff;

/*
	Select name, role, sold_price from staff
	Inner join with sold_cars
		matching seller with staff.id	
*/

-- SELECT name, role, sold_price FROM staff
-- 	INNER JOIN sold_cars ON staff.id = seller;
/*
	Select the city and average car price
	Round that car price to a whole number
	
	Only show dealerships which have cars
	
	Group by dealership city and state
*/
-- SELECT 
--   d.city,
--   d.state,
--   ROUND(AVG(c.price)) AS average_price
-- FROM dealerships d
-- JOIN cars c 
--     ON d.id = c.dealership_id   -- Only dealerships with cars
-- GROUP BY 
--   d.city, 
--   d.state;


-- SELECT city, state, ROUND(AVG(price), 2) AS avg_price
-- 	FROM cars
-- 	LEFT JOIN dealerships D ON dealership_id = D.id
-- GROUP BY city, state;

/*
	Select the city, state and
		count the total number of cars in each dealership
		alias the count as car_count
	
	Use cars as the left table, and dealerships as the right table
		choosing a join which will show every dealership
		
	Include a condition to count unsold cars
	
	Group by dealership city and state
	Order by the car_count
*/

-- SELECT city, state, COUNT(C.id) AS car_count
-- 	FROM cars C
-- 	RIGHT JOIN dealerships D ON dealership_id = D.id
-- WHERE sold IS NOT TRUE
-- GROUP BY city, state
-- ORDER BY car_count;

/*
	List:
		- the brand and model of cars
		- include the name of the seller,
		- the city they work in
		- the date of the sale
	
	Format the sold_date as DD-MM-YYYY using TO_CHAR()
	
	Use sold_cars as the left table and join other tables
		show sold_cars when we have no record of the seller
*/

-- SELECT
-- 	C.brand,
-- 	C.model,
-- 	S.name AS seller_name,
-- 	D.city,
-- 	TO_CHAR(SC.sold_date, 'DD-MM-YYYY') AS date_of_sale
-- FROM sold_cars SC
-- 	INNER JOIN cars C ON SC.cars_id = C.id
-- 	LEFT JOIN staff S ON SC.seller = S.id
-- 	LEFT JOIN dealerships D ON S.dealership_id = D.id;