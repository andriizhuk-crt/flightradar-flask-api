-- === Запит 1 ===
-- Умова: Знайти всі літаки авіакомпанії 'SkyWings Airlines', 
-- які мають загальний наліт понад 5000 годин.
-- ====================================================================

SELECT a.* 
FROM aircraft a 
JOIN airline al ON a.airline_id = al.airline_id 
WHERE al.name = 'SkyWings Airlines' 
  AND a.total_flight_hours > 5000;



-- === Запит 2 ========================================================
-- Умова: Обчислити середню довжину маршруту
-- серед усіх зафіксованих польотів.
-- ====================================================================

SELECT AVG(distance_km) AS average_route_distance
FROM flight_history;



-- === Запит 3 ========================================================
-- Умова: Порахувати, скільки літаків є у кожної 
-- авіакомпанії, і вивести тільки ті авіакомпанії, у 
-- яких понад 5 літаків. 
-- ====================================================================

SELECT al.name AS airline_name, COUNT(a.aircraft_id) AS total_aircrafts
FROM airline al
JOIN aircraft a ON al.airline_id = a.airline_id
GROUP BY al.airline_id, al.name
HAVING COUNT(a.aircraft_id) > 0;



-- === Запит 4 ========================================================
-- Умова: Вивести інформацію про поточне 
-- розташування кожного літака: реєстраційний 
-- номер, модель, авіакомпанію, швидкість, 
-- висоту та час останнього оновлення. 
-- ====================================================================

SELECT 
    a.registration_number,
    am.model_name,
    al.name AS airline_name,
    tl.speed_kmh,
    tl.altitude_meters,
    tl.timestamp AS last_update_time
FROM telemetry_log tl
JOIN flight_instance fi ON tl.instance_id = fi.instance_id \\номер рейсу
JOIN aircraft a ON fi.aircraft_id = a.aircraft_id
JOIN aircraft_model am ON a.model_id = am.model_id
JOIN airline al ON a.airline_id = al.airline_id;



-- === Запит 5 ========================================================
-- Умова: Знайти літаки, які мають середній час 
-- польотів за історією більше 4 годин. 
-- ====================================================================

SELECT 
    a.aircraft_id,
    a.registration_number,
    am.model_name,
    avg_flights.avg_duration_hours
FROM aircraft a
JOIN aircraft_model am ON a.model_id = am.model_id
JOIN (
    SELECT 
        fi.aircraft_id,
        AVG(fh.duration_minutes / 60.0) AS avg_duration_hours
    FROM flight_history fh
    JOIN flight_instance fi ON fh.instance_id = fi.instance_id
    GROUP BY fi.aircraft_id
) avg_flights ON a.aircraft_id = avg_flights.aircraft_id
WHERE avg_flights.avg_duration_hours > 0;
