--liquibase formatted sql

--changeset daniel:4
CREATE TABLE registration (
    date DATE NOT NULL,
    time TIME NOT NULL,
    phone INT PRIMARY KEY,
    firstName VARCHAR(128) NOT NULL,
    lastName VARCHAR(128) NOT NULL
);
--rollback DROP TABLE registration;

--changeset daniel:5
CREATE TABLE card (
    cardID VARCHAR(19) PRIMARY KEY,
    cardType VARCHAR(32) NOT NULL
);
--rollback DROP TABLE card;
