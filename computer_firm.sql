CREATE DATABASE IF NOT EXISTS computer_firm;
USE computer_firm;

CREATE TABLE IF NOT EXISTS Product (
    maker VARCHAR(10) NOT NULL,
    model VARCHAR(50) PRIMARY KEY,
    type VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS PC (
    code INT PRIMARY KEY,
    model VARCHAR(50) NOT NULL,
    speed SMALLINT NOT NULL,
    ram SMALLINT NOT NULL,
    hd REAL NOT NULL,
    cd VARCHAR(10) NOT NULL,
    price DECIMAL(10, 2),
    FOREIGN KEY (model) REFERENCES Product(model)
);

CREATE TABLE IF NOT EXISTS Laptop (
    code INT PRIMARY KEY,
    model VARCHAR(50) NOT NULL,
    speed SMALLINT NOT NULL,
    ram SMALLINT NOT NULL,
    hd REAL NOT NULL,
    price DECIMAL(10, 2),
    screen TINYINT NOT NULL,
    FOREIGN KEY (model) REFERENCES Product(model)
);

CREATE TABLE IF NOT EXISTS Printer (
    code INT PRIMARY KEY,
    model VARCHAR(50) NOT NULL,
    color CHAR(1) NOT NULL,
    type VARCHAR(10) NOT NULL,
    price DECIMAL(10, 2),
    FOREIGN KEY (model) REFERENCES Product(model)
);

INSERT INTO Product (maker, model, type) VALUES
('B', '1121', 'PC'),
('A', '1232', 'PC'),
('A', '1233', 'PC'),
('E', '1260', 'PC'),
('A', '1276', 'Printer'),
('D', '1288', 'Printer'),
('A', '1298', 'Laptop'),
('C', '1321', 'Laptop'),
('A', '1401', 'Printer'),
('A', '1408', 'Printer'),
('D', '1433', 'Printer'),
('E', '1434', 'Printer'),
('B', '1750', 'Laptop'),
('A', '1752', 'Laptop'),
('E', '2111', 'PC'),
('E', '2112', 'PC');

INSERT INTO PC (code, model, speed, ram, hd, cd, price) VALUES
(1, '1232', 500, 64, 5, '12x', 600.00),
(2, '1121', 750, 128, 14, '40x', 850.00),
(3, '1233', 500, 64, 5, '12x', 600.00),
(4, '1121', 600, 128, 14, '40x', 850.00),
(5, '1121', 600, 128, 8, '40x', 850.00),
(6, '1233', 750, 128, 20, '50x', 950.00),
(7, '1232', 500, 32, 10, '12x', 400.00),
(8, '1232', 450, 64, 8, '24x', 350.00),
(9, '1232', 450, 32, 10, '24x', 350.00),
(10, '1260', 500, 32, 10, '12x', 350.00),
(11, '1233', 900, 128, 40, '40x', 980.00);

INSERT INTO Laptop (code, model, speed, ram, hd, price, screen) VALUES
(1, '1298', 350, 32, 4, 700.00, 11),
(2, '1321', 500, 64, 8, 970.00, 12),
(3, '1750', 750, 128, 12, 1200.00, 14),
(4, '1298', 600, 64, 10, 1050.00, 15),
(5, '1752', 750, 128, 10, 1150.00, 14),
(6, '1298', 450, 64, 10, 950.00, 12);

INSERT INTO Printer (code, model, color, type, price) VALUES
(1, '1276', 'n', 'Laser', 400.00),
(2, '1433', 'y', 'Jet', 270.00),
(3, '1434', 'y', 'Jet', 290.00),
(4, '1401', 'n', 'Matrix', 150.00),
(5, '1408', 'n', 'Matrix', 270.00),
(6, '1288', 'n', 'Laser', 400.00);


