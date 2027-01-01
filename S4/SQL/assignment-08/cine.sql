-- A. Le titre et la durée de chaque film
SELECT titre, duree FROM films; 
-- here i added the comma because mysql considered duree as a title for the titre because they weren't separated 

-- B. Les drames
SELECT * FROM films WHERE genre = "Drame";
--here i added "" to the value because it is its type is a varchar and it contains a string 

-- C. Les films de plus de 100 minutes, par année
SELECT * FROM films WHERE duree > 100 ORDER BY annee;
--here i swiped the order of where and order by because we need to filter then sort the rows

-- D. Le programme avec les titres
SELECT f.titre, s.jour FROM films f JOIN seances s ON f.id = s.film_id;
--in this query i added on because the query will throw an error with identifying the related key between the two tables 

-- E. Les genres qui ont plus d'un film
SELECT genre, COUNT(*) AS total FROM films
GROUP BY genre
HAVING total > 1;
-- in this query i changed where with having because we need to filter the grouped rows 