-- SELECT * FROM cars
-- SELECT brand, model, price FROM cars;

-- SELECT brand, model, condition, year FROM cars;
-- SELECT brand, model, condition ,price FROM cars WHERE condition = 0;
/*
	Select the brand, model, condition and price from cars
		find results where the condition is greater than 3
*/

-- SELECT brand, model, condition, price FROM cars
-- 	WHERE condition > 3;

    /*
	Select the brand, model, condition and price from cars
		find results where the price is less than $50,000
*/
-- SELECT brand , model, condition , price FROM cars WHERE price < 50000

/*
	Filter out cars from 1965
		Select the brand, model, year and price
*/
-- SELECT brand , model, year, price FROM cars WHERE  year != 1965
-- SELECT brand, model, year, price FROM cars
-- 	WHERE year <> 1965;

/*
	Find cars which are not yellow
		Select the brand, model, price and color
*/
-- SELECT brand,model, price,color FROM cars WHERE color <> 'yellow'

/*
	Select the brand, model, color and year
		find any car where the color includes 'green'
*/

-- SELECT brand, model, color, year FROM cars
-- 	WHERE color LIKE '%green%';

-- SELECT brand, model, color, year FROM cars
-- 	WHERE color NOT LIKE '%green%';

    /*
	Select the brand, model, color and year for cars
		where the model is 'DB' followed by any other single character
*/
/*
	Select the brand, model, color and year for cars
		where the model is 'DB' followed by any other single character
*/

-- SELECT brand, model, color, year FROM cars
-- 	WHERE model LIKE 'DB_';

/*
	Select the brand, model, color and year from cars
		exclude any green car
		show models which are 'DB' followed by any other single character
*/

-- SELECT brand, model, color, year FROM cars
-- 	WHERE color NOT LIKE '%green%'
-- 	AND model LIKE 'DB_';

/*
	Select the brand, model, color and year from cars
		exclude any green car
		show models which are 'DB' followed by any other single character
		and the year is after 1964
*/

-- SELECT brand, model, color, year FROM cars
-- 	WHERE color NOT LIKE '%green%'
-- 	AND model LIKE 'DB_'
-- 	AND year > 1964;

/*
	Select the brand, model, year, condition and price from cars
		where the condition is 3 or higher
		and the year is before 1970
*/

-- SELECT brand, model,year,condition, price FROM cars WHERE condition >=3 AND year <1970

/*
	Select cars made between 1980 and 1989
		show the brand, model, year and price
*/

-- SELECT brand, model, year, price FROM cars
-- 	WHERE year >= 1980
-- 	AND year <= 1989;

/*
	Select brand, model, condition, color and price from cars
		where the price is between $20,000 and $60,000
		and the condition is between 1 and 3
		and the color contains red
*/
-- SELECT brand, model,condition,color, price FROM cars 
-- WHERE PRICE between 20000 AND 60000
--  AND condition BETWEEN 1 AND 3 
--  AND color LIKE '%red%'

/*
	Find the brand, model, condition and price of cars
		where the price is less than $250,000
		or the brand is Porsche
*/

-- SELECT brand, model, condition, price FROM cars
-- 	WHERE price < 250000
-- 	OR brand = 'Porsche';

    /*
	Find the brand, model, condition and price of cars
		where the price is less than $250,000
		or the brand is Porsche,
		only show cars with condition > 3
*/


-- SELECT brand, model, condition, price FROM cars
-- 	WHERE (price < 250000
-- 	OR brand = 'Porsche')
-- 	AND condition > 3;

/*
	Search for brand, model, color, year and price of cars
		where the color is a shade of red
		or the year is between 1960 and 1969
*/

-- SELECT brand , model, color, year, price FROM cars WHERE color LIKE '%red%' 
-- OR year BETWEEN 1960 AND 1969

/*
	Search for columns: brand, model, color, year, price, sold
		from the table cars
		where the color is a shade of red
		or the year is between 1960 and 1969
		and sold is false
*/

