CREATE DATABASE cine CHARACTER SET utf8mb4;
USE cine;
CREATE TABLE films (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    genre VARCHAR(100) NOT NULL,
    duree SMALLINT NOT NULL,
    annee SMALLINT NOT NULL
);
INSERT INTO films (titre, genre, duree, annee)
VALUES ('Le Phare', 'Drame', 110, 2021),
    ('Rire à Rabat', 'Comédie', 95, 2023),
    ('Planète Zéro', 'Science-fiction', 140, 2022),
    ('Le Dernier Train', 'Drame', 125, 2019),
    ('Mes Voisins', 'Comédie', 88, 2024),
    ('Nuit Noire', 'Horreur', 102, 2024);