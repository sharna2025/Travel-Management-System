
/*
Trainee ID     : 1288477
Name           : Malekun Nessa Sharna
Batch          : CS/USSL-A/65/01
Project Name   : Travel Management System (TMS)
*/


/*
								  SQL Project: Travel Management System (TMS)

 ----------------------------------------------------------------------------------------------------
 Contents In Order: 
			=> Part 01: Using DataBase Name
			=> Part 02: Insert Data Using Insert Into Keyword
			=> Part 03: Insert Update Delete Data through Schemabinding 
			=> Part 04: Insert Update Delete Data through 
			=> Part 05: Insert Update Delete Data through STORED PROCEDURE
			=> Part 06: RETREIVE DATA USING FUNCTION
			=> Part 07: RETREIVE DATA USING VIEW
			=> Part 08: Insert Update Delete Data through Triger
			=> Part 09: Query
*/
 /*
==============================  Part 01  ==============================
					Insert Data Using INSERT INTO Keyword
==========================================================================
*/

--Part 01

USE TMS
GO


/*
==============================  Part 02  ==============================
					Insert Data Using INSERT INTO Keyword
==========================================================================
*/


INSERT INTO Users (UserName, Email, Phone, Password)
VALUES
('Mahim Ahmed', 'mahim@mail.com', '01710000001', 'mahim123'),
('Mitu Akter', 'mitu@mail.com', '01710000002', 'mitu123'),
('Arman Hossain', 'arman@mail.com', '01710000003', 'arman123'),
('Nasrin Jahan', 'nasrin@mail.com', '01710000004', 'nasrin123'),
('Tariq Islam', 'tariq@mail.com', '01710000005', 'tariq123')
GO
 
 

INSERT INTO Destinations (DestinationName, District) 
VALUES
('Cox’s Bazar Beach', 'Cox’s Bazar'),
('Sundarbans Forest', 'Khulna'),
('Saint Martin Island', 'Teknaf'),
('Sajek Valley', 'Rangamati'),
('Bandarban Hills', 'Bandarban')
GO

INSERT INTO Packages (Title, DestinationID, Price, StartDate, EndDate) 
VALUES
('Cox’s Bazar Tour', 1, 5000.00, '2024-06-01', '2024-06-03'),
('Sundarbans Trip', 2, 7500.00, '2024-06-05', '2024-06-08'),
('Saint Martin Getaway', 3, 6800.00, '2024-07-01', '2024-07-04'),
('Sajek Valley Retreat', 4, 6000.00, '2024-07-10', '2024-07-13'),
('Bandarban Adventure', 5, 6200.00, '2024-08-01', '2024-08-04')
GO

INSERT INTO Bookings (UserID, PackageID) 
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5)
GO

INSERT INTO Hotels (HotelName, DestinationID, Address, ContactNumber, StarRating, PricePerNight) 
VALUES
('Sea Pearl Hotel', 1, 'Beach Road, Cox’s Bazar', '01711111111', 5, 3500.00),
('Sundarban Eco Resort', 2, 'Forest Gate, Khulna', '01822222222', 4, 2500.00),
('Saint Martin Resort', 3, 'Main Road, Teknaf', '01933333333', 3, 2200.00),
('Sajek Hill Hotel', 4, 'Sajek Valley', '01644444444', 4, 2800.00),
('Hillside Inn', 5, 'Bandarban Sadar', '01555555555', 3, 2400.00)
GO

INSERT INTO HotelBookings (UserID, HotelID, CheckIn, CheckOut, Guests, TotalPrice) 
VALUES
(1, 1, '2024-06-01', '2024-06-03', 2, 7000.00),
(2, 2, '2024-06-05', '2024-06-07', 1, 5000.00),
(3, 3, '2024-07-01', '2024-07-04', 2, 6600.00),
(4, 4, '2024-07-10', '2024-07-12', 3, 8400.00),
(5, 5, '2024-08-01', '2024-08-03', 2, 4800.00)
GO

INSERT INTO Transportation (Type, Provider, FromLocation, ToLocation, DepartureTime, ArrivalTime, Price) 
 VALUES
('Bus', 'Hanif Enterprise', 'Dhaka', 'Cox’s Bazar', '2024-05-31 20:00', '2024-06-01 06:00', 1500.00),
('Launch', 'Rocket Service', 'Khulna', 'Sundarbans', '2024-06-04 08:00', '2024-06-04 12:00', 1200.00),
('Bus', 'Saint Travels', 'Dhaka', 'Teknaf', '2024-06-30 21:00', '2024-07-01 07:00', 1600.00),
('Bus', 'Sajek Line', 'Dhaka', 'Sajek', '2024-07-09 19:00', '2024-07-10 06:00', 1700.00),
('Bus', 'Greenline', 'Dhaka', 'Bandarban', '2024-07-31 20:00', '2024-08-01 06:00', 1400.00)
GO