-- SELECT brand, model, color, year, price ,sold FROM cars
-- 	WHERE (color LIKE '%red%'
-- 	OR year BETWEEN 1960 AND 1969)
-- 	AND sold =false

    -- SELECT brand, model, color, year, price, sold FROM cars
	-- WHERE (color LIKE '%red%'
	-- OR year BETWEEN 1960 AND 1969)
	-- AND sold IS FALSE;

    /*
	Select the brand, model, price and sold columns from cars
		the brand can be 'Ford', 'Chevrolet' or 'Ferrari'
		sold must be false
*/

-- SELECT brand, model, price, sold FROM cars
-- 	WHERE brand IN ('Ford', 'Chevrolet', 'Ferrari')
-- 	AND sold IS FALSE;

/*
	Select the brand, model, condition and year from cars
		Where the year is 1961, 1963, 1965, 1967 or 1969
		and the condition is 3 or higher
		and sold is false
*/

-- SELECT brand,model,condition, year FROM cars WHERE year IN (1961, 1963, 1965, 1967 , 1969)
-- AND condition >=3 AND
-- sold IS FALSE

/*
	Select brand, model, price and sold from cars
		filter out any cars which are sold
		show cars where the brand is none of ('Ford', 'Triumph', 'Chevrolet', 'Dodge')
		or the price is less than $50000
*/

-- SELECT brand, model, price, sold FROM cars WHERE sold IS FALSE 
-- AND (brand NOT IN ('Ford', 'Triumph', 'Chevrolet', 'Dodge') 
-- OR price < 50000)

/*
	Select brand, model, and color from cars
		where the color is 'red'
		and the brand is not 'Ferrari'
		and the car has not been sold
*/
-- SELECT brand, model, color FROM cars WHERE (color ='red'
-- AND brand <> 'Ferrari' )
-- AND sold IS FALSE

/*
	Select brand, model, and color from cars
		where the color is not red, blue, or white
		and the brand is none of: Aston Martin, Bentley or Jaguar
		and sold is false
*/

-- SELECT brand, model, color FROM cars WHERE (
-- 	color NOT IN ('red', 'blue','white')
-- 	AND brand NOT IN ('Aston Martin', 'Bentley', 'Jaguar'))
-- 	AND sold IS FALSE
/*
	Select brand, model, year, sold from cars
		where the brand is 'Dodge' and year is in the 60s
		or the brand is either 'Ford' or 'Triumph' and the car is from the 70s
		only select cars where sold is not true
*/



-- SELECT brand, model, year, sold
-- FROM cars
-- WHERE(
--   (
--     brand = 'Dodge'
--     AND year BETWEEN 1960 AND 1969
--   )
--   OR
--   (
--     brand IN ('Ford', 'Triumph')
--     AND year BETWEEN 1970 AND 1979
--   ))
--   AND sold IS NOT true;

/*
	Select the brand, model and year from the cars table
		order by the brand
*/

-- SELECT brand, model, year FROM cars
-- 	ORDER BY brand;

/*
	Select the brand, model and year from the cars table
		order by the brand
*/

-- SELECT brand, model, year FROM cars
-- 	ORDER BY brand DESC;

    -- SELECT brand, model, year FROM cars
	-- ORDER BY brand DESC, year;

    /*
	Select the brand, model, condition and price from cars
		order the table by condition in descending order
		and by price in ascending order
*/
-- SELECT brand, model,condition, price FROM cars ORDER BY condition DESC, price;

/*
		Select the brand, model, condition and price from cars
		where the car is not sold
		and the condition is not 5
		order the table by condition in descending order
		and by price in ascending order
*/

-- SELECT brand, model, condition, price FROM cars
-- 	WHERE sold IS FALSE AND condition <> 5
-- 	ORDER BY condition DESC, price;

/*
	Select the brand, model, year and price from the cars table
		order the results by the price in descending order
		limit the results to 1
*/

-- SELECT brand, model, year, price FROM cars
-- 	ORDER BY price DESC
-- 	LIMIT 1;

/*
	Select the brand, model, color and price from cars
		where the color is a shade of 'red'
		and sold is false
		order by price
		limit the results to 5
*/

