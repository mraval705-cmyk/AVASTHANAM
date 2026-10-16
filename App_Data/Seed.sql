-- ============================================================================
-- AVASTHANAM Database Seed Data
-- ============================================================================

-- Seed Users
SET IDENTITY_INSERT dbo.Users ON;

INSERT INTO dbo.Users (UserId, FullName, Email, Password, Role, Phone, College, Course, City, BusinessName, Status, JoinedOn, PropertyCount, Bio)
VALUES
(1, 'Arjun Mehta', 'arjun@ldce.ac.in', 'password123', 'Student', '+91 98765 43210', 'LDCE Ahmedabad', 'B.Tech Computer Engineering', 'Ahmedabad', NULL, 'Active', '2025-01-10', 0, '2nd year engineering student at LDCE.'),
(2, 'Sneha Joshi', 'sneha@mitpune.edu.in', 'password123', 'Student', '+91 87654 32109', 'MIT Pune', 'B.Des', 'Pune', NULL, 'Active', '2025-02-05', 0, 'Design student at MIT Pune.'),
(3, 'Karan Iyer', 'karan@sit.edu', 'password123', 'Student', '+91 76543 21098', 'Symbiosis Institute', 'B.Tech Computer Science', 'Pune', NULL, 'Active', '2025-02-18', 0, 'Final year student at Symbiosis.'),
(4, 'Meera Patel', 'meera@msubaroda.ac.in', 'password123', 'Student', '+91 65432 10987', 'MSU Baroda', 'B.Com', 'Vadodara', NULL, 'Active', '2025-03-02', 0, 'Commerce student at MSU Baroda.'),
(5, 'Rohit Sharma', 'rohit@nitsurat.ac.in', 'password123', 'Student', '+91 54321 09876', 'NIT Surat', 'B.Tech IT', 'Surat', NULL, 'Blocked', '2025-01-22', 0, 'Student account currently blocked.'),
(6, 'Priya Sharma', 'priya@ldce.ac.in', 'password123', 'Student', '+91 91234 56780', 'LDCE Ahmedabad', 'B.Tech IT', 'Ahmedabad', NULL, 'Active', '2025-06-28', 0, 'IT student looking for PG.'),

(101, 'Rameshbhai Patel', 'ramesh@shreeproperties.in', 'password123', 'Owner', '+91 94269 87654', NULL, NULL, 'Ahmedabad', 'Shree Properties', 'Active', '2024-11-15', 3, 'Experienced property owner providing quality student accommodation in Ahmedabad for over 8 years.'),
(102, 'Sushma Kulkarni', 'sushma@gmail.com', 'password123', 'Owner', '+91 87654 32109', NULL, NULL, 'Pune', 'Kulkarni Stays', 'Active', '2024-12-02', 2, 'Managing safe and student-friendly hostels in Pune.'),
(103, 'Mahesh Shah', 'mahesh@gmail.com', 'password123', 'Owner', '+91 76543 21098', NULL, NULL, 'Ahmedabad', 'Shah Hostels', 'Active', '2025-01-08', 1, 'Affordable hostels for college students.'),
(104, 'Rakesh Mehta', 'rakesh@gmail.com', 'password123', 'Owner', '+91 54321 09876', NULL, NULL, 'Bengaluru', 'Mehta Homes', 'Blocked', '2024-10-05', 1, 'Owner account currently blocked.'),
(105, 'Rameshbhai Patel', 'ramesh@gmail.com', 'password123', 'Owner', '+91 94269 87654', NULL, NULL, 'Ahmedabad', 'Shree Properties', 'Active', '2024-11-15', 3, 'Experienced property owner providing quality student accommodation in Ahmedabad for over 8 years.'),

(201, 'Administrator', 'admin@avasthanam.com', 'admin123', 'Admin', '+91 99999 99999', NULL, NULL, 'Ahmedabad', 'AVASTHANAM Admin', 'Active', '2024-01-01', 0, 'System Administrator'),
(202, 'Administrator', 'admin@avasthanam.in', 'admin123', 'Admin', '+91 99999 99999', NULL, NULL, 'Ahmedabad', 'AVASTHANAM Admin', 'Active', '2024-01-01', 0, 'System Administrator');

