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

--changeset daniel:3
CREATE TABLE staff (
    staff_id VARCHAR(32) PRIMARY KEY,
    name VARCHAR(32) NOT NULL
);
--rollback DROP TABLE staff;

--changeset daniel:4
CREATE TABLE skill (
    staff_id VARCHAR(32) NOT NULL,
    cuisine VARCHAR(32) NOT NULL,
    PRIMARY KEY (staff_id, cuisine),
    FOREIGN KEY (staff_id) REFERENCES staff (staff_id),
    FOREIGN KEY (cuisine) REFERENCES cuisine (cuisine)
);
--rollback DROP TABLE skill;

--changeset daniel:5
CREATE TABLE registration (
    date DATE NOT NULL,
    time TIME NOT NULL,
    phone INT PRIMARY KEY,
    firstname VARCHAR(128) NOT NULL,
    lastname VARCHAR(128) NOT NULL
);
--rollback DROP TABLE registration;

--changeset daniel:6
CREATE TABLE card (
    card_id VARCHAR(19) PRIMARY KEY,
    card_type VARCHAR(32) NOT NULL
);
--rollback DROP TABLE card;

--changeset daniel:7
CREATE TABLE orders (
    date DATE NOT NULL,
    time TIME NOT NULL,
    order_id BIGINT PRIMARY KEY,
    card_id VARCHAR(19),
    total_price FLOAT NOT NULL CHECK (total_price >= 0),
    phone INT,
    FOREIGN KEY (card_id) REFERENCES card (card_id),
    FOREIGN KEY (phone) REFERENCES registration (phone)
);
--rollback DROP TABLE orders;

--changeset daniel:8
CREATE TABLE order_items (
    order_id BIGINT NOT NULL,
    item VARCHAR(32) NOT NULL,
    staff_id VARCHAR(32) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders (order_id),
    FOREIGN KEY (item) REFERENCES menu (item),
    FOREIGN KEY (staff_id) REFERENCES staff (staff_id)
);
--rollback DROP TABLE order_items;
