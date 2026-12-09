CREATE DATABASE IF NOT EXISTS ships_db;
USE ships_db;

CREATE TABLE IF NOT EXISTS Classes (
    class VARCHAR(50) PRIMARY KEY,
    type VARCHAR(2) NOT NULL,
    country VARCHAR(20) NOT NULL,
    numGuns TINYINT,
    bore REAL,
    displacement INT
);

CREATE TABLE IF NOT EXISTS Ships (
    name VARCHAR(50) PRIMARY KEY,
    class VARCHAR(50) NOT NULL,
    launched SMALLINT,
    FOREIGN KEY (class) REFERENCES Classes(class)
);

CREATE TABLE IF NOT EXISTS Battles (
    name VARCHAR(20) PRIMARY KEY,
    date DATETIME NOT NULL
);

CREATE TABLE IF NOT EXISTS Outcomes (
    ship VARCHAR(50) NOT NULL,
    battle VARCHAR(20) NOT NULL,
    result VARCHAR(10) NOT NULL,
    PRIMARY KEY (ship, battle),
    FOREIGN KEY (battle) REFERENCES Battles(name)
);

INSERT INTO Classes (class, type, country, numGuns, bore, displacement) VALUES
('Bismarck', 'bb', 'Germany', 8, 15, 42000),
('Iowa', 'bb', 'USA', 9, 16, 46000),
('Kongo', 'bc', 'Japan', 8, 14, 32000),
('North Carolina', 'bb', 'USA', 12, 16, 37000),
('Renown', 'bc', 'Gt.Britain', 6, 15, 32000),
('Revenge', 'bb', 'Gt.Britain', 8, 15, 29000),
('Tennessee', 'bb', 'USA', 12, 14, 32000),
('Yamato', 'bb', 'Japan', 9, 18, 65000);

INSERT INTO Ships (name, class, launched) VALUES
('California', 'Tennessee', 1921),
('Haruna', 'Kongo', 1916),
('Hiei', 'Kongo', 1914),
('Iowa', 'Iowa', 1943),
('Kirishima', 'Kongo', 1915),
('Kongo', 'Kongo', 1913),
('Missouri', 'Iowa', 1944),
('Musashi', 'Yamato', 1942),
('New Jersey', 'Iowa', 1943),
('North Carolina', 'North Carolina', 1941),
('Ramillies', 'Revenge', 1917),
('Renown', 'Renown', 1916),
('Repulse', 'Renown', 1916),
('Resolution', 'Renown', 1916),
('Revenge', 'Revenge', 1916),
('Royal Oak', 'Revenge', 1916),
('Royal Sovereign', 'Revenge', 1916),
('South Dakota', 'North Carolina', 1941),
('Tennessee', 'Tennessee', 1920),
('Washington', 'North Carolina', 1941),
('Wisconsin', 'Iowa', 1944),
('Yamato', 'Yamato', 1941);

INSERT INTO Battles (name, date) VALUES
('#Cuba62a', '1962-10-20 00:00:00'),
('#Cuba62b', '1962-10-25 00:00:00'),
('Guadalcanal', '1942-11-15 00:00:00'),
('North Atlantic', '1941-05-25 00:00:00'),
('North Cape', '1943-12-26 00:00:00'),
('Surigao Strait', '1944-10-25 00:00:00');

INSERT INTO Outcomes (ship, battle, result) VALUES
('Bismarck', 'North Atlantic', 'sunk'),
('California', 'Guadalcanal', 'damaged'),
('California', 'Surigao Strait', 'OK'),
('Duke of York', 'North Cape', 'OK'),
('Fuso', 'Surigao Strait', 'sunk'),
('Hood', 'North Atlantic', 'sunk'),
('King George V', 'North Atlantic', 'OK'),
('Kirishima', 'Guadalcanal', 'sunk'),
('Prince of Wales', 'North Atlantic', 'damaged'),
('Rodney', 'North Atlantic', 'OK'),
('Scharnhorst', 'North Cape', 'sunk'),
('South Dakota', 'Guadalcanal', 'damaged'),
('Tennessee', 'Surigao Strait', 'OK'),
('Washington', 'Guadalcanal', 'OK'),
('West Virginia', 'Surigao Strait', 'OK'),
('Yamashiro', 'Surigao Strait', 'sunk');