SET IDENTITY_INSERT dbo.Users OFF;

-- Seed Properties
SET IDENTITY_INSERT dbo.Properties ON;

INSERT INTO dbo.Properties (PropertyId, OwnerId, Name, City, Area, Address, Type, Gender, Rent, Deposit, Distance, NearbyCollege, Rating, ReviewCount, IsVerified, IsActive, OwnerName, Description, ImageClass, Facilities)
VALUES
(1, 101, 'Shree Residency', 'Ahmedabad', 'Satellite', 'Near Satellite Road, Satellite, Ahmedabad', 'PG', 'Male', 8500, 10000, '1.8 km from LDCE', 'LDCE', 4.7, 142, 1, 1, 'Rameshbhai Patel', 'Comfortable and verified student accommodation near LDCE with transparent pricing, furnished rooms and direct owner support.', 'r1', 'WiFi, Food, Laundry, CCTV, Power Backup, Parking'),
(2, 102, 'Ananya Girls Hostel', 'Pune', 'Viman Nagar', 'Viman Nagar, Pune, Maharashtra', 'Hostel', 'Female', 7200, 8000, '2.1 km from MIT Pune', 'MIT Pune', 4.5, 98, 1, 1, 'Sushma Kulkarni', 'Safe and well-managed girls hostel with CCTV, nutritious food and a supportive warden.', 'r2', 'WiFi, Food, Laundry, CCTV'),
(3, 101, 'Greenview PG', 'Bengaluru', 'HSR Layout', 'HSR Layout, Bengaluru, Karnataka', 'PG', 'Co-ed', 9800, 12000, '800 m from RV College', 'RV College', 4.3, 67, 1, 1, 'Rameshbhai Patel', 'Modern PG with good facilities and a safe location, close to RV College.', 'r3', 'WiFi, Laundry, CCTV, Power Backup'),
(4, 103, 'Sunrise Boys Hostel', 'Ahmedabad', 'Navrangpura', 'Navrangpura, Ahmedabad, Gujarat', 'Hostel', 'Male', 5500, 6000, '3.4 km from GU', 'Gujarat University', 4.1, 55, 0, 1, 'Mahesh Shah', 'Affordable boys hostel near Gujarat University with food and power backup.', 'r4', 'WiFi, Food, CCTV, Power Backup'),
(5, 102, 'Comfort Stay PG', 'Vadodara', 'Fatehgunj', 'Fatehgunj, Vadodara, Gujarat', 'PG', 'Female', 7800, 9000, '1.2 km from MSU Baroda', 'MSU Baroda', 4.6, 83, 1, 1, 'Priya Desai', 'Clean and secure PG for girls close to MSU Baroda.', 'r5', 'WiFi, Food, Laundry, CCTV'),
(6, 102, 'Urban Nest Co-Living', 'Pune', 'Kothrud', 'Kothrud, Pune, Maharashtra', 'Co-Living', 'Co-ed', 11000, 15000, '0.5 km from Symbiosis', 'Symbiosis', 4.8, 211, 1, 1, 'Sushma Kulkarni', 'Premium co-living space with modern amenities minutes from Symbiosis.', 'r6', 'WiFi, Laundry, CCTV, Power Backup');

SET IDENTITY_INSERT dbo.Properties OFF;

-- Seed Rooms
SET IDENTITY_INSERT dbo.Rooms ON;

INSERT INTO dbo.Rooms (RoomId, PropertyId, PropertyName, RoomNumber, Type, Capacity, Occupied, Rent, Status)
VALUES
(1, 1, 'Shree Residency', '101', 'Single', 1, 1, 11000, 'Full'),
(2, 1, 'Shree Residency', '102', 'Double Sharing', 2, 1, 8500, 'Partial'),
(3, 1, 'Shree Residency', '201', 'Double Sharing', 2, 2, 8500, 'Full'),
(4, 1, 'Shree Residency', '202', 'Triple Sharing', 3, 2, 7000, 'Partial'),
(5, 1, 'Shree Residency', '203', 'Single', 1, 0, 11000, 'Available'),
(6, 1, 'Shree Residency', '301', 'Double Sharing', 2, 0, 8500, 'Available'),
(7, 1, 'Shree Residency', '302', 'Triple Sharing', 3, 3, 7000, 'Full'),
(8, 1, 'Shree Residency', '401', 'Single', 1, 0, 11000, 'Maintenance'),

