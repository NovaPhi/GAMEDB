#DROP SCHEMA IF EXISTS second_schema;

CREATE SCHEMA second_schema;
USE second_schema;

CREATE TABLE prueba (
    idPrueba INT NOT NULL ,
    nombre VARCHAR(30),
    PRIMARY KEY(idPrueba),
    password VARCHAR(30)
);


use sakila;
SELECT DATABASE();
show tables;
