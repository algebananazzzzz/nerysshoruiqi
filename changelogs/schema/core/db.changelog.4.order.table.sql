--liquibase formatted sql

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