(9, 2, 'Ananya Girls Hostel', '101', 'Double Sharing', 2, 1, 7200, 'Partial'),
(10, 2, 'Ananya Girls Hostel', '102', 'Single', 1, 1, 9500, 'Full'),
(11, 3, 'Greenview PG', '101', 'Double Sharing', 2, 1, 9800, 'Partial'),
(12, 3, 'Greenview PG', '102', 'Single', 1, 0, 13000, 'Available');

SET IDENTITY_INSERT dbo.Rooms OFF;

-- Seed Bookings
SET IDENTITY_INSERT dbo.Bookings ON;

INSERT INTO dbo.Bookings (BookingId, Code, StudentId, StudentName, StudentEmail, StudentPhone, StudentCollege, StudentCourse, PropertyId, PropertyName, OwnerName, RoomType, Rent, RequestDate, MoveInDate, Status, Message, Guardian, Duration)
VALUES
(1, 'AVR-2025-0182', 1, 'Arjun Mehta', 'arjun@ldce.ac.in', '+91 98765 43210', 'LDCE Ahmedabad', 'B.Tech Computer Engineering', 1, 'Shree Residency', 'Rameshbhai Patel', 'Double Sharing', 8500, '2025-06-15', '2025-07-01', 'Accepted', 'Hi, I am a 2nd year student and am looking for accommodation near LDCE. Your PG looks ideal. Please confirm availability.', 'Suresh Mehta', '11 months'),
(2, 'AVR-2025-0201', 3, 'Karan Iyer', 'karan@sit.edu', '+91 76543 21098', 'Symbiosis Institute', 'B.Tech Computer Science', 1, 'Shree Residency', 'Rameshbhai Patel', 'Double Sharing', 8500, '2025-07-21', '2025-08-01', 'Pending', 'Please confirm food timings and whether power backup is available.', 'Suresh Iyer', '11 months'),
(3, 'AVR-2025-0202', 4, 'Meera Patel', 'meera@msubaroda.ac.in', '+91 65432 10987', 'MSU Baroda', 'B.Com', 2, 'Ananya Girls Hostel', 'Sushma Kulkarni', 'Single', 7200, '2025-07-22', '2025-08-05', 'Pending', 'Safety is my priority. Please share details about entry timings and CCTV.', 'Nilesh Patel', '10 months'),
(4, 'AVR-2025-0203', 1, 'Arjun Mehta', 'arjun@ldce.ac.in', '+91 98765 43210', 'LDCE Ahmedabad', 'B.Tech Computer Engineering', 6, 'Urban Nest Co-Living', 'Sushma Kulkarni', 'Single', 15000, '2025-06-20', '2025-07-15', 'Pending', 'I would like a single room for the coming semester.', 'Suresh Mehta', '11 months'),
(5, 'AVR-2024-0098', 1, 'Arjun Mehta', 'arjun@ldce.ac.in', '+91 98765 43210', 'LDCE Ahmedabad', 'B.Tech Computer Engineering', 3, 'Greenview PG', 'Rameshbhai Patel', 'Double Sharing', 9800, '2024-07-10', '2024-08-01', 'Accepted', 'Looking for a peaceful PG close to college.', 'Suresh Mehta', '11 months'),
(6, 'AVR-2024-0071', 2, 'Sneha Joshi', 'sneha@mitpune.edu.in', '+91 87654 32109', 'MIT Pune', 'B.Des', 5, 'Comfort Stay PG', 'Priya Desai', 'Double Sharing', 7800, '2024-12-01', '2025-01-01', 'Cancelled', 'Requesting a double sharing room.', 'Anil Joshi', '9 months');

SET IDENTITY_INSERT dbo.Bookings OFF;

-- Seed Reviews
SET IDENTITY_INSERT dbo.Reviews ON;

