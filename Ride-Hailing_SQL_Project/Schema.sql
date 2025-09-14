
CREATE TABLE assembly (
    ID INT PRIMARY KEY,
    Assembly VARCHAR(255)
);


CREATE TABLE payment (
    ids INT PRIMARY KEY,
    method VARCHAR(50)
);


CREATE TABLE duration (
    id INT PRIMARY KEY,
    duration VARCHAR(50)
);


CREATE TABLE trips (
    tripid INT PRIMARY KEY,
    faremethod INT,
    fare DECIMAL(10, 2),
    loc_from INT,
    loc_to INT,
    driverid INT,
    custid INT,
    distance INT,
    duration INT
);

CREATE TABLE trip_details (
    tripid INT,
    loc_from INT,
    searches INT,
    searches_got_estimate INT,
    searches_for_quotes INT,
    searches_got_quotes INT,
    customer_not_cancelled INT,
    driver_not_cancelled INT,
    otp_entered INT,
    end_ride INT
);
select * from assembly;
select * from duration;
select * from payment;
select * from trip_details;
select * from trips;

