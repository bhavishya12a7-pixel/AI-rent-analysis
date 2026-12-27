-- Average according to cities
SELECT 
    city,
    ROUND(AVG(price), 2)AS AVERAGE_PRICE
FROM rent
WHERE city IS NOT NULL
GROUP BY city
ORDER BY AVERAGE_PRICE ASC;

-- Number of listings per BHK type
SELECT 
    bedroom AS bhk_type,
    COUNT(*) AS total_listings
FROM rent 
WHERE bedroom IS NOT NULL
GROUP BY bedroom
ORDER BY total_listings DESC;

-- top 10 most expensive area
SELECT 
    locality,
    city,
    ROUND(AVG(price), 2) AS avg_rent
FROM rent
WHERE locality IS NOT NULL
GROUP BY locality, city
ORDER BY avg_rent DESC 
LIMIT 10;   

--rent ranking within each city(using RANK() window function)
SELECT 
    city,
    locality,
    bedroom,
    property_type,
    ROUND(price, 2)AS rent_price,
    RANK() OVER (PARTITION BY city ORDER BY price DESC) AS city_rent_rank
FROM rent
WHERE city IS NOT NULL AND price IS NOT NULL;

-- Average rent per square foot by city (using 'price' and 'area' columns)
SELECT 
    city,
    ROUND(AVG(price / area), 2)AS avg_rent_per_sqft,
    ROUND(AVG(price), 2)AS avg_total_rent,
    ROUND(AVG(area), 0)AS avg_area_sqft
FROM rent
WHERE city IS NOT NULL AND area > 0
GROUP BY city 
ORDER BY avg_rent_per_sqft DESC;