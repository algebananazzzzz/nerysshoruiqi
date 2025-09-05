--liquibase formatted sql

--changeset daniel:3
CREATE TABLE staff (
    staff_id VARCHAR(32) PRIMARY KEY,
    name VARCHAR(32) NOT NULL
);
--rollback DROP TABLE staff;

--changeset daniel:8
CREATE TABLE skill (
    staff_id VARCHAR(32) NOT NULL,
    cuisine VARCHAR(32) NOT NULL,
    PRIMARY KEY (staff_id, cuisine),
    FOREIGN KEY (staff_id) REFERENCES staff (staff_id),
    FOREIGN KEY (cuisine) REFERENCES cuisine (cuisine)
);
--rollback DROP TABLE skill;
