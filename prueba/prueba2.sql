USE sakila;
SELECT DATABASE();
SHOW TABLES;
SHOW COLUMNS FROM sakila.actor;
DESC sakila.film;

SELECT * FROM sakila.film ORDER BY title DESC;
DESC sakila.language;

#opcion 1
SELECT * FROM language;

#opcion 2
SELECT name FROM language;

#opcion 3
SELECT name, name FROM language;

#opcion 4
SELECT sakila.city.city FROM sakila.city;
 
#opcion 5
SELECT * FROM sakila.language WHERE name = 'English';

#opcion 6
DESC sakila.country;
SELECT sakila.country.country from sakila.country;
SELECT country FROM country WHERE country_id=15;
SELECT sakila.city.city FROM sakila.city WHERE country_id = 15;

SELECT sakila.city.city FROM sakila.city WHERE country_id <= 15;
SELECT sakila.city.city FROM sakila.city WHERE country_id <> 15;


SELECT sakila.city.city FROM sakila.city WHERE NOT(city_id = 5);

SELECT first_name FROM sakila.actor WHERE first_name <= 'B'; #numero

SELECT first_name FROM sakila.actor WHERE first_name LIKE 'BO%'; #texto

SELECT title FROM sakila.film WHERE title LIKE '%family%'; #dame un titulo que tenga antes o despues la palabra family

SELECT title FROM sakila.film WHERE title LIKE '%family'; #igual que el pasado pero solo despues de una palabra pero MySQL no es casesensitive

SELECT title, actors FROM sakila.film_list WHERE actors LIKE 'NAT_%';
DESC sakila.film_list;

SELECT title FROM sakila.film_list WHERE category LIKE 'Sci-Fi' AND rating LIKE 'PG';

SELECT language_id, name FROM sakila.language WHERE NOT (language_id=2);

SELECT name FROM sakila.customer_list ORDER BY name ASC LIMIT 10; 

/*
SELECT -> COLUMNAS
FROM -> TABLA
WHERE
ORDER BY
GROUP BY
LIMIT
*/

DESC sakila.customer_list;
USE sakila;
SHOW TABLES;

SELECT * FROM sakila.customer_list LIMIT 5;  

SELECT country,name, address FROM sakila.customer_list ORDER BY country DESC; 


SELECT address , last_update FROM sakila.address ORDER BY last_update LIMIT 5 ;

SELECT address, district FROM sakila.address ORDER BY address ASC, district DESC;

SELECT NAME FROM sakila.customer_list WHERE ID >= 5 AND ID<= 10;

SELECT NAME FROM sakila.customer_list LIMIT 5,5;

SELECT id, name FROM sakila.customer_list ORDER BY id LIMIT 10 OFFSET 5;

SELECT COUNT(*) FROM sakila.actor;

SELECT COUNT(first_name) FROM sakila.actor;

SELECT COUNT(DISTINCT first_name) FROM sakila.actor;

SELECT COUNT(DISTINCT first_name) AS "Nombres_Distintos" FROM sakila.actor;

SELECT SUM(amount) as "Ganancia" FROM sakila.payment;

SELECT ROUND(AVG(amount),2) as "Promedio_Renta" FROM sakila.payment;

SELECT MIN(amount) as "Pago_minimo", MAX(amount) as "Pago_maximo" FROM sakila.payment;

SELECT A.actor_id, A.first_name, A.last_name, COUNT(actor_id) AS Numero_Peliculas
FROM sakila.actor AS A INNER JOIN sakila.film_actor AS B
Using(actor_id)
GROUP BY B.actor_id
ORDER BY Numero_Peliculas DESC
Limit 5;

SELECT A.actor_id, A.first_name, A.last_name, B.film_id 
FROM sakila.actor AS A INNER JOIN
sakila.film_actor AS B
/*
ON A.actor_id=B.actor_id;
USING (actor_id);
Using se usa por que las 2 tienen actor_id
*/

SELECT A.actor_id, A.first_name, A.last_name,COUNT(actor_id) AS "Numero_Peliculas"
FROM sakila.actor AS A INNER JOIN sakila.film_actor AS B
USING(actor_id)
GROUP BY B.actor_id
ORDER BY Numero_Peliculas DESC
LIMIT 5;

SELECT last_name, COUNT(*) AS "Frequency"
FROM sakila.actor
GROUP BY last_name
ORDER BY Frequency DESC
LIMIT 10;

SELECT A.first_name, A.last_name, SUM(B.amount)
FROM sakila.staff AS A
INNER JOIN sakila.payment AS B
USING(staff_id)
WHERE MONTH(B.payment_date) = 08 AND YEAR(B.payment_date) = 2005
GROUP BY A.staff_id;

DESC sakila.inventory;

SELECT A.title, COUNT(B.inventory_id) AS "Number_copies"
FROM sakila.film as A
INNER JOIN sakila.inventory AS B
Using (film_id)
WHERE title = "Hunchback Impossible";
#GROUP BY title;



Use sakila;
DESC sakila.language;
INSERT INTO sakila.language VALUES(NULL, 'Portugese',NOW());
SELECT * FROM sakila.language;
DELETE FROM sakila.language WHERE `language_id`=1;

INSERT INTO sakila.language VALUES(NULL, 'Russian', '2020-09-26 10:35:00');

INSERT INTO sakila.language VALUES(NULL, 'Spanish', NOW()),(NULL, 'Hebrew', NOW());
COMMIT;

DESC sakila.actor;
INSERT INTO sakila.actor (first_name,last_name) VALUES ('Vinicius', 'Grippa');
COMMIT;
SELECT * FROM sakila.actor;


INSERT INTO sakila.city (city,country_id) VALUES ('Sao Carlos', 19), 
                                                 ("Araraquara",19),
                                                 ('Ribeirao Preto',19);
COMMIT;
SELECT*FROM sakila.city WHERE country_id =19;

INSERT INTO sakila.country SET country_id=NULL, country='Bahamas', last_update=Now();
COMMIT;
SELECT*FROM sakila.city WHERE country='Bahamas';    