INSERT INTO dbo.Reviews (ReviewId, PropertyId, PropertyName, StudentId, StudentName, College, Rating, Date, Comment, OwnerReply)
VALUES
(1, 1, 'Shree Residency', 1, 'Arjun Mehta', 'LDCE Ahmedabad', 5, '2025-08-12', 'Shree Residency has been my home for 2 years. The food is consistently good, staff is responsive, and the WiFi never lets you down during submission season.', 'Thank you Arjun! It is always wonderful to hear from our long-term residents. All the best with your final year.'),
(2, 1, 'Shree Residency', NULL, 'Priyanka Shah', 'Nirma University', 4, '2025-01-28', 'Clean rooms, decent food, and the owner is very helpful. Overall a very good PG experience.', NULL),
(3, 2, 'Ananya Girls Hostel', 2, 'Sneha Joshi', 'MIT Pune', 5, '2025-02-14', 'The warden is very supportive, food is nutritious, and I feel completely safe here.', NULL),
(4, 3, 'Greenview PG', 1, 'Arjun Mehta', 'LDCE Ahmedabad', 4, '2024-09-18', 'Good facilities and safe location. Laundry service can be improved.', NULL),
(5, 1, 'Shree Residency', NULL, 'Vikram Nair', 'NIT Surat', 5, '2025-07-20', 'Clean rooms, transparent pricing and a very helpful owner. The location is perfect for college. Food quality is reliable and every concern was handled quickly.', NULL),
(6, 3, 'Greenview PG', NULL, 'Rohan Kapoor', 'LDCE Ahmedabad', 4, '2025-07-11', 'Good stay and quick owner response. WiFi could be faster during evenings.', NULL);

SET IDENTITY_INSERT dbo.Reviews OFF;

-- Seed SavedProperties
INSERT INTO dbo.SavedProperties (StudentEmail, PropertyId, SavedOn)
VALUES
('arjun@ldce.ac.in', 1, GETDATE()),
('arjun@ldce.ac.in', 3, GETDATE());

-- Seed Notifications
SET IDENTITY_INSERT dbo.Notifications ON;

INSERT INTO dbo.Notifications (NotificationId, Audience, UserEmail, Title, Message, TimeAgo, IsRead, CreatedOn)
VALUES
(1, 'Student', 'arjun@ldce.ac.in', 'Request accepted', 'Your accommodation request for Shree Residency has been accepted.', '2 hours ago', 0, GETDATE()),
(2, 'Student', 'arjun@ldce.ac.in', 'New message from owner', 'The property owner has shared move-in instructions.', '5 hours ago', 0, GETDATE()),
(3, 'Student', 'arjun@ldce.ac.in', 'Review reminder', 'How was your stay at Greenview PG? Share your experience.', '2 days ago', 1, GETDATE()),
(4, 'Student', 'arjun@ldce.ac.in', 'Profile updated', 'Your profile information was updated successfully.', '1 week ago', 1, GETDATE()),

(11, 'Owner', 'ramesh@shreeproperties.in', 'New booking request', 'Karan Iyer requested a Double Sharing room at Shree Residency.', '10 minutes ago', 0, GETDATE()),
(12, 'Owner', 'ramesh@shreeproperties.in', 'New booking request', 'Meera Patel requested a Single Room at Ananya Girls Hostel.', '1 hour ago', 0, GETDATE()),
(13, 'Owner', 'ramesh@shreeproperties.in', 'New review received', 'Vikram Nair rated Shree Residency 5 stars.', 'Yesterday', 0, GETDATE()),
(14, 'Owner', 'ramesh@shreeproperties.in', 'Property verification complete', 'Greenview PG has been verified and is now visible publicly.', '2 days ago', 1, GETDATE()),
(15, 'Owner', 'ramesh@shreeproperties.in', 'Room occupancy updated', 'Room 201 at Shree Residency is now fully occupied.', '4 days ago', 1, GETDATE()),

(21, 'Admin', 'admin@avasthanam.com', 'New property submitted', 'Sunrise Boys Hostel is awaiting verification.', '15 minutes ago', 0, GETDATE()),
(22, 'Admin', 'admin@avasthanam.com', 'New owner registered', 'A new owner account was created for Mahesh Shah.', '3 hours ago', 0, GETDATE()),
(23, 'Admin', 'admin@avasthanam.com', 'Review flagged', 'A review on Comfort Stay PG was reported by an owner.', '1 day ago', 1, GETDATE());

SET IDENTITY_INSERT dbo.Notifications OFF;
