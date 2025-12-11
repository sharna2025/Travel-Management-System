
/*
Trainee ID     : 1288477
Name           : Malekun Nessa Sharna
Batch          : CS/USSL-A/65/01
Project Name   : Travel Management System (TMS)
*/




/*
								  SQL Project: Travel Management System (TMS)
 ------------------------------------------------------------------------------------------------------
 

 Contents In Order: DDL
	=> Part01: Create A Database
	=> Part02: Create Tables with Column Definition Related to The Project
	=> Part03: Alter, Drop and Modify Tables & Columns
	=> Part04: Create Clustered & NonClustered Index 
	=> Part05: Create Stored Procedure
	=> Part06: Create Function (Scalar, Simple Table Valued, Multi-statement Table Valued)
	=> Part07: Create View With Encryption, Schemabinding & With Check Option
	=> Part08: Create Trigger (For/After Trigger)
	
	
---------------------------------------------- Part01 -------------------------------------------
						Check Database Existence & Create Database with Attributes
-----------------------------------------------------------------------------------------------------
*/

USE master
GO

IF DB_ID('TMS') IS NOT NULL
DROP DATABASE TMS
GO

CREATE DATABASE TMS          
ON
(
	NAME= 'TMS_data',
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\TMS_data.mdf',
	SIZE = 20MB,
	MAXSIZE = 500MB,
	FILEGROWTH = 5%
)
LOG ON
(
	NAME = 'TMS_log',
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\TMS_log.ldf',
	SIZE = 5MB,
	MAXSIZE = 150MB,
	FILEGROWTH = 2MB
)
GO

USE TMS
GO

/*
------------------------------ Part02 -------------------------------------------------
		          Create Tables with Column Definition 
----------------------------------------------------------------------------------------
---------- Table with IDENTITY, PRIMARY KEY & FOREIGN KEY  -----------------------------
*/

-- Users
CREATE TABLE Users 
(
    UserID INT PRIMARY KEY IDENTITY(1,1),
    UserName VARCHAR(32),
    Email NVARCHAR(50) UNIQUE,
    Phone NVARCHAR(20),
    Password NVARCHAR(32),
    CreatedAt DATETIME DEFAULT GETDATE()
)
GO

-- Destinations (BD cities/tourist spots)
Create TABLE Destinations 
(
    DestinationID INT PRIMARY KEY IDENTITY(1,1),
    DestinationName NVARCHAR(50),
    District NVARCHAR(32)
)
GO

-- Packages (Travel packages for destinations)
CREATE TABLE Packages 
(
    PackageID INT PRIMARY KEY IDENTITY(1,1),
    Title NVARCHAR(100),
    DestinationID INT,
    Price DECIMAL(10,2),
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (DestinationID) REFERENCES Destinations(DestinationID)
)
GO

-- Bookings
CREATE TABLE Bookings 
(
    BookingID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT,
    PackageID INT,
    BookingDate DATE DEFAULT GETDATE(),
    Status NVARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (PackageID) REFERENCES Packages(PackageID)
)
GO

-- Hotels
CREATE TABLE Hotels 
(
    HotelID INT PRIMARY KEY IDENTITY(1,1),
    HotelName VARCHAR(50),
    DestinationID INT,
    Address NVARCHAR(50),
    ContactNumber NVARCHAR(20),
    StarRating INT CHECK (StarRating BETWEEN 1 AND 5),
    PricePerNight DECIMAL(10,2),
    FOREIGN KEY (DestinationID) REFERENCES Destinations(DestinationID)
)
GO

-- Hotel Bookings
CREATE TABLE HotelBookings 
(
    HotelBookingID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT,
    HotelID INT,
    CheckIn DATE,
    CheckOut DATE,
    Guests INT,
    TotalPrice DECIMAL(10,2),
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (HotelID) REFERENCES Hotels(HotelID)
)
GO

