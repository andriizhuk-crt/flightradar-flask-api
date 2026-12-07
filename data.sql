CREATE DATABASE IF NOT EXISTS flightradar_db;
USE flightradar_db;

DROP TABLE IF EXISTS pilot_aircraft_qualification;
DROP TABLE IF EXISTS flight_history;
DROP TABLE IF EXISTS telemetry_log;
DROP TABLE IF EXISTS flight_instance;
DROP TABLE IF EXISTS flight;
DROP TABLE IF EXISTS pilot;
DROP TABLE IF EXISTS aircraft;
DROP TABLE IF EXISTS aircraft_model;
DROP TABLE IF EXISTS airline;
DROP TABLE IF EXISTS airport;
DROP TABLE IF EXISTS country;

-- 1. СТВОРЕННЯ ТАБЛИЦЬ

-- 1. Таблиця країн
CREATE TABLE country (
    country_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    iso_code VARCHAR(3) NOT NULL UNIQUE
) ENGINE = INNODB;

-- 2. Таблиця аеропортів
CREATE TABLE airport (
    airport_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    iata_code VARCHAR(3) NOT NULL UNIQUE,
    icao_code VARCHAR(4) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL,
    country_id INT NOT NULL,
    FOREIGN KEY (country_id) REFERENCES country(country_id) ON DELETE CASCADE
) ENGINE = INNODB;

-- 3. Таблиця авіакомпаній
CREATE TABLE airline (
    airline_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code_iata VARCHAR(2) NOT NULL UNIQUE,
    country_id INT NOT NULL,
    FOREIGN KEY (country_id) REFERENCES country(country_id) ON DELETE CASCADE
) ENGINE = INNODB;

-- 4. Таблиця моделей літаків
CREATE TABLE aircraft_model (
    model_id INT AUTO_INCREMENT PRIMARY KEY,
    model_name VARCHAR(100) NOT NULL,
    manufacturer VARCHAR(100) NOT NULL,
    cruising_speed_kmh INT NOT NULL
) ENGINE = INNODB;

-- 5. Таблиця літаків
CREATE TABLE aircraft (
    aircraft_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(20) NOT NULL UNIQUE,
    total_flight_hours DECIMAL(10,2) DEFAULT 0.00,
    model_id INT NOT NULL,
    airline_id INT NOT NULL,
    FOREIGN KEY (model_id) REFERENCES aircraft_model(model_id) ON DELETE CASCADE,
    FOREIGN KEY (airline_id) REFERENCES airline(airline_id) ON DELETE CASCADE
) ENGINE = INNODB;

-- 6. Таблиця пілотів
CREATE TABLE pilot (
    pilot_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    license_number VARCHAR(30) NOT NULL UNIQUE,
    airline_id INT NOT NULL,
    FOREIGN KEY (airline_id) REFERENCES airline(airline_id) ON DELETE CASCADE
) ENGINE = INNODB;

-- 7. Таблиця планових рейсів
CREATE TABLE flight (
    flight_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_number VARCHAR(10) NOT NULL,
    airline_id INT NOT NULL,
    departure_airport_id INT NOT NULL,
    arrival_airport_id INT NOT NULL,
    FOREIGN KEY (airline_id) REFERENCES airline(airline_id) ON DELETE CASCADE,
    FOREIGN KEY (departure_airport_id) REFERENCES airport(airport_id) ON DELETE CASCADE,
    FOREIGN KEY (arrival_airport_id) REFERENCES airport(airport_id) ON DELETE CASCADE
) ENGINE = INNODB;

-- 8. Таблиця конкретних вильотів
CREATE TABLE flight_instance (
    instance_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_id INT NOT NULL,
    aircraft_id INT NOT NULL,
    captain_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    FOREIGN KEY (flight_id) REFERENCES flight(flight_id) ON DELETE CASCADE,
    FOREIGN KEY (aircraft_id) REFERENCES aircraft(aircraft_id) ON DELETE CASCADE,
    FOREIGN KEY (captain_id) REFERENCES pilot(pilot_id) ON DELETE CASCADE
) ENGINE = INNODB;

-- 9. Таблиця телеметрії
CREATE TABLE telemetry_log (
    telemetry_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    instance_id INT NOT NULL,
    timestamp DATETIME NOT NULL,
    latitude DECIMAL(10,8) NOT NULL,
    longitude DECIMAL(11,8) NOT NULL,
    altitude_meters INT NOT NULL,
    speed_kmh INT NOT NULL,
    FOREIGN KEY (instance_id) REFERENCES flight_instance(instance_id) ON DELETE CASCADE
) ENGINE = INNODB;

