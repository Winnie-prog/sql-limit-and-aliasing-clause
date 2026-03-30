-- Limit and Aliasing

SELECT*
FROM parks_and_recreation.employee_demographics
LIMIT 3;

SELECT*
FROM parks_and_recreation.employee_demographics
ORDER BY age DESC 
LIMIT 3;

SELECT*
FROM parks_and_recreation.employee_demographics
ORDER BY age DESC 
LIMIT 3, 1;


-- Aliasing

SELECT gender, AVG (age)
FROM parks_and_recreation.employee_demographics
GROUP BY gender
HAVING AVG (age) > 40 ;


SELECT gender, AVG (age) AS Avg_age
FROM parks_and_recreation.employee_demographics
GROUP BY gender
HAVING Avg_age > 40 ;