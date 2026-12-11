CREATE DATABASE IF NOT EXISTS flightradar_lab1;
USE flightradar_lab1;

-- 1. Таблиця країн
CREATE TABLE country (
    country_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    iso_code VARCHAR(3) NOT NULL UNIQUE
);

-- 2. Таблиця аеропортів
CREATE TABLE airport (
    airport_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    iata_code VARCHAR(3) NOT NULL UNIQUE,
    icao_code VARCHAR(4) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL,
    country_id INT NOT NULL,
    FOREIGN KEY (country_id) REFERENCES country(country_id) ON DELETE CASCADE
);

-- 3. Таблиця авіакомпаній
CREATE TABLE airline (
    airline_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code_iata VARCHAR(2) NOT NULL UNIQUE,
    country_id INT NOT NULL,
    FOREIGN KEY (country_id) REFERENCES country(country_id) ON DELETE CASCADE
);

-- 4. Таблиця моделей літаків
CREATE TABLE aircraft_model (
    model_id INT AUTO_INCREMENT PRIMARY KEY,
    model_name VARCHAR(100) NOT NULL,
    manufacturer VARCHAR(100) NOT NULL,
    cruising_speed_kmh INT NOT NULL
);

-- 5. Таблиця літаків (бортів)
CREATE TABLE aircraft (
    aircraft_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(20) NOT NULL UNIQUE,
    total_flight_hours DECIMAL(10,2) DEFAULT 0.00,
    model_id INT NOT NULL,
    airline_id INT NOT NULL,
    FOREIGN KEY (model_id) REFERENCES aircraft_model(model_id) ON DELETE CASCADE,
    FOREIGN KEY (airline_id) REFERENCES airline(airline_id) ON DELETE CASCADE
);

-- 6. Таблиця пілотів
CREATE TABLE pilot (
    pilot_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    license_number VARCHAR(30) NOT NULL UNIQUE,
    airline_id INT NOT NULL,
    FOREIGN KEY (airline_id) REFERENCES airline(airline_id) ON DELETE CASCADE
);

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
);

-- 8. Таблиця конкретних вильотів (екземплярів рейсів)
CREATE TABLE flight_instance (
    instance_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_id INT NOT NULL,
    aircraft_id INT NOT NULL,
    captain_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    FOREIGN KEY (flight_id) REFERENCES flight(flight_id) ON DELETE CASCADE,
    FOREIGN KEY (aircraft_id) REFERENCES aircraft(aircraft_id) ON DELETE CASCADE,
    FOREIGN KEY (captain_id) REFERENCES pilot(pilot_id) ON DELETE CASCADE
);

-- 9. Таблиця телеметрії (локація літака в реальному часі)
CREATE TABLE telemetry_log (
    telemetry_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    instance_id INT NOT NULL,
    timestamp DATETIME NOT NULL,
    latitude DECIMAL(10,8) NOT NULL,
    longitude DECIMAL(11,8) NOT NULL,
    altitude_meters INT NOT NULL,
    speed_kmh INT NOT NULL,
    FOREIGN KEY (instance_id) REFERENCES flight_instance(instance_id) ON DELETE CASCADE
);

-- 10. Таблиця історії завершених польотів
CREATE TABLE flight_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    instance_id INT NOT NULL UNIQUE,
    duration_minutes INT NOT NULL,
    distance_km INT NOT NULL,
    FOREIGN KEY (instance_id) REFERENCES flight_instance(instance_id) ON DELETE CASCADE
);


CREATE INDEX idx_flight_number ON flight(flight_number);
CREATE INDEX idx_telemetry_timestamp ON telemetry_log(timestamp);
CREATE INDEX idx_aircraft_hours ON aircraft(total_flight_hours);


INSERT INTO country (name, iso_code) VALUES 
('Ukraine', 'UKR'), ('Germany', 'DEU'), ('United States', 'USA'), ('United Kingdom', 'GBR'), ('France', 'FRA');

INSERT INTO airport (name, iata_code, icao_code, city, country_id) VALUES 
('Boryspil International', 'KBP', 'UKBB', 'Kyiv', 1),
('Frankfurt Airport', 'FRA', 'EDDF', 'Frankfurt', 2),
('John F. Kennedy International', 'JFK', 'KJFK', 'New York', 3),
('London Heathrow', 'LHR', 'EGLL', 'London', 4),
('Charles de Gaulle', 'CDG', 'LFPG', 'Paris', 5);

INSERT INTO airline (name, code_iata, country_id) VALUES 
('UIA', 'PS', 1), ('Lufthansa', 'LH', 2), ('Delta Air Lines', 'DL', 3), ('British Airways', 'BA', 4), ('Air France', 'AF', 5);

INSERT INTO aircraft_model (model_name, manufacturer, cruising_speed_kmh) VALUES 
('Boeing 737-800', 'Boeing', 840), ('Airbus A320', 'Airbus', 828), ('Boeing 777-300ER', 'Boeing', 905), 
('Airbus A350-900', 'Airbus', 903), ('Embraer E190', 'Embraer', 820);

INSERT INTO aircraft (registration_number, total_flight_hours, model_id, airline_id) VALUES 
('UR-PSA', 1250.50, 1, 1), ('D-AIUP', 3400.00, 2, 2), ('N701DN', 5100.75, 3, 3), 
('G-XWBA', 890.20, 4, 4), ('F-GKXH', 2100.10, 2, 5);

INSERT INTO pilot (first_name, last_name, license_number, airline_id) VALUES 
('Oleksandr', 'Petrenko', 'UKR-10293', 1), ('Hans', 'Muller', 'DEU-88231', 2), ('John', 'Smith', 'USA-44102', 3), 
('Arthur', 'Pendleton', 'GBR-99210', 4), ('Pierre', 'Dubois', 'FRA-33812', 5);

INSERT INTO flight (flight_number, airline_id, departure_airport_id, arrival_airport_id) VALUES 
('PS401', 1, 1, 2), ('LH1490', 2, 2, 1), ('DL412', 3, 3, 4), ('BA304', 4, 4, 5), ('AF1120', 5, 5, 2);

INSERT INTO flight_instance (flight_id, aircraft_id, captain_id, status) VALUES 
(1, 1, 1, 'In-Flight'), (2, 2, 2, 'Landed'), (3, 3, 3, 'Scheduled'), (4, 4, 4, 'In-Flight'), (5, 5, 5, 'Landed');

INSERT INTO telemetry_log (instance_id, timestamp, latitude, longitude, altitude_meters, speed_kmh) VALUES 
(1, '2026-09-25 10:15:00', 50.45010000, 30.52340000, 10600, 840),
(1, '2026-09-25 10:20:00', 50.21000000, 28.12000000, 10600, 845),
(2, '2026-09-25 09:00:00', 50.03790000, 8.56220000, 0, 0),
(4, '2026-09-25 11:00:00', 51.47000000, -0.45430000, 9500, 810),
(5, '2026-09-25 08:30:00', 49.00970000, 2.54790000, 0, 0);

INSERT INTO flight_history (instance_id, duration_minutes, distance_km) VALUES 
(1, 165, 1820),
(2, 140, 1500),
(3, 450, 5540),
(4, 95, 345),
(5, 75, 540);

