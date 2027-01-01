# Assignment 05: Display the programme with a join

**Concepts:** `JOIN`, `ON`, aliases  
**Solution file:** [cine.sql](cine.sql)  
**Original brief:** [Afficher le programme avec une jointure](../assignment-10/bases-de-sql-le-cinema.pdf), page 6 (PDF, in French)

## The exercise

The programme at the entrance shows "film 1, film 3", but customers want titles. The answer combines `films` and `seances`.

## Questions and solutions

### Step 1

> Show every screening with the film title, day, time and room, sorted by day and then by time (questions 1 and 2 of the brief).

```sql
SELECT a.titre, b.jour, b.heure, b.salle
FROM films a
INNER JOIN seances b
ON a.id = b.film_id
ORDER BY jour, heure;
```

### Step 2

> Show only the programme for 15 January 2027.

```sql
SELECT a.titre, b.jour, b.heure, b.salle
FROM films a
INNER JOIN seances b
ON a.id = b.film_id
WHERE jour = "2027-01-15"
ORDER BY jour, heure;
```

### Step 3

> If the first query returns more than 6 rows, what is missing?

The `ON` condition. It pairs each screening with its own film; without it, every film is combined with every screening.

## Expected result

- The full programme has 6 rows, each with a title
- The programme for 15 January has 3 rows

---

[← Assignment 04](../assignment-04/README.md) · [All assignments](../README.md) · [Assignment 06 →](../assignment-06/README.md)
