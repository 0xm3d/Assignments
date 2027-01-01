CREATE TABLE billets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    seance_id INT NOT NULL,
    client VARCHAR(100) NOT NULL,
    places SMALLINT NOT NULL DEFAULT 1,
    foreign key (seance_id) references seances(id)
);

INSERT INTO billets (seance_id, client, places) VALUES
(1, 'Client A', 2), (1, 'Client B', 1), (3, 'Client C', 4),
(4, 'Client D', 2), (4, 'Client E', 3), (6, 'Client F', 1);

SELECT b.client, f.titre, s.jour, b.places
FROM billets b   
INNER JOIN seances s  
ON b.seance_id = s.id
INNER JOIN films f
ON s.film_id = f.id;

SELECT f.titre, ROUND(SUM(s.prix * b.places)) AS revenue
FROM billets b   
INNER JOIN seances s  
ON b.seance_id = s.id
INNER JOIN films f
ON s.film_id = f.id
GROUP BY f.titre
ORDER BY revenue DESC;