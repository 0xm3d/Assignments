SELECT a.titre, b.film_id
FROM films a
LEFT JOIN seances b
ON b.film_id = a.id;



SELECT a.titre, b.film_id
FROM films a
LEFT JOIN seances b
ON b.film_id = a.id
WHERE b.film_id IS NULL;

SELECT a.titre, count(b.film_id) AS total
FROM films a 
LEFT JOIN seances b
ON b.film_id = a.id
GROUP BY a.titre
ORDER BY total desc;