INSERT INTO TransportBookings (UserID, TransportID, SeatsBooked, TotalPrice) 
VALUES
(1, 1, 2, 3000.00),
(2, 2, 1, 1200.00),
(3, 3, 2, 3200.00),
(4, 4, 3, 5100.00),
(5, 5, 1, 1400.00)
GO

INSERT INTO Payments (BookingID, Amount, PaymentMethod) 
VALUES
(1, 5000.00, 'bKash'),
(2, 7500.00, 'Nagad'),
(3, 6800.00, 'Credit Card'),
(4, 6000.00, 'Bank Transfer'),
(5, 6200.00, 'Cash')
GO


SELECT * FROM Users
GO
SELECT * FROM Destinations
GO
SELECT * FROM Packages
GO
SELECT * FROM Bookings
GO
SELECT * FROM Hotels
GO
SELECT * FROM HotelBookings
GO
SELECT * FROM Transportation
GO
SELECT * FROM TransportBookings
GO
SELECT * FROM Payments
GO

/*
==============================  PART 03  ==============================
					INSERT UPDATE DELETE DATA THROUGH SCHEMA TABLE
==========================================================================
*/

INSERT INTO travel.tblTouristInfo (FullName, Age, Gender, Country)
VALUES 
('Rafiul Islam', 28, 'Male', 'Bangladesh'),
('Nusrat Jahan', 25, 'Female', 'Bangladesh')
GO


UPDATE travel.tblTouristInfo
SET Age = 29, Country = 'India'
WHERE TouristID = 1
GO


DELETE FROM travel.tblTouristInfo
WHERE TouristID = 2
GO


SELECT * FROM travel.tblTouristInfo
GO



/*
==============================  PART 04  ========================================
			INSERT UPDATE & DELETE DATA THROUGH CLUSTERED & NON CLUSTERED
==================================================================================
*/

-- Users table e insert
INSERT INTO Users (UserName, Email, Phone, Password)
VALUES
('Sadia Khatun', 'sadia@mail.com', '01719990006', 'sadia123');
GO

-- Destinations table e insert
INSERT INTO Destinations (DestinationName, District)
VALUES
('Jaflong Hills', 'Sylhet')
GO


-- Users table e update
UPDATE Users
SET Phone = '01719999999'
WHERE UserName = 'Sadia Khatun'
GO

-- Destinations table e update
UPDATE Destinations
SET District = 'Chattogram'
WHERE DestinationName = 'Cox’s Bazar Beach'
GO


-- Users table theke delete
DELETE FROM Users
WHERE UserName = 'Sadia Khatun'
GO

-- Destinations table theke delete
DELETE FROM Destinations
WHERE DestinationName = 'Jaflong Hills'
GO


/*
==============================  PART 05  ==============================
			INSERT UPDATE & DELETE DATA THROUGH STORED PROCEDURE
==========================================================================
*/

----View All Destinations
EXEC spGetAllDestinations;
GO

------Insert New Destination
EXEC spAddDestination 
    @DestinationName = 'Kuakata Sea Beach',
    @District = 'Patuakhali';
GO

------Update Destination
EXEC spUpdateDestinations 
    @DestinationID = 1,
    @DestinationName = 'Cox’s Bazar Sea Beach',
    @District = 'Cox’s Bazar';
GO

-----Delete Destination
EXEC spDeleteDestinations 
    @DestinationID = 7;
GO

----Final View of Table
SELECT * FROM Destinations;
GO

/*
==============================  PART 06  ==============================
						RETREIVE DATA USING FUNCTION
==========================================================================
*/

SELECT dbo.fnGetPackagePrice(2) AS PackagePrice
GO

SELECT * FROM fnGetPackagesByDistrict('Khulna')
GO

SELECT * FROM fnGetUserBookingDetails(1)
GO

/*
==============================  PART 07  ==============================
						RETREIVE DATA USING VIEW
==========================================================================
*/
SELECT * FROM vwUsers
GO

SELECT * FROM dbo.vw_EncryptedBoundedDestinations
GO

/*
==============================  PART 08  ==============================
					INSERT UPDATE DELETE & TEST TRIGGER
==========================================================================
*/

-- Insert a new package to test Insert Trigger
INSERT INTO Packages (Title, DestinationID, Price, StartDate, EndDate)
VALUES ('Sylhet Tea Garden Tour', 2, 7200.00, '2024-12-05', '2024-12-09');
GO

-- Check audit logs after insert
SELECT * FROM PackagesAudit
GO


-- Update package to test Update Trigger
UPDATE Packages
SET Price = 8500.00, EndDate = '2024-12-10'
WHERE PackageID = 2;
GO

-- Delete package to test Delete Trigger
DELETE FROM Packages
WHERE PackageID = 1;
GO

-- Check audit logs after update and delete
SELECT * FROM PackagesAudit
ORDER BY AuditDate DESC;
GO