-- Transport (Bus, Train, Flight)
CREATE TABLE Transportation 
(
    TransportID INT PRIMARY KEY IDENTITY(1,1),
    Type NVARCHAR(40),
    Provider NVARCHAR(50),
    FromLocation NVARCHAR(50),
    ToLocation NVARCHAR(50),
    DepartureTime DATETIME,
    ArrivalTime DATETIME,
    Price DECIMAL(10,2)
)
GO

-- Transport Bookings
CREATE TABLE TransportBookings
(
    TransportBookingID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT,
    TransportID INT,
    SeatsBooked INT,
    TotalPrice DECIMAL(10,2),
    BookingDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (TransportID) REFERENCES Transportation(TransportID)
)
GO

-- Payments
CREATE TABLE Payments 
(
    PaymentID INT PRIMARY KEY IDENTITY(1,1),
    BookingID INT,
    Amount DECIMAL(10,2),
    PaymentMethod NVARCHAR(50),
    PaymentDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID)
)
GO
/*
------------------------------ Part 03 ------------------------------
		          Create Schema Tables Alter & Drop 
-------------------------------------------------------------------------

*/

--============== CREATE A SCHEMA ============--
CREATE SCHEMA travel
GO

--============== USE SCHEMA IN A TABLE ============--
CREATE TABLE travel.tblTouristInfo
(
    TouristID INT PRIMARY KEY IDENTITY(1,1),
    FullName NVARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Country NVARCHAR(50),
    RegisteredDate DATETIME DEFAULT GETDATE()
)
GO
--============== ALTER TABLE SCHEMA AND TRANSFER TO [DBO] ============--

ALTER TABLE travel.tblTouristInfo
ADD Email NVARCHAR(30)
GO

---============== DROP TABLE ============---

DROP TABLE travel.tblTouristInfo
GO
-
---============== DROP SCHEMA ============--

DROP SCHEMA travel
GO

/*
==============================  PART 04  ==============================
		          CREATE CLUSTERED AND NONCLUSTERED INDEX
==========================================================================
*/
-- Clustered Index
CREATE CLUSTERED INDEX IX_Users_CreatedAt
ON Users (CreatedAt);
GO

-- Nonclustered Index
CREATE NONCLUSTERED INDEX IX_Destinations_Name
ON Destinations (DestinationName);
GO

/*
==================== PART 05 =================================
              Stored Procedures
 ==============================================================
 */

-- Get All Destinations
CREATE PROCEDURE spGetAllDestinations
AS
BEGIN
    SELECT * FROM Destinations
END
GO

--- Insert a New Destination
CREATE PROCEDURE spAddDestination
    @DestinationName NVARCHAR(50),
    @District NVARCHAR(32)
AS
BEGIN
    INSERT INTO Destinations (DestinationName, District)
    VALUES (@DestinationName, @District)

    PRINT 'Destination inserted successfully.'
END
GO

---- Update an Existing Destination
CREATE PROCEDURE spUpdateDestinations
    @DestinationID INT,
    @DestinationName NVARCHAR(50),
    @District NVARCHAR(32)
AS
BEGIN
    UPDATE Destinations
    SET DestinationName = @DestinationName, District = @District
    WHERE DestinationID = @DestinationID
END
GO

------ Delete a Destination
CREATE PROCEDURE spDeleteDestinations
    @DestinationID INT
AS
BEGIN
    DELETE FROM Destinations
    WHERE DestinationID = @DestinationID

    PRINT 'Destination deleted successfully.'
END
GO

-- ===============  PART 06 =======================
 --               Functions
-- ==================================================

--  Scalar-Valued Function:Function to Get Package Price

