-- ============================================================
-- Proyecto 4: SQL - Base de datos Bookings - PostgreSQL
-- ============================================================


-- -------------------------------------------------------
-- 1. Vuelos (flights) con status 'On Time'
-- -------------------------------------------------------
SELECT flight_id 
FROM flights 
WHERE status = 'On Time';


-- -------------------------------------------------------
-- 2. Reservas con importe total mayor a 1.000.000 rublos
-- -------------------------------------------------------
SELECT *
FROM bookings
WHERE total_amount > 1000000;


-- -------------------------------------------------------
-- 3. Todos los modelos de avión disponibles (aircraft_data)
-- -------------------------------------------------------
SELECT *
FROM airplanes_data;
-- Nota: si la tabla se llama aircraft_data en tu versión, usa:
-- SELECT * FROM aircraft_data;


-- -------------------------------------------------------
-- 4. Identificadores de vuelo que han volado con Boeing 737
--    (Código de modelo de avión = '733')
-- -------------------------------------------------------
SELECT flight_id
FROM airplanes
WHERE airplane_code = '7M7';


-- -------------------------------------------------------
-- 5. Información detallada de tickets de personas llamadas Irina
-- -------------------------------------------------------
SELECT *
FROM tickets
WHERE passenger_name ILIKE 'IRINA %';


-- ============================================================
-- CONSULTAS OPCIONALES
-- ============================================================


-- -------------------------------------------------------
-- 6. Ciudades con más de un aeropuerto
-- -------------------------------------------------------
SELECT city, COUNT(*) AS num_aeropuertos
FROM airports_data
GROUP BY city
HAVING COUNT(*) > 1;


-- -------------------------------------------------------
-- 7. Número de vuelos por modelo de avión
-- -------------------------------------------------------
SELECT f.airplane_code,
       ad.model,
       COUNT(f.flight_id) AS num_vuelos
FROM timetable f
JOIN airplanes_data ad ON f.airplane_code = ad.airplane_code
GROUP BY f.airplane_code, ad.model
ORDER BY num_vuelos DESC;


-- -------------------------------------------------------
-- 8. Reservas con más de un billete (varios pasajeros)
-- -------------------------------------------------------
SELECT b.book_ref,
       b.book_date,
       b.total_amount,
       COUNT(t.ticket_no) AS num_billetes
FROM bookings b
JOIN tickets t ON b.book_ref = t.book_ref
GROUP BY b.book_ref, b.book_date, b.total_amount
HAVING COUNT(t.ticket_no) > 1
ORDER BY num_billetes DESC;


-- -------------------------------------------------------
-- 9. Vuelos con retraso de salida superior a una hora
-- -------------------------------------------------------
SELECT flight_id,
       scheduled_departure,
       actual_departure,
       (actual_departure - scheduled_departure) AS retraso
FROM flights
WHERE actual_departure IS NOT NULL
  AND actual_departure > scheduled_departure + INTERVAL '1 hour'
ORDER BY retraso ASC;
