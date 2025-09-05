--liquibase formatted sql

--changeset daniel:3
CREATE TABLE IF NOT EXISTS staff (
    staffID VARCHAR(32) PRIMARY KEY,
    name VARCHAR(32) NOT NULL
);
--rollback DROP TABLE staff;

--changeset daniel:8
CREATE TABLE skill (
    staffID VARCHAR(32) NOT NULL,
    cuisine VARCHAR(32) NOT NULL,
    PRIMARY KEY (staffID, cuisine),
    FOREIGN KEY (staffID) REFERENCES staff (staffID),
    FOREIGN KEY (cuisine) REFERENCES cuisine (cuisine)
);
--rollback DROP TABLE skill;
