CREATE DATABASE DDL_ZharickPeña;
USE DDL_ZharickPeña;
 
CREATE TABLE Students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    birthdate DATE NOT NULL,
    age INT,
    email VARCHAR(100) UNIQUE,
    state VARCHAR(50),
    city VARCHAR(50),
    address VARCHAR(150),
    phone_number VARCHAR(20)
);


CREATE TABLE Program (
    Program_ID INT AUTO_INCREMENT PRIMARY KEY,
    Program_Code VARCHAR(10) UNIQUE,
    Program_Name VARCHAR(100),
    Faculty VARCHAR(50),
    Program_Director VARCHAR(100),
    Total_Credits INT
);
 

CREATE TABLE Student (
    Student_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Gender ENUM('Masculino', 'Femenino'),
    Birthdate DATE,
    Age INT,
    Email VARCHAR(100) UNIQUE,
    State VARCHAR(50),
    City VARCHAR(50),
    Address VARCHAR(150),
    Phone_Number VARCHAR(20),
    Program_ID INT,
    FOREIGN KEY (Program_ID) REFERENCES Program(Program_ID)
);
 

CREATE TABLE Professor (
    Professor_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    Category VARCHAR(50),
    State ENUM('Active', 'Inactive')
);
 

CREATE TABLE Course (
    Course_ID INT AUTO_INCREMENT PRIMARY KEY,
    Course_Code VARCHAR(10),
    Course_Name VARCHAR(100),
    Course_Credit INT,
    Weekly_Hours INT,
    Program_ID INT,
    FOREIGN KEY (Program_ID) REFERENCES Program(Program_ID)
);
 

 INSERT INTO Students (name, birthdate, age, email, state, city, address, phone_number, gender)
VALUES
('Sergio Alberto Reyes Gomez', '2000-04-05', 25, 'sereyes@usbbog.edu.co', 'Cundinamarca', 'Bogota', 'Carrera 8#22-13', '3017479559', 'masculino'),
('Maria de los Angeles Lourdes', '1999-12-05', 26, 'mlourdes@usbbog.edu.co', 'Valle del Cauca', 'Cali', 'Carrera 4#23-42', '3005217463', 'femenino'),
('Bryam Andres Benavides Medina', '1998-11-09', 26, 'babenavidesm@usbbog.edu.co', 'Cundinamarca', 'Bogota', 'Calle 72 #23-14', '3155586968', 'masculino'),
('David Enrique Suancha Hernandez', '2004-06-23', 21, 'desuancha@usbbog.edu.co', 'Cundinamarca', 'Bogota', 'Calle 94 #78-21', '3142126042', 'masculino'),
('Luisa Fernanda Gonzalez Guevara', '2004-09-07', 21, 'lfgonzalez@usbbog.edu.co', 'Cundinamarca', 'Bogota', 'Calle 22 #100-24', '3015859252', 'femenino'),
('Cristian Coke', '2001-05-05', 24, 'ccoke@usbbog.edu.co', 'Cundinamarca', 'Cota', 'Calle 112-25', '3016589774', 'masculino');

 INSERT INTO Professor (name, id,  email, state, category)
VALUES
('Osberth De Castro', '1007','ocastro@usbbog.edu.co', 'Inactive', 'Tiempo Completo'),
('Christian Benavides Horacio', '1007', 'cbenavides@usbbog.edu.co', 'Inactive', 'Tiempo Completo'),
('Danny Bercelio Gonzalez', '1007','ocastro@usbbog.edu.co', 'Inactive', 'Tiempo Completo'),
('Andres Horacio Coral', '1005' 'hcoral@usbbog.edu.co', 'Active', 'Tiempo Completo'),
('Hector Vega', '1004', 'hvega@usbbog.edu.co', 'Active', 'Tiempo Completo'),
('David Torres', '1008','dtorres@usbbog.edu.co', 'Active', 'Tiempo Completo'),
('Sergio Alberto Reyes Gomez', '1006', 'sereyes@usbbog.edu.co', 'Active', 'Tiempo Completo');

