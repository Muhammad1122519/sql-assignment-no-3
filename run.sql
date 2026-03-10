-- 1. Table Create karna
CREATE TABLE Trips (
    TripID int PRIMARY KEY,
    DriverID int NOT NULL,
    TripFare int NOT NULL
);


INSERT INTO Trips (TripID, DriverID, TripFare) VALUES 
(1, 101, 20000), 
(2, 102, 45000),  
(3, 101, 35000), 
(4, 103, 15000),
(5, 102, 2000),  
(6, 101, 5000);  


SELECT 
    DriverID, 
    SUM(TripFare) AS TotalEarnings
FROM Trips
GROUP BY DriverID
HAVING SUM(TripFare) > 50000;