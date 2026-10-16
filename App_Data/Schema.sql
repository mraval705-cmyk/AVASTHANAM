-- ============================================================================
-- AVASTHANAM Database Schema
-- Target: SQL Server LocalDB (Database1.mdf)
-- ============================================================================

-- Drop tables in reverse order of foreign key dependencies if they exist
IF OBJECT_ID('dbo.Notifications', 'U') IS NOT NULL DROP TABLE dbo.Notifications;
IF OBJECT_ID('dbo.SavedProperties', 'U') IS NOT NULL DROP TABLE dbo.SavedProperties;
IF OBJECT_ID('dbo.Reviews', 'U') IS NOT NULL DROP TABLE dbo.Reviews;
IF OBJECT_ID('dbo.Bookings', 'U') IS NOT NULL DROP TABLE dbo.Bookings;
IF OBJECT_ID('dbo.Rooms', 'U') IS NOT NULL DROP TABLE dbo.Rooms;
IF OBJECT_ID('dbo.Properties', 'U') IS NOT NULL DROP TABLE dbo.Properties;
IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL DROP TABLE dbo.Users;

-- 1. Users Table (Students, Owners, Admins)
CREATE TABLE dbo.Users (
    UserId INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(150) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    Password NVARCHAR(150) NOT NULL,
    Role NVARCHAR(50) NOT NULL, -- 'Student', 'Owner', 'Admin'
    Phone NVARCHAR(50) NULL,
    College NVARCHAR(150) NULL,
    Course NVARCHAR(150) NULL,
    City NVARCHAR(100) NULL,
    BusinessName NVARCHAR(150) NULL,
    Status NVARCHAR(50) NOT NULL DEFAULT 'Active', -- 'Active', 'Blocked'
    JoinedOn DATETIME NOT NULL DEFAULT GETDATE(),
    PropertyCount INT NOT NULL DEFAULT 0,
    Bio NVARCHAR(MAX) NULL
);

-- 2. Properties Table
CREATE TABLE dbo.Properties (
    PropertyId INT IDENTITY(1,1) PRIMARY KEY,
    OwnerId INT NULL FOREIGN KEY REFERENCES dbo.Users(UserId),
    Name NVARCHAR(150) NOT NULL,
    City NVARCHAR(100) NOT NULL,
    Area NVARCHAR(100) NOT NULL,
    Address NVARCHAR(255) NOT NULL,
    Type NVARCHAR(50) NOT NULL, -- 'PG', 'Hostel', 'Co-Living'
    Gender NVARCHAR(50) NOT NULL, -- 'Male', 'Female', 'Co-ed'
    Rent DECIMAL(18,2) NOT NULL,
    Deposit DECIMAL(18,2) NOT NULL,
    Distance NVARCHAR(100) NULL,
    NearbyCollege NVARCHAR(150) NULL,
    Rating FLOAT NOT NULL DEFAULT 0.0,
    ReviewCount INT NOT NULL DEFAULT 0,
    IsVerified BIT NOT NULL DEFAULT 0,
    IsActive BIT NOT NULL DEFAULT 1,
    OwnerName NVARCHAR(150) NOT NULL,
    Description NVARCHAR(MAX) NULL,
    ImageClass NVARCHAR(50) NOT NULL DEFAULT 'r1',
    Facilities NVARCHAR(500) NULL, -- comma-separated list
    CreatedOn DATETIME NOT NULL DEFAULT GETDATE()
);

-- 3. Rooms Table
CREATE TABLE dbo.Rooms (
    RoomId INT IDENTITY(1,1) PRIMARY KEY,
    PropertyId INT NOT NULL FOREIGN KEY REFERENCES dbo.Properties(PropertyId) ON DELETE CASCADE,
    PropertyName NVARCHAR(150) NOT NULL,
    RoomNumber NVARCHAR(50) NOT NULL,
    Type NVARCHAR(50) NOT NULL, -- 'Single', 'Double Sharing', 'Triple Sharing'
    Capacity INT NOT NULL DEFAULT 1,
    Occupied INT NOT NULL DEFAULT 0,
    Rent DECIMAL(18,2) NOT NULL,
    Status NVARCHAR(50) NOT NULL DEFAULT 'Available' -- 'Available', 'Partial', 'Full', 'Maintenance'
);

-- 4. Bookings Table
CREATE TABLE dbo.Bookings (
    BookingId INT IDENTITY(1,1) PRIMARY KEY,
    Code NVARCHAR(50) NOT NULL UNIQUE,
    StudentId INT NULL FOREIGN KEY REFERENCES dbo.Users(UserId),
    StudentName NVARCHAR(150) NOT NULL,
    StudentEmail NVARCHAR(150) NOT NULL,
    StudentPhone NVARCHAR(50) NULL,
    StudentCollege NVARCHAR(150) NULL,
    StudentCourse NVARCHAR(150) NULL,
    PropertyId INT NULL FOREIGN KEY REFERENCES dbo.Properties(PropertyId),
    PropertyName NVARCHAR(150) NOT NULL,
    OwnerName NVARCHAR(150) NOT NULL,
    RoomType NVARCHAR(50) NOT NULL,
    Rent DECIMAL(18,2) NOT NULL,
    RequestDate DATETIME NOT NULL DEFAULT GETDATE(),
    MoveInDate DATETIME NOT NULL,
    Status NVARCHAR(50) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Accepted', 'Rejected', 'Cancelled'
    Message NVARCHAR(MAX) NULL,
    Guardian NVARCHAR(150) NULL,
    Duration NVARCHAR(50) NULL
);

-- 5. Reviews Table
CREATE TABLE dbo.Reviews (
    ReviewId INT IDENTITY(1,1) PRIMARY KEY,
    PropertyId INT NULL FOREIGN KEY REFERENCES dbo.Properties(PropertyId),
    PropertyName NVARCHAR(150) NOT NULL,
    StudentId INT NULL FOREIGN KEY REFERENCES dbo.Users(UserId),
    StudentName NVARCHAR(150) NOT NULL,
    College NVARCHAR(150) NULL,
    Rating INT NOT NULL CHECK(Rating >= 1 AND Rating <= 5),
    Date DATETIME NOT NULL DEFAULT GETDATE(),
    Comment NVARCHAR(MAX) NOT NULL,
    OwnerReply NVARCHAR(MAX) NULL
);

-- 6. Saved Properties Table (Favorites)
CREATE TABLE dbo.SavedProperties (
    SavedId INT IDENTITY(1,1) PRIMARY KEY,
    StudentEmail NVARCHAR(150) NOT NULL,
    PropertyId INT NOT NULL FOREIGN KEY REFERENCES dbo.Properties(PropertyId) ON DELETE CASCADE,
    SavedOn DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT UQ_SavedProperties UNIQUE(StudentEmail, PropertyId)
);

-- 7. Notifications Table
CREATE TABLE dbo.Notifications (
    NotificationId INT IDENTITY(1,1) PRIMARY KEY,
    Audience NVARCHAR(50) NOT NULL, -- 'Student', 'Owner', 'Admin'
    UserEmail NVARCHAR(150) NULL,
    Title NVARCHAR(200) NOT NULL,
    Message NVARCHAR(MAX) NOT NULL,
    TimeAgo NVARCHAR(50) NULL,
    IsRead BIT NOT NULL DEFAULT 0,
    CreatedOn DATETIME NOT NULL DEFAULT GETDATE()
);
