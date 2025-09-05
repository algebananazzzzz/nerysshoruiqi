--liquibase formatted sql

--changeset daniel:4
CREATE TABLE registration (
    date DATE NOT NULL,
    time TIME NOT NULL,
    phone INT PRIMARY KEY,
    firstname VARCHAR(128) NOT NULL,
    lastname VARCHAR(128) NOT NULL
);
--rollback DROP TABLE registration;

--changeset daniel:5
CREATE TABLE card (
    card_id VARCHAR(19) PRIMARY KEY,
    card_type VARCHAR(32) NOT NULL
);
--rollback DROP TABLE card;
