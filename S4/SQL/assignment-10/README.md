# Assignment 10: Final exercise: the hair salon database

**Concepts:** `CREATE TABLE`, `FOREIGN KEY`, `INSERT`, `JOIN`, `LEFT JOIN`, `GROUP BY`  
**Solution file:** [salon.sql](salon.sql)  
**Original brief:** [Exercice final : la base du salon de coiffure](bases-de-sql-le-cinema.pdf), page 11 (PDF, in French)

## The exercise

A hair salon keeps its appointments in a notebook. The task is to build its database from scratch, with no model to follow.

What the manager explains:

- She knows the name and phone number of each client.
- Each service has a name and a price.
- An appointment is one client, one service, one day and one time.

## Questions and solutions

### Question 1

> Draw the 3 tables and their links.

![Diagram linking clients and services to appointments](erd.png)

### Question 2

> Create the `salon` database and its tables.

```sql
DROP DATABASE IF EXISTS salon;

CREATE DATABASE salon CHARACTER SET utf8mb4;

USE salon;

CREATE TABLE clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL
);

CREATE TABLE services (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    prix DECIMAL(8, 2) NOT NULL
);

CREATE TABLE appointments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    service_id INT NOT NULL,
    app_day DATE NOT NULL DEFAULT (current_date),
    hour TIME NOT NULL DEFAULT (current_time),
    foreign key (client_id) references clients(id),
    foreign key (service_id) references services(id)
);
```

### Question 3

> Add 4 clients, 3 services and 6 appointments. One client must have no appointment.

```sql
INSERT INTO clients(full_name, phone) VALUES
("Naima Ali", "0612345678"),
("Fatima Ait", "0614789678"),
("Hafsa Williams", "0600785678"),
("Rosa Will", "0612000078");

INSERT INTO services(name, prix) VALUES
("Cut", 120),
("Color", 220),
("Blow-dry", 300);

INSERT INTO appointments(client_id, service_id, app_day, hour) VALUES
(1, 2, "2027-01-03", "10:00:00"),
(2, 2, "2027-01-03", "12:00:00"),
(1, 1, "2027-01-04", "10:30:00"),
(1, 3, "2027-01-04", "14:00:00"),
(3, 2, "2027-01-05", "10:00:00"),
(3, 1, "2027-01-06", "10:00:00");
```

### Question 4

> Write the queries that answer the manager.

**The schedule for a chosen day, sorted by time, with the client and service**

```sql
SELECT c.full_name, s.name, a.hour
FROM clients c
INNER JOIN appointments a
ON c.id = a.client_id
INNER JOIN services s
ON s.id = a.service_id
WHERE a.app_day = "2027-01-04"
ORDER BY a.hour;
```

**The total revenue of each service**

```sql
SELECT s.name, SUM(s.prix) AS revenue
FROM services s
INNER JOIN appointments a
ON s.id = a.service_id
GROUP BY s.name
ORDER BY revenue DESC;
```

**The clients with no appointment**

```sql
SELECT c.full_name, a.app_day
FROM clients c
LEFT JOIN appointments a
ON c.id = a.client_id
WHERE a.id IS NULL;
```

### Question 5

> Put everything in a single `salon.sql` file that runs from start to finish without errors.

See [salon.sql](salon.sql).

## Expected result

- 3 tables, with 2 foreign keys in the appointments table
- No client name is copied into the appointments
- The 3 queries return the correct result
- `salon.sql` runs in one go

---

[← Assignment 09](../assignment-09/README.md) · [All assignments](../README.md)
