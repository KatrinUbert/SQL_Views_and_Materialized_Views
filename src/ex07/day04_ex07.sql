WITH tab1 AS (
SELECT pizzeria.id FROM pizzeria  
	JOIN menu ON pizzeria.id = menu.pizzeria_id
	WHERE price < 800 AND pizzeria.name != (SELECT pizzeria_name FROM mv_dmitriy_visits_and_eats )
)
INSERT INTO person_visits 
VALUES ((SELECT MAX(id) + 1 FROM person_visits), (SELECT id FROM person WHERE name = 'Dmitriy'),
	   (SELECT MAX(tab1.id) FROM tab1),
	   '2022-01-08');

REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;
SELECT *
FROM mv_dmitriy_visits_and_eats;

