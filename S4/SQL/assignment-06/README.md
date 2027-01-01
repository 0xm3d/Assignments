# Assignment 06: Count by group

**Concepts:** `COUNT`, `AVG`, `GROUP BY`, `JOIN`  
**Solution file:** [cine.sql](cine.sql)  
**Original brief:** [Compter par groupe](../assignment-10/bases-de-sql-le-cinema.pdf), page 7 (PDF, in French)

## The exercise

The manager wants figures, not lists.

## Questions and solutions

### Question 1

> How many films are there, and what is their average duration? Use one query that returns one row.

```sql
SELECT COUNT(*) AS total_films, round(AVG(duree) )AS average_duree FROM films;
```

### Question 2

> How many films are there per genre?

```sql
SELECT genre, COUNT(genre) AS total_films
FROM films
GROUP BY genre;
```

### Question 3

> How many screenings does each film have? Show the title and the count, highest first.

```sql
SELECT a.titre, COUNT(b.film_id) AS total_sessions
FROM films a
JOIN seances b
ON a.id = b.film_id
GROUP BY a.titre
ORDER BY total_sessions DESC;
```

## Expected result

- Question 1: 6 films, 113 minutes on average
- Question 2: 4 rows, including 2 dramas and 2 comedies
- Question 3: 4 rows, including 2 screenings for "Le Phare"

---

[← Assignment 05](../assignment-05/README.md) · [All assignments](../README.md) · [Assignment 07 →](../assignment-07/README.md)
