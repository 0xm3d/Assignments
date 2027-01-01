# SQL Basics: The Cinema

Ten progressive SQL exercises completed during **Sprint 5** of the **YouCode Maroc** program. The first nine build and query a small cinema database; the last one designs a hair salon database from scratch.

| | |
|---|---|
| **Author** | Mohamed Bouhadi |
| **Program** | YouCode Maroc, class (403) A1 2026/2027 |
| **Database** | MySQL 8 |
| **Brief** | [Bases de SQL : le cinéma](assignment-10/bases-de-sql-le-cinema.pdf) (PDF, in French) |

## Assignments

Open an assignment to read each question from the original exercise with its solution underneath.

| # | Assignment | Concepts | Solution |
|---|---|---|---|
| 01 | [Create the films table](assignment-01/README.md) | `CREATE DATABASE`, `CREATE TABLE`, `PRIMARY KEY` | [schema.sql](assignment-01/schema.sql) |
| 02 | [Read, filter and sort](assignment-02/README.md) | `SELECT`, `WHERE`, `ORDER BY`, `LIMIT` | [cine.sql](assignment-02/cine.sql) |
| 03 | [Insert, update and delete safely](assignment-03/README.md) | `INSERT`, `UPDATE`, `DELETE` | [cine.sql](assignment-03/cine.sql) |
| 04 | [Link screenings to films](assignment-04/README.md) | `FOREIGN KEY`, 1-N relationship | [cine.sql](assignment-04/cine.sql), [diagram](assignment-04/erd.jpg) |
| 05 | [Display the programme](assignment-05/README.md) | `JOIN`, `ON`, aliases | [cine.sql](assignment-05/cine.sql) |
| 06 | [Count by group](assignment-06/README.md) | `COUNT`, `AVG`, `GROUP BY` | [cine.sql](assignment-06/cine.sql) |
| 07 | [Find films with no screening](assignment-07/README.md) | `LEFT JOIN`, `IS NULL` | [cine.sql](assignment-07/cine.sql) |
| 08 | [Repair five broken queries](assignment-08/README.md) | Debugging, `HAVING` | [cine.sql](assignment-08/cine.sql) |
| 09 | [Calculate revenue per film](assignment-09/README.md) | Three-table `JOIN`, `SUM` | [cine.sql](assignment-09/cine.sql) |
| 10 | [Final exercise: the hair salon](assignment-10/README.md) | Full database design | [salon.sql](assignment-10/salon.sql), [diagram](assignment-10/erd.png) |

## Database design

### Cinema (`cine`)

A film has many screenings, and a screening has many tickets.

```mermaid
erDiagram
    films ||--o{ seances : "is shown in"
    seances ||--o{ billets : "sells"

    films {
        INT id PK
        VARCHAR titre
        VARCHAR genre
        SMALLINT duree
        SMALLINT annee
    }
    seances {
        INT id PK
        INT film_id FK
        VARCHAR salle
        DATE jour
        TIME heure
        DECIMAL prix
    }
    billets {
        INT id PK
        INT seance_id FK
        VARCHAR client
        SMALLINT places
    }
```

### Hair salon (`salon`)

An appointment links one client to one service at a given day and time.

```mermaid
erDiagram
    clients ||--o{ appointments : "books"
    services ||--o{ appointments : "is booked in"

    clients {
        INT id PK
        VARCHAR full_name
        VARCHAR phone UK
    }
    services {
        INT id PK
        VARCHAR name UK
        DECIMAL prix
    }
    appointments {
        INT id PK
        INT client_id FK
        INT service_id FK
        DATE app_day
        TIME hour
    }
```

## Getting started

You need MySQL 8 and a terminal with Bash. Run these commands from the root of this folder, replacing `root` with your MySQL user if needed.

### Cinema database

Assignments 01 to 09 share the `cine` database and **must run in order**, because each one relies on the data left by the previous ones.

```bash
mysql -u root -p --default-character-set=utf8mb4 < assignment-01/schema.sql

for n in 02 03 04 05 06 07 08 09; do
  sed -E 's/--([^ -])/-- \1/' "assignment-$n/cine.sql"
  echo
done | mysql -u root -p --default-character-set=utf8mb4 --table --force cine
```

- `sed` adds the space MySQL requires after `--` in comments. It does not modify the files.
- **One error is expected.** Assignment 04 deliberately adds a screening for film 99, which does not exist, and the foreign key rejects it (`ERROR 1452`). `--force` lets the remaining queries run.

To start again, run `DROP DATABASE cine;` first.

### Salon database

> **Warning:** `salon.sql` drops any existing database named `salon` before recreating it.

```bash
mysql -u root -p --default-character-set=utf8mb4 --table < assignment-10/salon.sql
```

## Selected results

**Revenue per film** (assignment 09), calculated as ticket price × seats sold:

| Film | Revenue |
|---|---:|
| Planète Zéro | 300 |
| Rire à Rabat | 200 |
| Le Phare | 120 |
| Mes Voisins | 30 |

**Revenue per service** (assignment 10):

| Service | Revenue |
|---|---:|
| Color | 660 |
| Blow-dry | 300 |
| Cut | 240 |

## Debugging summary

Assignment 08 repairs five queries. Queries A and D are the most dangerous: they run without an error but return wrong results.

| Query | Symptom | Cause | Fix |
|---|---|---|---|
| A | One column instead of two | Missing comma, so `duree` becomes an alias of `titre` | `SELECT titre, duree` |
| B | Unknown column error | Text value written without quotes | `genre = "Drame"` |
| C | Syntax error | `ORDER BY` placed before `WHERE` | Filter first, then sort |
| D | 36 rows instead of 6 | No `ON`, so every film is paired with every screening | `ON f.id = s.film_id` |
| E | Invalid use of group function | `WHERE` cannot filter on an aggregate | `HAVING total > 1` |

## Key takeaways

- **Check before changing.** Run a `SELECT` with the same `WHERE` before any `UPDATE` or `DELETE`.
- **Reference, don't repeat.** Storing `film_id` instead of the title keeps each fact in one place.
- **`JOIN` or `LEFT JOIN`.** `JOIN` keeps only matching rows; `LEFT JOIN` also keeps films with no screening.
- **Count the right thing.** After a `LEFT JOIN`, `COUNT(*)` gives 1 for an empty match, while counting a column from the right table gives 0.
- **`WHERE` or `HAVING`.** `WHERE` filters rows before grouping; `HAVING` filters the groups.
