--liquibase formatted sql

--changeset daniel:1
CREATE TABLE cuisine (
    cuisine VARCHAR(32) PRIMARY KEY
);
--rollback DROP TABLE cuisine;

--changeset daniel:2
CREATE TABLE menu (
    item VARCHAR(32) PRIMARY KEY,
    price FLOAT NOT NULL CHECK (price >= 0),
    cuisine VARCHAR(32) NOT NULL,
    FOREIGN KEY (cuisine) REFERENCES cuisine (cuisine)
);
--rollback DROP TABLE menu;
