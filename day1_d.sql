select *
from category;
/*Select the title, description, and length of all films that are longer than 120 minutes. Sort them from the longest to the shortest*/
select title,description,length
from film
where length>120
order by length desc;
/*Find all films that have a rental_rate of 0.99 or 2.99, but their replacement_cost is greater than 20.00*/
select *
from film
where rental_rate in(0.99 , 2.99) AND replacement_cost > 20.00;
/*Count the total number of films available in each rating (G, PG, R, etc.)*/
select  rating,count(film_id) as films_available
from film
group by(rating);

/*Get all "Cities" in the database and the "Country" they belong to, but only for cities located in 'Egypt'*/
select c.city, cc.country
from city c join country cc
on c.country_id =cc.country_id
where cc.country='Egypt';
/*6. Display a list of all films and the names of the actors who starred in them. (show film id, title and actor name)*/
select f.film_id,f.title,a.first_name
from film f join film_actor fa
on f.film_id=fa.film_id
join actor a
on a.actor_id=fa.actor_id;

/*7. Find all customers who have rented a movie but haven't returned it yet.customer 
(show the customer name and the film title).film*/
select c.first_name,f.title
from customer c join rental r
on r.customer_id = c.customer_id
join inventory i 
on r.inventory_id = i.inventory_id
join film f 
on i.film_id = f.film_id
where r.return_date is null;
/*8. List the titles of all films whose length is greater than the average length of all films in the database.*/
select title
from film 
where length > (select avg(length)
from film);
/* 9. Write a query to find the first_name, last_name, and email of customers who have zero rental records */
select first_name, last_name,email
from customer
where customer_id not in (
  select customer_id
  from rental
);

/*10.Create a view named customer_spending_summary. This view should display each customer's name, 
their total number of rentals, and the total amount of money they have paid.*/
CREATE VIEW  customer_spending_summary AS
select c.first_name,count(r.rental_id) as total_rentals,sum(p.amount) as total_paid
from customer c left join rental r
on c.customer_id = r.customer_id
left join payment p
on c.customer_id = p.customer_id;
/*11.Use the previous view to find only customers who spent more than $100*/
select *
from customer_spending_summary
where total_paid>100;

CREATE OR REPLACE VIEW customer_spending_summary AS
SELECT c.first_name,COUNT( r.rental_id) AS total_rentals,SUM(p.amount) AS total_paid
FROM customer c LEFT JOIN rental r 
ON c.customer_id = r.customer_id
LEFT JOIN payment p 
    ON c.customer_id = p.customer_id
GROUP BY c.first_name;

