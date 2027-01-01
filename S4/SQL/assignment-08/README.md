# Assignment 08: Repair five queries

**Concepts:** SQL debugging, `GROUP BY`, `HAVING`, `JOIN`  
**Solution file:** [cine.sql](cine.sql)  
**Original brief:** [Réparer 5 requêtes](../assignment-10/bases-de-sql-le-cinema.pdf), page 9 (PDF, in French)

## The exercise

A colleague left five faulty queries. Three cause an error. The other two, **A** and **D**, run but return a wrong result, which makes them the most dangerous. The task is to find the cause of each problem and fix it.

## Questions and solutions

### A. The title and duration of each film

**Broken query**

```sql
SELECT titre duree FROM films;
```

**Problem:** only one column is returned. Without a comma, `duree` is read as an alias for `titre`.

**Solution**

```sql
SELECT titre, duree FROM films;
```

### B. The dramas

**Broken query**

```sql
SELECT * FROM films WHERE genre = Drame;
```

**Problem:** MySQL reports an unknown column. Without quotes, `Drame` is read as a column name.

**Solution**

```sql
SELECT * FROM films WHERE genre = "Drame";
```

### C. Films longer than 100 minutes, by year

**Broken query**

```sql
SELECT * FROM films ORDER BY annee WHERE duree > 100;
```

**Problem:** MySQL reports a syntax error. `WHERE` must come before `ORDER BY`.

**Solution**

```sql
SELECT * FROM films WHERE duree > 100 ORDER BY annee;
```

### D. The programme with titles

**Broken query**

```sql
SELECT f.titre, s.jour FROM films f JOIN seances s;
```

**Problem:** 36 rows are returned instead of 6. Without `ON`, every film is combined with every screening.

**Solution**

```sql
SELECT f.titre, s.jour FROM films f JOIN seances s ON f.id = s.film_id;
```

### E. Genres with more than one film

**Broken query**

```sql
SELECT genre, COUNT(*) FROM films
WHERE COUNT(*) > 1 GROUP BY genre;
```

**Problem:** MySQL reports an invalid use of a group function. `WHERE` filters rows before grouping; `HAVING` filters the groups afterwards.

**Solution**

```sql
SELECT genre, COUNT(*) AS total FROM films
GROUP BY genre
HAVING total > 1;
```

## Expected result

- All five queries do what their description says
- The two silently wrong queries are identified

---

[← Assignment 07](../assignment-07/README.md) · [All assignments](../README.md) · [Assignment 09 →](../assignment-09/README.md)