CREATE FUNCTION fnGetPackagePrice
(
    @PackageID INT
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Price DECIMAL(10,2)

    SELECT @Price = Price
    FROM Packages
    WHERE PackageID = @PackageID

    RETURN @Price
END
GO



---------- Table-Valued Function: Get Packages by District

CREATE FUNCTION fnGetPackagesByDistrict
(
    @District NVARCHAR(32)
)
RETURNS TABLE
AS
RETURN
(
    SELECT 
        P.PackageID,
        P.Title,
        D.DestinationName,
        D.District,
        P.Price,
        P.StartDate,
        P.EndDate
    FROM 
        Packages P
    INNER JOIN 
        Destinations D ON P.DestinationID = D.DestinationID
    WHERE 
        D.District = @District
)
GO


-----Multi-Statement Table-Valued Function

CREATE FUNCTION fnGetUserBookingDetails
(
    @UserID INT
)
RETURNS @BookingDetails TABLE
(
    BookingID INT,
    PackageTitle NVARCHAR(100),
    DestinationName NVARCHAR(50),
    Price DECIMAL(10,2),
    BookingDate DATE,
    Status NVARCHAR(50)
)
AS
BEGIN
    INSERT INTO @BookingDetails
    SELECT b.BookingID, p.Title, d.DestinationName, p.Price, b.BookingDate, b.Status
    FROM Bookings b
    INNER JOIN Packages p ON b.PackageID = p.PackageID
    INNER JOIN Destinations d ON p.DestinationID = d.DestinationID
    WHERE b.UserID = @UserID

    RETURN
END
GO

-------Dropping a Table-Valued Function:

DROP FUNCTION fnGetPackagesByDistrict
GO
-- or
DROP FUNCTION fnGetUserBookingDetails
GO

/*
=============================== PART 07 =======================================
							  CREATE A VIEW
==========================================================================
*/
CREATE VIEW vwUsers
AS
SELECT UserID,UserName,Email,Phone,CreatedAt
FROM Users
GO


---- VIEW WITH ENCRYPTION, SCHEMABINDING & WITH CHECK OPTION

CREATE VIEW dbo.vw_EncryptedBoundedDestinations
WITH ENCRYPTION, SCHEMABINDING
AS
SELECT 
    DestinationID,
    DestinationName,
    District
FROM dbo.Destinations
WHERE District = 'Cox’s Bazar'
WITH CHECK OPTION;
GO


---=============================  ALTER VIEW  ============================

CREATE VIEW vw_UserBookings
AS
SELECT 
    U.UserID,
    U.UserName,
    B.BookingID,
    B.PackageID,
    B.BookingDate,
    B.Status
FROM Users U
JOIN Bookings B ON U.UserID = B.UserID;
GO

ALTER VIEW vw_UserBookings
AS
SELECT 
    U.UserID,
    U.UserName,
    B.BookingID,
    B.PackageID,
    B.BookingDate,
    B.Status
FROM Users U
JOIN Bookings B ON U.UserID = B.UserID;
GO

/*
=============================== PART 08 =======================================
					Create Trigger (For/After Trigger)
==========================================================================
*/
CREATE TABLE PackagesAudit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    OperationType NVARCHAR(20),
    PackageID INT,
    Title NVARCHAR(100),
    DestinationID INT,
    Price DECIMAL(10,2),
    StartDate DATE,
    EndDate DATE,
    AuditDate DATETIME DEFAULT GETDATE()
)
GO

CREATE TRIGGER trgPackagesAfterInsert
ON Packages
AFTER INSERT
AS
BEGIN
    INSERT INTO PackagesAudit (OperationType, PackageID, Title, DestinationID, Price, StartDate, EndDate)
    SELECT 'INSERT', PackageID, Title, DestinationID, Price, StartDate, EndDate
    FROM inserted;
END
GO

-- Update trigger table
CREATE TRIGGER trgPackagesAfterUpdate
ON Packages
AFTER UPDATE
AS
BEGIN
    INSERT INTO PackagesAudit (OperationType, PackageID, Title, DestinationID, Price, StartDate, EndDate)
    SELECT 'UPDATE', PackageID, Title, DestinationID, Price, StartDate, EndDate
    FROM inserted;
END
GO

-- Delete trigger table
CREATE TRIGGER trgPackagesAfterDelete
ON Packages
AFTER DELETE
AS
BEGIN
    INSERT INTO PackagesAudit (OperationType, PackageID, Title, DestinationID, Price, StartDate, EndDate)
    SELECT 'DELETE', PackageID, Title, DestinationID, Price, StartDate, EndDate
    FROM deleted;
END
GO

