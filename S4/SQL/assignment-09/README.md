# Assignment 09: Calculate revenue per film

**Concepts:** `FOREIGN KEY`, `JOIN`, `SUM`, `GROUP BY`  
**Solution file:** [cine.sql](cine.sql)  
**Original brief:** [Calculer la recette des films](../assignment-10/bases-de-sql-le-cinema.pdf), page 10 (PDF, in French)

## The exercise

The cinema now sells tickets. A ticket is for one screening, and one person can buy several seats.

## Questions and solutions

### Question 1

> Create the `billets` table with `id`, `seance_id`, `client` and `places`, and link it to the right table.

```sql
CREATE TABLE billets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    seance_id INT NOT NULL,
    client VARCHAR(100) NOT NULL,
    places SMALLINT NOT NULL DEFAULT 1,
    foreign key (seance_id) references seances(id)
);
```

### Question 2

> Insert the six tickets provided.

```sql
INSERT INTO billets (seance_id, client, places) VALUES
(1, 'Client A', 2), (1, 'Client B', 1), (3, 'Client C', 4),
(4, 'Client D', 2), (4, 'Client E', 3), (6, 'Client F', 1);
```

### Question 3

> Show each ticket with the client, film title, day and number of seats.

```sql
SELECT b.client, f.titre, s.jour, b.places
FROM billets b
INNER JOIN seances s
ON b.seance_id = s.id
INNER JOIN films f
ON s.film_id = f.id;
```

`billets` does not know the film, so `seances` makes the link between the two.

### Question 4

> Show the revenue of each film, highest first.

```sql
SELECT f.titre, ROUND(SUM(s.prix * b.places)) AS revenue
FROM billets b
INNER JOIN seances s
ON b.seance_id = s.id
INNER JOIN films f
ON s.film_id = f.id
GROUP BY f.titre
ORDER BY revenue DESC;
```

### Question 5

> Check one revenue figure by hand.

"Rire à Rabat": 4 seats × 50 = **200**, which matches the query.

## Expected result

- The ticket list has 6 rows
- Revenue: Planète Zéro 300, Rire à Rabat 200, Le Phare 120, Mes Voisins 30
- A ticket for screening 99 is rejected

---

[← Assignment 08](../assignment-08/README.md) · [All assignments](../README.md) · [Assignment 10 →](../assignment-10/README.md)