-- 10. Таблиця історії завершених польотів
CREATE TABLE flight_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    instance_id INT NOT NULL UNIQUE,
    duration_minutes INT NOT NULL,
    distance_km INT NOT NULL,
    FOREIGN KEY (instance_id) REFERENCES flight_instance(instance_id) ON DELETE CASCADE
) ENGINE = INNODB;

-- 11. Таблиця для забезпечення 4НФ (Допуски пілотів до моделей літаків)
CREATE TABLE pilot_aircraft_qualification (
    pilot_id INT NOT NULL,
    model_id INT NOT NULL,
    issue_date DATE NOT NULL,
    PRIMARY KEY (pilot_id, model_id),
    FOREIGN KEY (pilot_id) REFERENCES pilot(pilot_id) ON DELETE CASCADE,
    FOREIGN KEY (model_id) REFERENCES aircraft_model(model_id) ON DELETE CASCADE
) ENGINE = INNODB;

-- 2. ДОДАТКОВІ ІНДЕКСИ

CREATE INDEX idx_flight_number ON flight(flight_number);
CREATE INDEX idx_telemetry_timestamp ON telemetry_log(timestamp);

-- 3. ЗАПОВНЕННЯ ДАНИМИ

-- 1. Country (10)
INSERT INTO country (name, iso_code) VALUES 
('Ukraine', 'UKR'), 
('Germany', 'DEU'), 
('United States', 'USA'), 
('United Kingdom', 'GBR'), 
('France', 'FRA'),
('Poland', 'POL'),
('Ireland', 'IRL'),
('Spain', 'ESP'),
('Turkey', 'TUR'),
('United Arab Emirates', 'ARE');

-- 2. Airport (10)
INSERT INTO airport (name, iata_code, icao_code, city, country_id) VALUES 
('Boryspil International', 'KBP', 'UKBB', 'Kyiv', 1),
('Lviv Danylo Halytskyi', 'LWO', 'UKLL', 'Lviv', 1),
('Frankfurt Airport', 'FRA', 'EDDF', 'Frankfurt', 2),
('John F. Kennedy International', 'JFK', 'KJFK', 'New York', 3),
('London Heathrow', 'LHR', 'EGLL', 'London', 4),
('Charles de Gaulle', 'CDG', 'LFPG', 'Paris', 5),
('Warsaw Chopin', 'WAW', 'EPWA', 'Warsaw', 6),
('Dublin Airport', 'DUB', 'EIDW', 'Dublin', 7),
('Istanbul Airport', 'IST', 'LTFM', 'Istanbul', 9),
('Dubai International', 'DXB', 'OMDB', 'Dubai', 10);

-- 3. Airline (10)
INSERT INTO airline (name, code_iata, country_id) VALUES 
('UIA', 'PS', 1), 
('Lufthansa', 'LH', 2), 
('Delta Air Lines', 'DL', 3), 
('British Airways', 'BA', 4), 
('Air France', 'AF', 5),
('LOT Polish Airlines', 'LO', 6),
('Ryanair', 'FR', 7),
('Iberia', 'IB', 8),
('Turkish Airlines', 'TK', 9),
('Emirates', 'EK', 10);

-- 4. Aircraft Model (10)
INSERT INTO aircraft_model (model_name, manufacturer, cruising_speed_kmh) VALUES 
('Boeing 737-800', 'Boeing', 840), 
('Airbus A320', 'Airbus', 828), 
('Boeing 777-300ER', 'Boeing', 905), 
('Airbus A350-900', 'Airbus', 903), 
('Embraer E190', 'Embraer', 820),
('Airbus A321neo', 'Airbus', 833),
('Boeing 787-9', 'Boeing', 903),
('Bombardier CRJ-900', 'Bombardier', 829),
('ATR 72-600', 'ATR', 510),
('Boeing 737 MAX 8', 'Boeing', 839);

-- 5. Aircraft (10)
INSERT INTO aircraft (registration_number, total_flight_hours, model_id, airline_id) VALUES 
('UR-PSA', 1250.50, 1, 1), 
('D-AIUP', 3400.00, 2, 2), 
('N701DN', 5100.75, 3, 3), 
('G-XWBA', 890.20, 4, 4), 
('F-GKXH', 2100.10, 2, 5),
('SP-LVA', 3200.00, 10, 6),
('EI-DCL', 15200.00, 1, 7),
('EC-LUC', 4300.50, 6, 8),
('TC-LNC', 9300.10, 4, 9),
('A6-EEQ', 18900.30, 3, 10);

