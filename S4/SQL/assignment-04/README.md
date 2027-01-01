# Assignment 04: Link screenings to films

**Concepts:** `FOREIGN KEY`, 1-N relationship, `DATE`, `DECIMAL`  
**Solution file:** [cine.sql](cine.sql)  
**Original brief:** [Relier les séances aux films](../assignment-10/bases-de-sql-le-cinema.pdf), page 5 (PDF, in French)

## The exercise

A film is shown several times, so screenings go in a second table, `seances`.

## Questions and solutions

### Question 1

> Draw the two tables and the link between them.

One film has **many** screenings; one screening shows **one** film.

<img src="erd.jpg" alt="Hand-drawn diagram linking films.id to seances.film_id" width="420">

### Question 2

> Complete the foreign key, then create the `seances` table.

```sql
CREATE TABLE seances (
  id INT AUTO_INCREMENT PRIMARY KEY,
  film_id INT NOT NULL,
  salle VARCHAR(20) NOT NULL,
  jour DATE NOT NULL,
  heure TIME NOT NULL,
  prix DECIMAL(5,2) NOT NULL,
  FOREIGN KEY (film_id) REFERENCES films(id)
);
```

### Question 3

> Insert the six screenings provided.

```sql
INSERT INTO seances (film_id, salle, jour, heure, prix) VALUES
(1, 'Salle 1', '2027-01-15', '18:00', 40),
(1, 'Salle 2', '2027-01-16', '20:30', 50),
(2, 'Salle 1', '2027-01-15', '20:30', 50),
(3, 'Salle 2', '2027-01-15', '21:00', 60),
(3, 'Salle 1', '2027-01-17', '16:00', 40),
(5, 'Salle 2', '2027-01-17', '14:00', 30);
```

### Question 4

> Try to add a screening for film 99. Read the error and explain it.

```sql
INSERT INTO seances (film_id, salle, jour, heure, prix) VALUES
(99, 'Salle 1', '2027-01-15', '18:00', 40);
```

**This error is expected.** MySQL returns `ERROR 1452` because no film has `id` 99, and the foreign key refuses a screening that points to a missing film.

## Expected result

- `seances` contains 6 rows
- The screening for film 99 is rejected

## Why `film_id` and not the title?

The title stays in one place, the `films` table. If it changes, no screening needs updating, and two films with the same title cannot be confused.

---

[← Assignment 03](../assignment-03/README.md) · [All assignments](../README.md) · [Assignment 05 →](../assignment-05/README.md)
