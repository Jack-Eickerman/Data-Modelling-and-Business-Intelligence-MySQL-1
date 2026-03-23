USE mgmtschema;

#1 - Display all columns from the staff table
SELECT * FROM staff;

#2 - Display all columns from the division table
SELECT * FROM division;

#3 - Display all columns from the vehicle table
SELECT * FROM vehicle;

#4 - Find all the staff who have the job title of CONSULTANT
SELECT * FROM staff WHERE jobtitle = "Consultant";

#5 - Find all the staff who have the job title of MANAGER
SELECT * FROM staff WHERE jobtitle = "Manager";

#6 - Find the name of the division associated with the DUBLIN office 
SELECT divname, city FROM division WHERE city = "Dublin";

#7 - Find the names of staff who work in the Belfast office
SELECT fname, surname, city 
FROM staff 
JOIN division 
ON staff.div_id 
WHERE city = "Belfast";

#8 - Write a SQL query to find out how many people work in the company
SELECT count(surname) AS numstaff FROM staff;

#9 - Find all the staff who joined the company between start of 1995 and end of 2005
SELECT fname, surname, joindate FROM staff
WHERE joindate BETWEEN "1995-01-01" AND "2005-12-31";

#10 - Find out who earns more than the average company salary
SELECT fname, surname, salary FROM staff
WHERE salary > (SELECT AVG(salary) FROM staff);

#11 - Find the average salary per job title
SELECT jobtitle, AVG(salary) AS Average_Salary
FROM staff
GROUP BY jobtitle;

#12 - Find out how many cars there are of a given make (e.g. Ford, BMW, Volo etc.)
SELECT make, COUNT(make) AS count_car FROM vehicle
GROUP BY make ORDER BY count_car DESC;

#13 - Find the vehicle (make and model) with the highest mileage
SELECT make, model, mileage FROM vehicle
ORDER BY mileage DESC LIMIT 3;

#14 - Find out who drives the Jaguar XJ6
SELECT fname, surname, make, model
FROM staff 
JOIN vehicle 
ON staff.snum = vehicle.snum 
WHERE model = "XJ6";

#15 - Find out who drives the vehicle with the registration 151G5454
SELECT fname, surname, make, model, regno
FROM staff 
JOIN vehicle 
ON staff.snum = vehicle.snum 
WHERE regno = "151G5454";