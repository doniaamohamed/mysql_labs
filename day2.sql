/*1. Display actor names in the format: LAST_NAME, First_name (e.g., GUINESS,Penelope).*/
select concat(UPPER(last_name),',',first_name) AS actor_name
from actor;

/*2. Display all customer emails in lowercase and replace the domain@sakilacustomer.org with @iti-students.edu.*/
select  LOWER(REPLACE(email,'@sakilacustomer.org','@iti-students.edu'))
from customer;

/*3. Display the first 50 characters of each film's description followed by "..." and call the column short_summary.*/
select CONCAT(LEFT(description,50),'...') as short_summary
from film;

/*4. Find all customers who registered in the month of February (any year).*/
select * from customer;
select first_name,create_date
from customer
where MONTHNAME(create_date) = 'February';
/*5. Extract the Quarter (1, 2, 3, or 4) from the payment_date (payment table) to see
which part of the year is most profitable.*/
select QUARTER(payment_date) as  Quarter
from payment;
/*6. Use CASE to label rentals as 'Cheap' (under $2), 'Mid' ($2-$4.99), or 'Expensive'(above $5).*/
SELECT rental_id,
CASE
    WHEN amount <2 THEN "Cheap"
    WHEN amount between 2 AND 4.99 THEN "mid"
     WHEN amount >5 THEN "Expensive"
END
FROM payment;

DELIMITER //

CREATE PROCEDURE GetFilmsByPartialTitle(IN part VARCHAR(30))
BEGIN
    SELECT title, rating
    FROM film
    -- نستخدم CONCAT لدمج العلامات مع المتغير
    WHERE title LIKE CONCAT('%', part, '%');
END //

DELIMITER ;
CALL f3('');
select customer_id
from customer;