/*
==============================  PART 09  ==============================
					              Query
==========================================================================
*/



----AN EXAMPLE FOR WHERE CLAUSE

SELECT *
FROM Packages
WHERE Price > 6000
GO

----AN EXAMPLE FOR GROUP BY OR HAVING

SELECT PackageID,AVG(Price) 
FROM Packages
GROUP BY PackageID
HAVING AVG(Price) > 7000
GO

----AN EXAMPLE FOR GROUP BY CUBE

SELECT HotelBookingID,SUM(TotalPrice) 
FROM HotelBookings
GROUP BY  HotelBookingID
WITH CUBE
GO

----AN EXAMPLE FOR GROUP BY GROUPING SETS
SELECT * FROM HotelBookings

SELECT UserID,HotelID,SUM(TotalPrice) 
FROM HotelBookings
GROUP BY GROUPING SETS  ((UserID,HotelID))
GO

----AN EXAMPLE FOR OVER Clause
SELECT 
    UserID,
    HotelID,
    TotalPrice,
    SUM(TotalPrice) OVER (PARTITION BY UserID) AS TotalSpentByUser
FROM HotelBookings
GO

-------AN EXAMPLE FOR ANY 
SELECT *
FROM Packages
WHERE Price > ANY 
(
SELECT Price FROM Packages WHERE DestinationID = 2
)
GO

-------AN EXAMPLE FOR CORELATED SUBQUERY
SELECT P.*
FROM Packages P
WHERE Price = (
    SELECT MAX(Price)
    FROM Packages P2
    WHERE P2.DestinationID = P.DestinationID
)
GO

------AN EXAMPLE FOR  OFFSET 10 ROWS AND GET NEXT 5 ROWS
SELECT *
FROM Packages
ORDER BY PackageID
OFFSET 1 ROWS
FETCH NEXT 5 ROWS ONLY;
GO

--==============AN EXAMPLE FOR UNION ============

SELECT UserName AS Name
FROM Users

UNION

SELECT HotelName
FROM Hotels
GO

--==============AN EXAMPLE FOR LIKE & IN OPERATOR ============

SELECT * 
FROM Users
WHERE UserName LIKE 'M%'
GO

SELECT * 
FROM Destinations
WHERE District IN ('Cox’s Bazar', 'Khulna')
GO

--==============  INNER JOIN ============--
SELECT * 
FROM Users U
INNER JOIN Bookings B 
ON U.UserID = B.UserID
INNER JOIN Packages P 
ON B.PackageID = P.PackageID
GO

--==============  OUTER JOIN ============--
SELECT * 
FROM Users U
FULL OUTER JOIN Bookings B 
ON U.UserID = B.UserID
GO

--==============  CROSS JOIN ============--
SELECT *
FROM Users U
CROSS JOIN Destinations D
GO

--============== CAST CONVERT ============--
SELECT 
    CAST(Price AS INT) AS PriceInt,
    CONVERT(VARCHAR, StartDate, 103) AS StartDateFormatted
FROM Packages
GO

--============== CASE FUNCTION ============--
SELECT PaymentID,
CASE
    WHEN Amount > 7000 THEN 'HIGH'
	WHEN Amount < 6000 THEN 'MEDIUM'
	ELSE 'LOW'
END
FROM Payments
GO

--============== IIF CHOOSE ============--

SELECT PackageID,Title,Price,
    IIF(Price = 7000, 'Premium Package', 'Regular Package') AS PackageType,
    CHOOSE(PackageID, 'Nice', 'Beautiful', 'Amazing', 'Exciting', 'Relaxing') AS TitleType
FROM Packages;
GO

--============== COALESCE ISNULL ============--
SELECT HotelBookingID,UserID,HotelID,
    COALESCE(Guests, 1) AS TotalGuests,               
    ISNULL(TotalPrice, 0.00) AS TotalAmount           
FROM HotelBookings
GO

--============== AGGREGATE FUNCTION ============--
SELECT 
    COUNT(*) AS TotalPackages,
    SUM(Price) AS TotalPrice,
    AVG(Price) AS AveragePrice,
    MIN(Price) AS LowestPrice,
    MAX(Price) AS HighestPrice
FROM Packages
GO

----------------Ranking Function --------------
SELECT PackageID,Title,Price,StartDate,EndDate,

    ROW_NUMBER() OVER(ORDER BY Price DESC) AS RowNumber,
    RANK() OVER(ORDER BY Price DESC) AS RankByPrice,
    DENSE_RANK() OVER(ORDER BY Price DESC) AS DenseRankByPrice,
    NTILE(3) OVER(ORDER BY Price DESC) AS NtileGroupByPrice

FROM Packages
GO

--============ CTE ===========
WITH PackageCTE AS 
(
    SELECT PackageID,Title,Price
    FROM Packages
    WHERE Price > 6000
)
SELECT *
FROM PackageCTE
GO

