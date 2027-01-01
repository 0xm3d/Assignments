# Assignment 07: Find the forgotten films

**Concepts:** `LEFT JOIN`, `IS NULL`, `COUNT`  
**Solution file:** [cine.sql](cine.sql)  
**Original brief:** [Trouver les films oubliés](../assignment-10/bases-de-sql-le-cinema.pdf), page 8 (PDF, in French)

## The exercise

Two films in the catalogue have no screening. The manager wants to find them without searching by hand.

## Questions and solutions

### Question 1

> Run the "screenings per film" query again. Which films are missing?

"Le Dernier Train" and "Sahara Express". The query is in [assignment 06](../assignment-06/README.md): its `JOIN` keeps only films that have a screening.

### Question 2

> Replace `JOIN` with `LEFT JOIN`. What appears for films with no screening?

```sql
SELECT a.titre, b.film_id
FROM films a
LEFT JOIN seances b
ON b.film_id = a.id;
```

The column from `seances` is `NULL`. The brief asks for the screening `id`; this solution shows `film_id`, which is also `NULL` when there is no screening.

### Question 3

> Show only the films with no screening.

```sql
SELECT a.titre, b.film_id
FROM films a
LEFT JOIN seances b
ON b.film_id = a.id
WHERE b.film_id IS NULL;
```

### Question 4

> Show every film with its number of screenings, with 0 for films that have none.

```sql
SELECT a.titre, count(b.film_id) AS total
FROM films a
LEFT JOIN seances b
ON b.film_id = a.id
GROUP BY a.titre
ORDER BY total desc;
```

Counting `b.film_id` ignores `NULL` values. `COUNT(*)` would give 1 instead of 0.

## Expected result

- Question 3 returns "Le Dernier Train" and "Sahara Express"
- Question 4 returns 6 rows, two of them with 0

---

[← Assignment 06](../assignment-06/README.md) · [All assignments](../README.md) · [Assignment 08 →](../assignment-08/README.md)
