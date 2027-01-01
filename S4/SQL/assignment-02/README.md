# Assignment 02: Read, filter and sort

**Concepts:** `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`  
**Solution file:** [cine.sql](cine.sql)  
**Original brief:** [Lire, filtrer et trier](../assignment-10/bases-de-sql-le-cinema.pdf), page 3 (PDF, in French)

## The exercise

The cinema manager asks questions, and each one is answered with a query on the `films` table.

## Questions and solutions

### Question 1

> Run the model query and explain what each line does.

```sql
SELECT titre, annee
FROM films
WHERE annee = 2024
ORDER BY titre;
```

`SELECT` chooses the columns, `FROM` the table, `WHERE` keeps only films from 2024, and `ORDER BY` sorts them by title.

### Question 2

> Show the title and duration of all comedies.

```sql
SELECT titre, duree
FROM films
WHERE genre = 'Comédie';
```

### Question 3

> Show the title and duration of films longer than 100 minutes, longest first.

```sql
SELECT titre, duree
FROM films
WHERE duree > 100
ORDER BY duree DESC;
```

### Question 4

> Show the 3 most recent films.

```sql
SELECT titre, annee
FROM films
ORDER BY annee DESC
LIMIT 3;
```

## Expected result

- Question 2 returns 2 films
- Question 3 returns 4 films, with "Planète Zéro" first
- Question 4 returns 3 films, none before 2023

---

[← Assignment 01](../assignment-01/README.md) · [All assignments](../README.md) · [Assignment 03 →](../assignment-03/README.md)
