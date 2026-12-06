-- =========================================================================
-- ANÁLISIS DEL MERCADO DE AIRBNB EN MÁLAGA
-- Fuente: Inside Airbnb (dataset limpio, filtrando outliers > 1.000 €/noche)
-- =========================================================================

-- 1. Distribución de la oferta y precios por distrito
SELECT
    neighbourhood,
    COUNT(id) AS total_listings,
    ROUND(AVG(price), 2) AS avg_price,
    MIN(price) AS min_price,
    MAX(price) AS max_price
FROM listings
WHERE price <= 1000
GROUP BY neighbourhood
ORDER BY total_listings DESC;


-- 2. Impacto regulatorio: alojamientos con licencia vs. sin licencia visible
SELECT
    has_license,
    COUNT(id) AS total_listings,
    ROUND(AVG(price), 2) AS avg_price,
    ROUND(AVG(number_of_reviews_ltm), 1) AS avg_reviews_12m,
    ROUND(AVG(availability_365), 0) AS avg_availability
FROM listings
WHERE price <= 1000
GROUP BY has_license
ORDER BY total_listings DESC;


-- 3. Concentración del mercado por perfil de anfitrión
SELECT
    CASE
        WHEN calculated_host_listings_count = 1 THEN 'Particular (1 piso)'
        WHEN calculated_host_listings_count BETWEEN 2 AND 5 THEN 'Pequeño gestor (2-5 pisos)'
        ELSE 'Gran tenedor (+5 pisos)'
    END AS host_type,
    COUNT(id) AS total_listings,
    COUNT(DISTINCT host_id) AS total_hosts,
    ROUND(AVG(price), 2) AS avg_price,
    ROUND(AVG(number_of_reviews_ltm), 1) AS avg_reviews_12m
FROM listings
WHERE price <= 1000
GROUP BY host_type
ORDER BY total_listings DESC;


-- 4. Demanda e índice de tracción económica por distrito y tipo de alojamiento
SELECT
    neighbourhood,
    room_type,
    COUNT(id) AS total_listings,
    ROUND(AVG(price), 2) AS avg_price,
    ROUND(AVG(number_of_reviews_ltm), 1) AS avg_reviews_12m,
    ROUND(AVG(price * number_of_reviews_ltm), 0) AS demand_revenue_index
FROM listings
WHERE price <= 1000
GROUP BY neighbourhood, room_type
HAVING COUNT(id) >= 30
ORDER BY avg_reviews_12m DESC;