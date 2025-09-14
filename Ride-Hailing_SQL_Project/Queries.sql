-- Query 1: Calculates the number of trips for each payment method to find the most popular one.
SELECT
    p.method,
    COUNT(t.tripid) AS number_of_trips
FROM
    trips t
JOIN
    payment p ON t.faremethod = p.ids
GROUP BY
    p.method
ORDER BY
    number_of_trips DESC;

-- Query 2: Identifies the top 10 locations with the highest number of trip pickups.
SELECT
    a.Assembly AS pickup_location,
    COUNT(t.tripid) AS number_of_trips
FROM
    trips t
JOIN
    assembly a ON t.loc_from = a.ID
GROUP BY
    a.Assembly
ORDER BY
    number_of_trips DESC
LIMIT 10;

-- Query 3: Calculates the overall average distance and duration for all trips.
SELECT
    AVG(distance) AS average_distance,
    AVG(duration) AS average_duration
FROM
    trips;

-- Query 4: Analyzes the trip funnel to show where users drop off during the booking process.
SELECT
    (SUM(searches) - SUM(searches_got_estimate)) AS did_not_get_estimate,
    (SUM(searches_got_estimate) - SUM(searches_for_quotes)) AS did_not_request_quote,
    (SUM(searches_for_quotes) - SUM(searches_got_quotes)) AS did_not_get_quote,
    (SUM(searches_got_quotes) - SUM(customer_not_cancelled)) AS customer_cancelled,
    (SUM(customer_not_cancelled) - SUM(driver_not_cancelled)) AS driver_cancelled,
    (SUM(driver_not_cancelled) - SUM(otp_entered)) AS otp_not_entered,
    (SUM(otp_entered) - SUM(end_ride)) AS ride_not_completed
FROM
    trip_details;

-- Query 5: Identifies the top 5 performing drivers based on the number of completed trips.
SELECT
    driverid,
    COUNT(tripid) AS completed_trips
FROM
    trips
GROUP BY
    driverid
ORDER BY
    completed_trips DESC
LIMIT 5;

-- Query 6: Calculates the average fare per kilometer for each driver to analyze efficiency.
SELECT
    driverid,
    AVG(fare / distance) AS average_fare_per_km
FROM
    trips
WHERE
    distance > 0 -- Avoid division by zero
GROUP BY
    driverid
ORDER BY
    average_fare_per_km DESC;

-- Query 7: Identifies the top 10 most frequent customers by their number of trips.
SELECT
    custid,
    COUNT(tripid) AS number_of_trips
FROM
    trips
GROUP BY
    custid
ORDER BY
    number_of_trips DESC
LIMIT 10;

-- Query 8: Finds the top 5 most profitable routes based on total fare for each pickup and drop-off combination.
SELECT
    a_from.Assembly AS pickup_location,
    a_to.Assembly AS dropoff_location,
    SUM(t.fare) AS total_fare
FROM
    trips t
JOIN
    assembly a_from ON t.loc_from = a_from.ID
JOIN
    assembly a_to ON t.loc_to = a_to.ID
GROUP BY
    pickup_location,
    dropoff_location
ORDER BY
    total_fare DESC
LIMIT 5;

-- Query 9: Calculates the driver cancellation rate for each pickup location.
SELECT
    a.Assembly,
    (CAST(SUM(td.customer_not_cancelled) AS REAL) - SUM(td.driver_not_cancelled)) / SUM(td.customer_not_cancelled) AS driver_cancellation_rate
FROM
    trip_details td
JOIN
    assembly a ON td.loc_from = a.ID
WHERE
    td.customer_not_cancelled > 0 -- Avoid division by zero
GROUP BY
    a.Assembly
ORDER BY
    driver_cancellation_rate DESC;

-- Query 10: Creates distance buckets to show the distribution of trip lengths.
SELECT
    CASE
        WHEN distance BETWEEN 0 AND 5 THEN '0-5 km'
        WHEN distance BETWEEN 6 AND 10 THEN '6-10 km'
        WHEN distance BETWEEN 11 AND 20 THEN '11-20 km'
        ELSE '20+ km'
    END AS distance_bucket,
    COUNT(tripid) AS number_of_trips
FROM
    trips
GROUP BY
    distance_bucket
ORDER BY
    number_of_trips DESC;