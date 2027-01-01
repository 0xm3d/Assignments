INSERT INTO films (titre, genre, duree, annee)
VALUES ("Sahara Express", 'Aventure', 118, 2025);
--to find the id of the films we want to update 
SELECT *
FROM films
WHERE titre LIKE "%Mes Voisins%";
--update the film duration to 90 mins 
UPDATE films
SET duree = 90
WHERE id = 5;
--verifying if the film "Nuit Noire" exists 
SELECT *
FROM films
WHERE titre = "Nuit Noire";
--delete the movie after verifying its existence 
DELETE FROM films
WHERE id = 6;

--display entire table

SELECT * FROM films;