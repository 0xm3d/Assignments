CREATE TABLE seances (
  id INT AUTO_INCREMENT PRIMARY KEY,
  film_id INT NOT NULL,
  salle VARCHAR(20) NOT NULL,
  jour DATE NOT NULL,
  heure TIME NOT NULL,
  prix DECIMAL(5,2) NOT NULL,
  FOREIGN KEY (film_id) REFERENCES films(id)
);

INSERT INTO seances (film_id, salle, jour, heure, prix) VALUES
(1, 'Salle 1', '2027-01-15', '18:00', 40),
(1, 'Salle 2', '2027-01-16', '20:30', 50),
(2, 'Salle 1', '2027-01-15', '20:30', 50),
(3, 'Salle 2', '2027-01-15', '21:00', 60),
(3, 'Salle 1', '2027-01-17', '16:00', 40),
(5, 'Salle 2', '2027-01-17', '14:00', 30);


--trying to insert q none existing movies 

INSERT INTO seances (film_id, salle, jour, heure, prix) VALUES
(99, 'Salle 1', '2027-01-15', '18:00', 40);