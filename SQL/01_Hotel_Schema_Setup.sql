CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address TEXT
);


CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(20),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);


INSERT INTO users VALUES ('21wrcxuy', 'John Doe', '9700000000', 'john@example.com', 'Street Y, ABC City');
INSERT INTO items VALUES ('itm-a9e8', 'Tawa Paratha', 18), ('itm-a07v', 'Mix Veg', 89), ('itm-cola', 'Coke', 50);
INSERT INTO bookings VALUES 
('bk-09f3', '2021-09-23 07:36:48', 'rm-101', '21wrcxuy'),
('bk-nov1', '2021-11-05 10:00:00', 'rm-202', '21wrcxuy');
INSERT INTO booking_commercials VALUES 
('q34r', 'bk-09f3', 'bl-0a87', '2021-09-23 12:03:22', 'itm-a9e8', 3),
('q3o4', 'bk-09f3', 'bl-0a87', '2021-09-23 12:03:22', 'itm-a07v', 1),
('q3nov', 'bk-nov1', 'bl-nov1', '2021-11-05 14:00:00', 'itm-cola', 5);