-- SELECT brand, model, color , price FROM cars WHERE color LIKE '%red%'
-- AND sold IS FALSE 
-- ORDER BY price 
-- LIMIT 5

/*
	Count the number of cars
		where sold is true
*/

-- SELECT COUNT(*) FROM cars
-- 	WHERE sold IS TRUE;

/*
	Count the number of cars
		where sold is true
*/

-- SELECT COUNT(*) AS total_sold FROM cars
-- 	WHERE sold IS TRUE;

/*
	Sum the price of cars
		where sold is true
	Use the alias total_earnings in your output
*/

-- SELECT SUM(price) AS total_earnings FROM cars
-- 	WHERE sold IS TRUE;

/*
	Select the maximum retail price
		where sold is true
	Use most_expensive as an alias
*/

-- SELECT MAX(price) AS most_expensive FROM cars
-- 	WHERE sold IS TRUE;

/*
	Use the AVG aggregate function to find the average price
		where the brand is Bentley
		
		We can use FLOOR and CEIL to round the average down or up
			to the nearest whole number
*/

-- SELECT FLOOR(AVG(price)) FROM cars
-- 	WHERE brand = 'Bentley';

/*
	Select the average, minimum and maximum price from cars
		where sold is true
	Round the average up to the nearest whole number
		and use 'avg' as the alias for that result	
*/

-- SELECT CEIL(AVG(price)) as avg ,MIN(price),MAX(price) FROM cars
-- WHERE sold IS TRUE

/*
	Select the condition, and a count of the condition from cars
		group by the condition column
*/

-- SELECT condition ,count(condition) FROM cars GROUP BY condition 

/*
	Select:
		* the brand
		* a count of the brand
		* and an average of the price for each brand
		* round the average down to the nearest number
		* alias the average as 'AVG' in your output
	From cars where
		the car has not been sold
	Group the table by brand.
*/

-- SELECT brand , count(brand), FLOOR(AVG(price)) AS AVG FROM cars
-- WHERE sold IS FALSE GROUP BY brand

/*
	Select:
		* the brand
		* a count of the brand
		* and an average of the price for each brand
		* round the average down to the nearest number
		* alias the average as 'AVG' in your output
	From cars where
		the car has not been sold
	Group the table by brand.
	
	Show results where the count is > 1
*/

-- SELECT brand, count(brand), FLOOR(AVG(price)) AS AVG
-- 	FROM cars
-- 	WHERE sold IS FALSE
-- 	GROUP BY brand;

/*
	Select:
		* the brand
		* a count of the brand
		* and an average of the price for each brand
		* round the average down to the nearest number
		* alias the average as 'AVG' in your output
	From cars where
		the car has not been sold
	Group the table by brand.
	
	Show results where the count is > 1
*/

-- SELECT brand, count(brand), FLOOR(AVG(price)) AS AVG
-- 	FROM cars
-- 	WHERE sold IS FALSE
-- 	GROUP BY brand
-- 	HAVING count(brand) > 1;

/*
	Select:
		* year
		* a count of cars from that year, aliased as car_count
		* the maximum price
		* the minimum price
	from the table cars
		where the car has been sold
	group by year
		only show years where more than one car has been sold from that year
	order the result by car_count
*/

-- SELECT year ,count(*) AS car_count,
-- MAX(price),
-- MIN(price)
-- FROM cars 
-- WHERE sold IS TRUE GROUP BY year
-- HAVING count(*) >1
-- ORDER BY car_count

/*
	Select brand, model, and year from cars
		only show the oldest 5 cars in the database
		show cars which haven't been sold
*/

-- SELECT brand , model, year FROM cars
-- WHERE sold IS FALSE
-- ORDER BY year LIMIT 5

/*
	Select color and count how many cars have each color
		find cars which have not been sold
		order by count in descending order
		only show results where the count is greater than 2
*/

-- SELECT color, COUNT(color) FROM cars
-- 	WHERE sold IS FALSE
-- 	GROUP BY color
-- 	HAVING COUNT(color) > 2
-- 	ORDER BY COUNT(color) DESC;