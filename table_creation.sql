-- DROP DATABASE IF EXISTS  PAWBASE;

CREATE DATABASE PAWBASE;
USE PAWBASE;

CREATE TABLE owners(
    owner_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    is_good_person VARCHAR(4)
);

CREATE TABLE vets(
    vet_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    doctor_type VARCHAR(50)
);


CREATE TABLE pets (
    pet_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    owner_id INT,
    vet_id INT,
    animal VARCHAR(50),
    species VARCHAR(50),
    FOREIGN KEY (owner_id) REFERENCES owners(owner_id),
    FOREIGN KEY (vet_id) REFERENCES vets(vet_id)
);


SELECT * FROM pets LIMIT 20;