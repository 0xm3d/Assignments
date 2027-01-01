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


SELECT c.full_name, s.name, a.hour
FROM clients c
INNER JOIN appointments a
ON c.id = a.client_id
INNER JOIN services s 
ON s.id = a.service_id
WHERE a.app_day = "2027-01-04"
ORDER BY a.hour;

SELECT s.name, SUM(s.prix) AS revenue
FROM services s 
INNER JOIN appointments a
ON s.id = a.service_id
GROUP BY s.name
ORDER BY revenue DESC;

SELECT c.full_name, a.app_day
FROM clients c 
LEFT JOIN appointments a
ON c.id = a.client_id;


SELECT c.full_name, a.app_day
FROM clients c 
LEFT JOIN appointments a
ON c.id = a.client_id
WHERE a.id IS NULL;