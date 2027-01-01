SELECT titre, annee --this line retrieves just the two columns titre & anne
FROM films -- this line tells the db which table we want the info from
WHERE annee = 2024 -- this lines sets a condition to display only the movies that are made in the year 2024
ORDER BY titre; -- this line sorts the returned rows  alphabiticaly from A to Z by default

--display all the comedy films
SELECT titre, duree 
FROM films
WHERE genre = 'Comédie';

--display all the films that are longer than 100 mins
SELECT titre, duree 
FROM films
WHERE duree > 100
ORDER BY duree DESC;

--display the 3 most recent films
SELECT titre, annee
FROM films
ORDER BY annee DESC
LIMIT 3;