--liquibase formatted sql

--changeset daniel:6
CREATE TABLE orders (
    date DATE NOT NULL,
    time TIME NOT NULL,
    orderID BIGINT PRIMARY KEY,
    cardID VARCHAR(19),
    totalPrice FLOAT NOT NULL CHECK (totalPrice >= 0),
    phone INT,
    FOREIGN KEY (cardID) REFERENCES card (cardID),
    FOREIGN KEY (phone) REFERENCES registration (phone)
);
--rollback DROP TABLE orders;

--changeset daniel:7
CREATE TABLE order_items (
    orderID BIGINT NOT NULL,
    item VARCHAR(32) NOT NULL,
    staffID VARCHAR(32) NOT NULL,
    FOREIGN KEY (orderID) REFERENCES orders (orderID),
    FOREIGN KEY (item) REFERENCES menu (item),
    FOREIGN KEY (staffID) REFERENCES staff (staffID)
);
--rollback DROP TABLE order_items;
