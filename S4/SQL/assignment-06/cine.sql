-- the total of films and the average duration
SELECT COUNT(*) AS total_films, round(AVG(duree) )AS average_duree FROM films;

SELECT genre, COUNT(genre) AS total_films
FROM films
GROUP BY genre;

SELECT a.titre, COUNT(b.film_id) AS total_sessions
FROM films a 
JOIN seances b 
ON a.id = b.film_id
GROUP BY a.titre
ORDER BY total_sessions DESC;