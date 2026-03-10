SELECT first_name FROM sakila.actor
UNION
SELECT first_name FROM sakila.customer
UNION
SELECT title FROM sakila.film;


SELECT title, rental_date
FROM sakila.film LEFT JOIN sakila.inventory
USING (film_id)
LEFT JOIN sakila.rental
USING (inventory_id);

SELECT first_name, last_name, film_id
FROM sakila.actor_info
NATURAL JOIN sakila.film_actor
LIMIT 20;

SELECT last_name
FROM sakila.actor
GROUP BY last_name
HAVING count(*) = 2;

SELECT last_name
FROM askila.actor
WHERE last_name LIKE "kilmer";

SELECT rating, sum(rental_rate)
FROM sakila.film
GROUP BY rating
HAVING sum(rental_rate) > 500 and sum(rental_rate) < 600;

SELECT COUNT(last_name) AS Apellidos_Distintos
FROM sakila.actor WHERE last_name IN (
    SELECT last_name
    FROM sakila.actor
    GROUP BY last_name
    HAVING count(*) = 1
);

-- todas las peliculas en ingles, empezando con "K"
SELECT title FROM sakila.film WHERE language_id IN
(SELECT language_id FROM sakila.language WHERE name = 'English')
AND title LIKE "K%";


-- se lee desde el primer interno, hasta el último externo
SELECT first_name, last_name
FROM sakila.actor
WHERE actor_id IN
(SELECT actor_id
    FROM sakila.film_actor
    WHERE film_id IN
        (SELECT film_id
        FROM sakila.film
        WHERE title = "Alone Trip"));
        
        
SELECT title
FROM sakila.film
WHERE title LIKE 'K%' OR title LIKE 'Q%' AND language_id IN
(SELECT language_id
FROM sakila.language
WHERE name = 'English'
);

-- o sample_view = todo
CREATE VIEW sample_view AS SELECT rental_id, amount FROM
sakila.payment GROUP BY rental_id;

CREATE VIEW sampleView2 AS
SELECT rental_id, amount FROM sakila.payment;

SELECT * FROM sampleView2;

ALTER VIEW sampleView2 AS
SELECT rental_id, amount FROM sakila.payment LIMIT 10;

SELECT * FROM sampleView2 ORDER BY amount DESC;

DROP  VIEW IF EXISTS sampleView2;

CREATE VIEW moviesByMatthewJohansson as
SELECT Concat(first_name,
' ', last_name) AS 'ActorName',
title AS 'MovieTitle',
release_year AS 'ReleaseYear',
length AS 'MovieLength',
c.rating AS 'MovieRating',
c.rental_rate AS 'Rental'
FROM sakila.actor a LEFT JOIN sakila.film_actor b
ON a.actor_id = b.actor_id INNER JOIN sakila.film c
ON b.film_id = c.film_id
WHERE a.first_name = 'MATTHEW'AND last_name = 'JOHANSSON';

ALTER VIEW moviesByMatthewJohansson as
SELECT 
title AS 'MovieTitle',
release_year AS 'ReleaseYear',
length AS 'MovieLength',
c.rating AS 'MovieRating',
c.rental_rate AS 'Rental'
FROM sakila.actor a 
LEFT JOIN sakila.film_actor b
ON a.actor_id = b.actor_id INNER JOIN sakila.film c
ON b.film_id = c.film_id
WHERE a.first_name = 'MATTHEW'AND last_name = 'JOHANSSON';

ALTER VIEW moviesByMatthewJohansson as
SELECT 
title AS 'MovieTitle',
release_year AS 'ReleaseYear',
length AS 'MovieLength',
c.rating AS 'MovieRating',
c.rental_rate AS 'Rental'
FROM sakila.actor a 
INNER JOIN sakila.film_actor b
using(actor_id)INNER JOIN sakila.film c
using(film_id)
WHERE a.first_name = 'MATTHEW'AND last_name = 'JOHANSSON';


SELECT `MovieRating`,SUM(rental) FROM moviesbymatthewjohansson
GROUP BY `MovieRating`;