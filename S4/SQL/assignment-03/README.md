# Assignment 03: Insert, update and delete safely

**Concepts:** `INSERT`, `UPDATE`, `DELETE`, `WHERE`  
**Solution file:** [cine.sql](cine.sql)  
**Original brief:** [Ajouter, modifier, supprimer sans accident](../assignment-10/bases-de-sql-le-cinema.pdf), page 4 (PDF, in French)

## The exercise

The cinema programme changes. An `UPDATE` or `DELETE` without `WHERE` affects every row, so the rule is to run a `SELECT` first to check which row will be touched.

## Questions and solutions

### Question 1

> Add the film "Sahara Express": Aventure, 118 minutes, 2025.

```sql
INSERT INTO films (titre, genre, duree, annee)
VALUES ("Sahara Express", 'Aventure', 118, 2025);
```

### Question 2

> The duration of "Mes Voisins" is wrong. Find its `id` with a `SELECT`.

```sql
SELECT *
FROM films
WHERE titre LIKE "%Mes Voisins%";
```

### Question 3

> Set its duration to 90 using that `id`.

```sql
UPDATE films
SET duree = 90
WHERE id = 5;
```

### Question 4

> "Nuit Noire" is no longer showing. Check with a `SELECT`, then delete it.

```sql
SELECT *
FROM films
WHERE titre = "Nuit Noire";

DELETE FROM films
WHERE id = 6;
```

### Question 5

> Show the whole table. What is the `id` of "Sahara Express"? Is number 6 reused?

```sql
SELECT * FROM films;
```

"Sahara Express" has `id` 7. Number 6 is not reused after "Nuit Noire" is deleted.

## Expected result

- The table contains 6 films
- "Mes Voisins" lasts 90 minutes and the other durations are unchanged
- "Nuit Noire" is gone

---

[← Assignment 02](../assignment-02/README.md) · [All assignments](../README.md) · [Assignment 04 →](../assignment-04/README.md)