-- 6. Pilot (10)
INSERT INTO pilot (first_name, last_name, license_number, airline_id) VALUES 
('Oleksandr', 'Petrenko', 'UKR-10293', 1), 
('Hans', 'Muller', 'DEU-88231', 2), 
('John', 'Smith', 'USA-44102', 3), 
('Arthur', 'Pendleton', 'GBR-99210', 4), 
('Pierre', 'Dubois', 'FRA-33812', 5),
('Jan', 'Kowalski', 'POL-20411', 6),
('John', 'OConnor', 'IRL-78932', 7),
('Carlos', 'Garcia', 'ESP-55120', 8),
('Ahmet', 'Yilmaz', 'TUR-55490', 9),
('Tariq', 'Al-Mansoor', 'UAE-88211', 10);

-- 7. Flight (10)
INSERT INTO flight (flight_number, airline_id, departure_airport_id, arrival_airport_id) VALUES 
('PS401', 1, 1, 3), 
('LH1490', 2, 3, 1), 
('DL412', 3, 4, 5), 
('BA304', 4, 5, 6), 
('AF1120', 5, 6, 3),
('LO751', 6, 7, 2),
('FR3142', 7, 8, 7),
('IB3160', 8, 8, 6),
('TK458', 9, 9, 1),
('EK201', 10, 10, 4);

-- 8. Flight Instance (10)
INSERT INTO flight_instance (flight_id, aircraft_id, captain_id, status) VALUES 
(1, 1, 1, 'In-Flight'), 
(2, 2, 2, 'Landed'), 
(3, 3, 3, 'Scheduled'), 
(4, 4, 4, 'In-Flight'), 
(5, 5, 5, 'Landed'),
(6, 6, 6, 'Landed'),
(7, 7, 7, 'Scheduled'),
(8, 8, 8, 'Scheduled'),
(9, 9, 9, 'In-Flight'),
(10, 10, 10, 'Landed');

-- 9. Telemetry Log (10)
INSERT INTO telemetry_log (instance_id, timestamp, latitude, longitude, altitude_meters, speed_kmh) VALUES 
(1, '2026-09-25 10:15:00', 50.45010000, 30.52340000, 10600, 840),
(1, '2026-09-25 10:20:00', 50.21000000, 28.12000000, 10600, 845),
(2, '2026-09-25 09:00:00', 50.03790000, 8.56220000, 0, 0),
(4, '2026-09-25 11:00:00', 51.47000000, -0.45430000, 9500, 810),
(5, '2026-09-25 08:30:00', 49.00970000, 2.54790000, 0, 0),
(6, '2026-09-25 12:00:00', 52.16570000, 20.96710000, 0, 0),
(9, '2026-09-25 14:10:00', 41.27500000, 28.75190000, 11000, 890),
(9, '2026-09-25 14:25:00', 43.12000000, 30.15000000, 11200, 900),
(10, '2026-09-25 16:00:00', 25.25320000, 55.36570000, 0, 0),
(10, '2026-09-25 17:30:00', 30.12000000, 48.20000000, 10500, 880);

-- 10. Flight History (10)
INSERT INTO flight_history (instance_id, duration_minutes, distance_km) VALUES 
(2, 140, 1500), 
(5, 75, 540),
(6, 60, 380),
(10, 420, 5500),
(1, 135, 1480),
(3, 310, 3600),
(4, 85, 620),
(7, 150, 1720),
(8, 110, 1050),
(9, 125, 1130);

-- 11. Pilot Qualifications (4NF Data)
INSERT INTO pilot_aircraft_qualification (pilot_id, model_id, issue_date) VALUES 
(1, 1, '2020-01-15'),
(1, 10, '2022-05-10'),
(2, 2, '2018-03-20'),
(2, 6, '2021-11-01'),
(3, 3, '2015-08-12'),
(4, 4, '2019-02-28'),
(5, 2, '2017-06-14'),
(6, 10, '2023-01-10'),
(7, 1, '2016-09-05'),
(8, 6, '2020-12-19'),
(9, 4, '2018-04-25'),
(10, 3, '2014-10-30');

CREATE TABLE IF NOT EXISTS pilot_aircraft_qualification (
    pilot_id INT NOT NULL,
    model_id INT NOT NULL,
    issue_date DATE,
    PRIMARY KEY (pilot_id, model_id),
    FOREIGN KEY (pilot_id) REFERENCES pilot(pilot_id) ON DELETE CASCADE,
    FOREIGN KEY (model_id) REFERENCES aircraft_model(model_id) ON DELETE CASCADE
);

INSERT IGNORE INTO pilot_aircraft_qualification (pilot_id, model_id, issue_date)
VALUES 
    (1, 1, '2024-01-15'),
    (1, 2, '2024-01-15'),
    (2, 1, '2024-01-15'),
    (2, 2, '2024-01-15');
