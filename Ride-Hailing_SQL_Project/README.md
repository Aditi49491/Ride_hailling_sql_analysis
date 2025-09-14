# 🚖 Ride-Hailing Data Analysis (SQL Project)

## 📊 Project Overview
This project focuses on analyzing ride-hailing service data using SQL.  
The queries uncover insights about customer behavior, driver performance, payment methods, trip cancellations, and booking funnel drop-offs.

---

## 🛠️ Tech Stack
- **SQL** (works with MySQL / PostgreSQL / SQLite)  
- **Dataset:** Ride-hailing trips, payments, assembly locations, and trip details  

---

## 📂 Project Structure
```
sql-ride-hailing-analysis/
│── queries.sql       # Main analysis queries
│── schema.sql        # (Optional) Database schema
│── data/             # (Optional) Sample dataset in CSV
│── screenshots/      # (Optional) Query results
│── README.md         # Project documentation
```

---

## 🔍 Key Queries

### 1️⃣ Most Popular Payment Method
```sql
SELECT p.method, COUNT(t.tripid) AS number_of_trips
FROM trips t
JOIN payment p ON t.faremethod = p.ids
GROUP BY p.method
ORDER BY number_of_trips DESC;
```

### 2️⃣ Top 10 Pickup Locations
```sql
SELECT a.Assembly AS pickup_location, COUNT(t.tripid) AS number_of_trips
FROM trips t
JOIN assembly a ON t.loc_from = a.ID
GROUP BY a.Assembly
ORDER BY number_of_trips DESC
LIMIT 10;
```

### 3️⃣ Average Distance & Duration
```sql
SELECT AVG(distance) AS average_distance, AVG(duration) AS average_duration
FROM trips;
```

### 4️⃣ Trip Funnel Analysis
```sql
SELECT
    (SUM(searches) - SUM(searches_got_estimate)) AS did_not_get_estimate,
    (SUM(searches_got_estimate) - SUM(searches_for_quotes)) AS did_not_request_quote,
    (SUM(searches_for_quotes) - SUM(searches_got_quotes)) AS did_not_get_quote,
    (SUM(searches_got_quotes) - SUM(customer_not_cancelled)) AS customer_cancelled,
    (SUM(customer_not_cancelled) - SUM(driver_not_cancelled)) AS driver_cancelled,
    (SUM(driver_not_cancelled) - SUM(otp_entered)) AS otp_not_entered,
    (SUM(otp_entered) - SUM(end_ride)) AS ride_not_completed
FROM trip_details;
```

### 5️⃣ Top 5 Performing Drivers
```sql
SELECT driverid, COUNT(tripid) AS completed_trips
FROM trips
GROUP BY driverid
ORDER BY completed_trips DESC
LIMIT 5;
```

### 6️⃣ Average Fare per Kilometer (Driver Efficiency)
```sql
SELECT driverid, AVG(fare / distance) AS average_fare_per_km
FROM trips
WHERE distance > 0
GROUP BY driverid
ORDER BY average_fare_per_km DESC;
```

### 7️⃣ Top 10 Frequent Customers
```sql
SELECT custid, COUNT(tripid) AS number_of_trips
FROM trips
GROUP BY custid
ORDER BY number_of_trips DESC
LIMIT 10;
```

### 8️⃣ Top 5 Profitable Routes
```sql
SELECT a_from.Assembly AS pickup_location,
       a_to.Assembly AS dropoff_location,
       SUM(t.fare) AS total_fare
FROM trips t
JOIN assembly a_from ON t.loc_from = a_from.ID
JOIN assembly a_to ON t.loc_to = a_to.ID
GROUP BY pickup_location, dropoff_location
ORDER BY total_fare DESC
LIMIT 5;
```

### 9️⃣ Driver Cancellation Rate by Location
```sql
SELECT a.Assembly,
       (CAST(SUM(td.customer_not_cancelled) AS REAL) - SUM(td.driver_not_cancelled)) 
         / SUM(td.customer_not_cancelled) AS driver_cancellation_rate
FROM trip_details td
JOIN assembly a ON td.loc_from = a.ID
WHERE td.customer_not_cancelled > 0
GROUP BY a.Assembly
ORDER BY driver_cancellation_rate DESC;
```

### 🔟 Trip Distance Buckets
```sql
SELECT CASE
         WHEN distance BETWEEN 0 AND 5 THEN '0-5 km'
         WHEN distance BETWEEN 6 AND 10 THEN '6-10 km'
         WHEN distance BETWEEN 11 AND 20 THEN '11-20 km'
         ELSE '20+ km'
       END AS distance_bucket,
       COUNT(tripid) AS number_of_trips
FROM trips
GROUP BY distance_bucket
ORDER BY number_of_trips DESC;
```

---

## 📈 Insights
- Wallets and cards are the most popular payment methods  
- 10 key hotspots account for most pickups  
- Average trip distance and duration give insight into city travel patterns  
- Many users cancel before OTP verification (funnel drop-off)  
- Top 5 drivers and customers contribute a significant share of trips  
- Profitable routes can guide surge pricing strategies  

---

## 🚀 How to Run
1. Create database schema (`schema.sql`)  
2. Load data (`data/` folder or CSV imports)  
3. Run queries in `queries.sql`  

---

## 📌 Future Enhancements
- Add **window functions** for advanced trend analysis  
- Automate reporting with **Python + SQL**  
- Build dashboards in **Tableau / Power BI**  

---

✨ Built with SQL to demonstrate **data analysis, funnel tracking, and business insights**.
