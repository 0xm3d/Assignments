# Assignment 01: Create the films table

**Concepts:** `CREATE DATABASE`, `CREATE TABLE`, SQL types, `PRIMARY KEY`  
**Solution file:** [schema.sql](schema.sql)  
**Original brief:** [Créer la table des films](../assignment-10/bases-de-sql-le-cinema.pdf), page 2 (PDF, in French)

## The exercise

A small cinema wants to store its films in a database. This database is reused in assignments 02 to 09.

## Questions and solutions

### Question 1

> Create the `cine` database.

```sql
CREATE DATABASE cine CHARACTER SET utf8mb4;

USE cine;
```

### Question 2

> Complete the `films` table. The brief gives `id` and `titre`; add `genre` (short text), `duree` (whole number of minutes) and `annee` (whole number), all required.

```sql
CREATE TABLE films (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    genre VARCHAR(100) NOT NULL,
    duree SMALLINT NOT NULL,
    annee SMALLINT NOT NULL
);
```

### Question 3

> Insert the six films provided.

```sql
INSERT INTO films (titre, genre, duree, annee)
VALUES ('Le Phare', 'Drame', 110, 2021),
    ('Rire à Rabat', 'Comédie', 95, 2023),
    ('Planète Zéro', 'Science-fiction', 140, 2022),
    ('Le Dernier Train', 'Drame', 125, 2019),
    ('Mes Voisins', 'Comédie', 88, 2024),
    ('Nuit Noire', 'Horreur', 102, 2024);
```

### Question 4

> Look at the `id` column. Who wrote those numbers?

MySQL did: `AUTO_INCREMENT` gives each new row the next number. `PRIMARY KEY` guarantees that each `id` is unique and identifies exactly one film.

## Expected result

- The table has 5 columns
- It contains 6 films, with ids 1 to 6

---

[All assignments](../README.md) · [Assignment 02 →](../assignment-02/README.md)
