SELECT a.titre, b.jour, b.heure, b.salle
FROM films a 
INNER JOIN seances b
ON a.id = b.film_id
ORDER BY jour, heure;


SELECT a.titre, b.jour, b.heure, b.salle
FROM films a 
INNER JOIN seances b
ON a.id = b.film_id
WHERE jour = "2027-01-15"
ORDER BY jour, heure;