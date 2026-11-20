using System;
using System.Collections.Generic;
using System.Linq;

namespace AVASTHANAM.Models
{
    /// <summary>
    /// Central typed sample data used by every page (no database needed).
    /// Because the lists are static, actions such as Accept/Block/Deactivate
    /// are visible on other pages during the same run of the application.
    ///
    /// Requirement: generic collections (List&lt;T&gt;, Dictionary&lt;K,V&gt;) and
    /// delegates are used here for real filtering / listing / comparison.
    /// </summary>
    public static class SampleData
    {
        // ---------------- Collections (List<T>) ----------------
        public static List<Property> Properties = new List<Property>();
        public static List<Room> Rooms = new List<Room>();
        public static List<UserAccount> Users = new List<UserAccount>();
        public static List<Booking> Bookings = new List<Booking>();
        public static List<Review> Reviews = new List<Review>();
        public static List<NotificationItem> Notifications = new List<NotificationItem>();

        // Static constructor fills the sample data once per application run.
        static SampleData()
        {
            SeedProperties();
            SeedRooms();
            SeedUsers();
            SeedBookings();
            SeedReviews();
            SeedNotifications();

            // Load live relational data from Database1.mdf via ADO.NET if connected
            try
            {
                AVASTHANAM.DataAccess.DbHelper.ReloadSampleData();
            }
            catch
            {
                // Fall back gracefully to seeded in-memory data
            }
        }

        // =================================================================
        // SEED DATA
        // =================================================================
        private static void SeedProperties()
        {
            Properties.Add(new Property { Id = 1, Name = "Shree Residency", City = "Ahmedabad", Area = "Satellite", Address = "Near Satellite Road, Satellite, Ahmedabad", Type = "PG", Gender = "Male", Rent = 8500, Deposit = 10000, Distance = "1.8 km from LDCE", NearbyCollege = "LDCE", Rating = 4.7, ReviewCount = 142, IsVerified = true, IsActive = true, OwnerName = "Rameshbhai Patel", ImageClass = "r1", Description = "Comfortable and verified student accommodation near LDCE with transparent pricing, furnished rooms and direct owner support.", Facilities = new List<string> { "WiFi", "Food", "Laundry", "CCTV", "Power Backup", "Parking" } });
            Properties.Add(new Property { Id = 2, Name = "Ananya Girls Hostel", City = "Pune", Area = "Viman Nagar", Address = "Viman Nagar, Pune, Maharashtra", Type = "Hostel", Gender = "Female", Rent = 7200, Deposit = 8000, Distance = "2.1 km from MIT Pune", NearbyCollege = "MIT Pune", Rating = 4.5, ReviewCount = 98, IsVerified = true, IsActive = true, OwnerName = "Sushma Kulkarni", ImageClass = "r2", Description = "Safe and well-managed girls hostel with CCTV, nutritious food and a supportive warden.", Facilities = new List<string> { "WiFi", "Food", "Laundry", "CCTV" } });
            Properties.Add(new Property { Id = 3, Name = "Greenview PG", City = "Bengaluru", Area = "HSR Layout", Address = "HSR Layout, Bengaluru, Karnataka", Type = "PG", Gender = "Co-ed", Rent = 9800, Deposit = 12000, Distance = "800 m from RV College", NearbyCollege = "RV College", Rating = 4.3, ReviewCount = 67, IsVerified = true, IsActive = true, OwnerName = "Rameshbhai Patel", ImageClass = "r3", Description = "Modern PG with good facilities and a safe location, close to RV College.", Facilities = new List<string> { "WiFi", "Laundry", "CCTV", "Power Backup" } });
            Properties.Add(new Property { Id = 4, Name = "Sunrise Boys Hostel", City = "Ahmedabad", Area = "Navrangpura", Address = "Navrangpura, Ahmedabad, Gujarat", Type = "Hostel", Gender = "Male", Rent = 5500, Deposit = 6000, Distance = "3.4 km from GU", NearbyCollege = "Gujarat University", Rating = 4.1, ReviewCount = 55, IsVerified = false, IsActive = true, OwnerName = "Mahesh Shah", ImageClass = "r4", Description = "Affordable boys hostel near Gujarat University with food and power backup.", Facilities = new List<string> { "WiFi", "Food", "CCTV", "Power Backup" } });
            Properties.Add(new Property { Id = 5, Name = "Comfort Stay PG", City = "Vadodara", Area = "Fatehgunj", Address = "Fatehgunj, Vadodara, Gujarat", Type = "PG", Gender = "Female", Rent = 7800, Deposit = 9000, Distance = "1.2 km from MSU Baroda", NearbyCollege = "MSU Baroda", Rating = 4.6, ReviewCount = 83, IsVerified = true, IsActive = true, OwnerName = "Priya Desai", ImageClass = "r5", Description = "Clean and secure PG for girls close to MSU Baroda.", Facilities = new List<string> { "WiFi", "Food", "Laundry", "CCTV" } });
            Properties.Add(new Property { Id = 6, Name = "Urban Nest Co-Living", City = "Pune", Area = "Kothrud", Address = "Kothrud, Pune, Maharashtra", Type = "Co-Living", Gender = "Co-ed", Rent = 11000, Deposit = 15000, Distance = "0.5 km from Symbiosis", NearbyCollege = "Symbiosis", Rating = 4.8, ReviewCount = 211, IsVerified = true, IsActive = true, OwnerName = "Sushma Kulkarni", ImageClass = "r6", Description = "Premium co-living space with modern amenities minutes from Symbiosis.", Facilities = new List<string> { "WiFi", "Laundry", "CCTV", "Power Backup" } });
        }

        private static void SeedRooms()
        {
            Rooms.Add(new Room { Id = 1, PropertyId = 1, PropertyName = "Shree Residency", Number = "101", Type = "Single", Capacity = 1, Occupied = 1, Rent = 11000, Status = "Full" });
            Rooms.Add(new Room { Id = 2, PropertyId = 1, PropertyName = "Shree Residency", Number = "102", Type = "Double Sharing", Capacity = 2, Occupied = 1, Rent = 8500, Status = "Partial" });
            Rooms.Add(new Room { Id = 3, PropertyId = 1, PropertyName = "Shree Residency", Number = "201", Type = "Double Sharing", Capacity = 2, Occupied = 2, Rent = 8500, Status = "Full" });
            Rooms.Add(new Room { Id = 4, PropertyId = 1, PropertyName = "Shree Residency", Number = "202", Type = "Triple Sharing", Capacity = 3, Occupied = 2, Rent = 7000, Status = "Partial" });
            Rooms.Add(new Room { Id = 5, PropertyId = 1, PropertyName = "Shree Residency", Number = "203", Type = "Single", Capacity = 1, Occupied = 0, Rent = 11000, Status = "Available" });
            Rooms.Add(new Room { Id = 6, PropertyId = 1, PropertyName = "Shree Residency", Number = "301", Type = "Double Sharing", Capacity = 2, Occupied = 0, Rent = 8500, Status = "Available" });
            Rooms.Add(new Room { Id = 7, PropertyId = 1, PropertyName = "Shree Residency", Number = "302", Type = "Triple Sharing", Capacity = 3, Occupied = 3, Rent = 7000, Status = "Full" });
            Rooms.Add(new Room { Id = 8, PropertyId = 1, PropertyName = "Shree Residency", Number = "401", Type = "Single", Capacity = 1, Occupied = 0, Rent = 11000, Status = "Available" });
        }

        private static void SeedUsers()
        {
            Users.Add(new UserAccount { Id = 1, FullName = "Arjun Mehta", Email = "arjun@ldce.ac.in", Phone = "+91 98765 43210", Role = "Student", College = "LDCE Ahmedabad", Course = "B.Tech Computer Engineering", City = "Ahmedabad", Status = "Active", JoinedOn = new DateTime(2025, 1, 10) });
            Users.Add(new UserAccount { Id = 2, FullName = "Sneha Joshi", Email = "sneha@mitpune.edu.in", Phone = "+91 87654 32109", Role = "Student", College = "MIT Pune", Course = "B.Des", City = "Pune", Status = "Active", JoinedOn = new DateTime(2025, 2, 5) });
            Users.Add(new UserAccount { Id = 3, FullName = "Karan Iyer", Email = "karan@sit.edu", Phone = "+91 76543 21098", Role = "Student", College = "Symbiosis Institute", Course = "B.Tech Computer Science", City = "Pune", Status = "Active", JoinedOn = new DateTime(2025, 2, 18) });
            Users.Add(new UserAccount { Id = 4, FullName = "Meera Patel", Email = "meera@msubaroda.ac.in", Phone = "+91 65432 10987", Role = "Student", College = "MSU Baroda", Course = "B.Com", City = "Vadodara", Status = "Active", JoinedOn = new DateTime(2025, 3, 2) });
            Users.Add(new UserAccount { Id = 5, FullName = "Rohit Sharma", Email = "rohit@nitsurat.ac.in", Phone = "+91 54321 09876", Role = "Student", College = "NIT Surat", Course = "B.Tech IT", City = "Surat", Status = "Blocked", JoinedOn = new DateTime(2025, 1, 22) });
            Users.Add(new UserAccount { Id = 6, FullName = "Priya Sharma", Email = "priya@ldce.ac.in", Phone = "+91 91234 56780", Role = "Student", College = "LDCE Ahmedabad", Course = "B.Tech IT", City = "Ahmedabad", Status = "Active", JoinedOn = new DateTime(2025, 6, 28) });

            Users.Add(new UserAccount { Id = 101, FullName = "Rameshbhai Patel", Email = "ramesh@shreeproperties.in", Phone = "+91 94269 87654", Role = "Owner", City = "Ahmedabad", BusinessName = "Shree Properties", Status = "Active", JoinedOn = new DateTime(2024, 11, 15), PropertyCount = 3 });
            Users.Add(new UserAccount { Id = 102, FullName = "Sushma Kulkarni", Email = "sushma@gmail.com", Phone = "+91 87654 32109", Role = "Owner", City = "Pune", BusinessName = "Kulkarni Stays", Status = "Active", JoinedOn = new DateTime(2024, 12, 2), PropertyCount = 2 });
            Users.Add(new UserAccount { Id = 103, FullName = "Mahesh Shah", Email = "mahesh@gmail.com", Phone = "+91 76543 21098", Role = "Owner", City = "Ahmedabad", BusinessName = "Shah Hostels", Status = "Active", JoinedOn = new DateTime(2025, 1, 8), PropertyCount = 1 });
            Users.Add(new UserAccount { Id = 104, FullName = "Rakesh Mehta", Email = "rakesh@gmail.com", Phone = "+91 54321 09876", Role = "Owner", City = "Bengaluru", BusinessName = "Mehta Homes", Status = "Blocked", JoinedOn = new DateTime(2024, 10, 5), PropertyCount = 1 });

            // Every seeded demo account uses the same demo password (shown on the login page).
            // New accounts created on the Register page store their own chosen password.
            foreach (UserAccount user in Users)
            {
                user.Password = "password123";
            }
        }

        private static void SeedBookings()
        {
            Bookings.Add(new Booking { Id = 1, Code = "AVR-2025-0182", StudentName = "Arjun Mehta", StudentEmail = "arjun@ldce.ac.in", StudentPhone = "+91 98765 43210", StudentCollege = "LDCE Ahmedabad", StudentCourse = "B.Tech Computer Engineering", PropertyName = "Shree Residency", OwnerName = "Rameshbhai Patel", RoomType = "Double Sharing", Rent = 8500, RequestDate = new DateTime(2025, 6, 15), MoveInDate = new DateTime(2025, 7, 1), Status = "Accepted", Message = "Hi, I am a 2nd year student and am looking for accommodation near LDCE. Your PG looks ideal. Please confirm availability.", Guardian = "Suresh Mehta", Duration = "11 months" });
            Bookings.Add(new Booking { Id = 2, Code = "AVR-2025-0201", StudentName = "Karan Iyer", StudentEmail = "karan@sit.edu", StudentPhone = "+91 76543 21098", StudentCollege = "Symbiosis Institute", StudentCourse = "B.Tech Computer Science", PropertyName = "Shree Residency", OwnerName = "Rameshbhai Patel", RoomType = "Double Sharing", Rent = 8500, RequestDate = new DateTime(2025, 7, 21), MoveInDate = new DateTime(2025, 8, 1), Status = "Pending", Message = "Please confirm food timings and whether power backup is available.", Guardian = "Suresh Iyer", Duration = "11 months" });
            Bookings.Add(new Booking { Id = 3, Code = "AVR-2025-0202", StudentName = "Meera Patel", StudentEmail = "meera@msubaroda.ac.in", StudentPhone = "+91 65432 10987", StudentCollege = "MSU Baroda", StudentCourse = "B.Com", PropertyName = "Ananya Girls Hostel", OwnerName = "Sushma Kulkarni", RoomType = "Single", Rent = 7200, RequestDate = new DateTime(2025, 7, 22), MoveInDate = new DateTime(2025, 8, 5), Status = "Pending", Message = "Safety is my priority. Please share details about entry timings and CCTV.", Guardian = "Nilesh Patel", Duration = "10 months" });
            Bookings.Add(new Booking { Id = 4, Code = "AVR-2025-0203", StudentName = "Arjun Mehta", StudentEmail = "arjun@ldce.ac.in", StudentPhone = "+91 98765 43210", StudentCollege = "LDCE Ahmedabad", StudentCourse = "B.Tech Computer Engineering", PropertyName = "Urban Nest Co-Living", OwnerName = "Sushma Kulkarni", RoomType = "Single", Rent = 15000, RequestDate = new DateTime(2025, 6, 20), MoveInDate = new DateTime(2025, 7, 15), Status = "Pending", Message = "I would like a single room for the coming semester.", Guardian = "Suresh Mehta", Duration = "11 months" });
            Bookings.Add(new Booking { Id = 5, Code = "AVR-2024-0098", StudentName = "Arjun Mehta", StudentEmail = "arjun@ldce.ac.in", StudentPhone = "+91 98765 43210", StudentCollege = "LDCE Ahmedabad", StudentCourse = "B.Tech Computer Engineering", PropertyName = "Greenview PG", OwnerName = "Rameshbhai Patel", RoomType = "Double Sharing", Rent = 9800, RequestDate = new DateTime(2024, 7, 10), MoveInDate = new DateTime(2024, 8, 1), Status = "Accepted", Message = "Looking for a peaceful PG close to college.", Guardian = "Suresh Mehta", Duration = "11 months" });
            Bookings.Add(new Booking { Id = 6, Code = "AVR-2024-0071", StudentName = "Sneha Joshi", StudentEmail = "sneha@mitpune.edu.in", StudentPhone = "+91 87654 32109", StudentCollege = "MIT Pune", StudentCourse = "B.Des", PropertyName = "Comfort Stay PG", OwnerName = "Priya Desai", RoomType = "Double Sharing", Rent = 7800, RequestDate = new DateTime(2024, 12, 1), MoveInDate = new DateTime(2025, 1, 1), Status = "Cancelled", Message = "Requesting a double sharing room.", Guardian = "Anil Joshi", Duration = "9 months" });
        }

        private static void SeedReviews()
        {
            Reviews.Add(new Review { Id = 1, StudentName = "Arjun Mehta", College = "LDCE Ahmedabad", PropertyName = "Shree Residency", Rating = 5, Date = new DateTime(2025, 8, 12), Comment = "Shree Residency has been my home for 2 years. The food is consistently good, staff is responsive, and the WiFi never lets you down during submission season.", OwnerReply = null });
            Reviews.Add(new Review { Id = 2, StudentName = "Priyanka Shah", College = "Nirma University", PropertyName = "Shree Residency", Rating = 4, Date = new DateTime(2025, 1, 28), Comment = "Clean rooms, decent food, and the owner is very helpful. Overall a very good PG experience.", OwnerReply = null });
            Reviews.Add(new Review { Id = 3, StudentName = "Sneha Joshi", College = "MIT Pune", PropertyName = "Ananya Girls Hostel", Rating = 5, Date = new DateTime(2025, 2, 14), Comment = "The warden is very supportive, food is nutritious, and I feel completely safe here.", OwnerReply = null });
            Reviews.Add(new Review { Id = 4, StudentName = "Arjun Mehta", College = "LDCE Ahmedabad", PropertyName = "Greenview PG", Rating = 4, Date = new DateTime(2024, 9, 18), Comment = "Good facilities and safe location. Laundry service can be improved.", OwnerReply = null });
            Reviews.Add(new Review { Id = 5, StudentName = "Vikram Nair", College = "NIT Surat", PropertyName = "Shree Residency", Rating = 5, Date = new DateTime(2025, 7, 20), Comment = "Clean rooms, transparent pricing and a very helpful owner. The location is perfect for college. Food quality is reliable and every concern was handled quickly.", OwnerReply = null });
            Reviews.Add(new Review { Id = 6, StudentName = "Rohan Kapoor", College = "LDCE Ahmedabad", PropertyName = "Greenview PG", Rating = 4, Date = new DateTime(2025, 7, 11), Comment = "Good stay and quick owner response. WiFi could be faster during evenings.", OwnerReply = null });
        }

        private static void SeedNotifications()
        {
            Notifications.Add(new NotificationItem { Id = 1, Audience = "Student", Title = "Request accepted", Message = "Your accommodation request for Shree Residency has been accepted.", TimeAgo = "2 hours ago", IsRead = false });
            Notifications.Add(new NotificationItem { Id = 2, Audience = "Student", Title = "New message from owner", Message = "The property owner has shared move-in instructions.", TimeAgo = "5 hours ago", IsRead = false });
            Notifications.Add(new NotificationItem { Id = 3, Audience = "Student", Title = "Review reminder", Message = "How was your stay at Greenview PG? Share your experience.", TimeAgo = "2 days ago", IsRead = true });
            Notifications.Add(new NotificationItem { Id = 4, Audience = "Student", Title = "Profile updated", Message = "Your profile information was updated successfully.", TimeAgo = "1 week ago", IsRead = true });

            Notifications.Add(new NotificationItem { Id = 11, Audience = "Owner", Title = "New booking request", Message = "Karan Iyer requested a Double Sharing room at Shree Residency.", TimeAgo = "10 minutes ago", IsRead = false });
            Notifications.Add(new NotificationItem { Id = 12, Audience = "Owner", Title = "New booking request", Message = "Meera Patel requested a Single Room at Ananya Girls Hostel.", TimeAgo = "1 hour ago", IsRead = false });
            Notifications.Add(new NotificationItem { Id = 13, Audience = "Owner", Title = "New review received", Message = "Vikram Nair rated Shree Residency 5 stars.", TimeAgo = "Yesterday", IsRead = false });
            Notifications.Add(new NotificationItem { Id = 14, Audience = "Owner", Title = "Property verification complete", Message = "Greenview PG has been verified and is now visible publicly.", TimeAgo = "2 days ago", IsRead = true });
            Notifications.Add(new NotificationItem { Id = 15, Audience = "Owner", Title = "Room occupancy updated", Message = "Room 201 at Shree Residency is now fully occupied.", TimeAgo = "4 days ago", IsRead = true });

            Notifications.Add(new NotificationItem { Id = 21, Audience = "Admin", Title = "New property submitted", Message = "Sunrise Boys Hostel is awaiting verification.", TimeAgo = "15 minutes ago", IsRead = false });
            Notifications.Add(new NotificationItem { Id = 22, Audience = "Admin", Title = "New owner registered", Message = "A new owner account was created for Mahesh Shah.", TimeAgo = "3 hours ago", IsRead = false });
            Notifications.Add(new NotificationItem { Id = 23, Audience = "Admin", Title = "Review flagged", Message = "A review on Comfort Stay PG was reported by an owner.", TimeAgo = "1 day ago", IsRead = true });
        }

        // =================================================================
        // QUERY HELPERS (delegates + generic collections)
        // =================================================================

        /// <summary>Filter a property list by city / type / gender / budget / verified.</summary>
        public static List<Property> SearchProperties(string city, string type, string gender, decimal minRent, decimal maxRent, bool verifiedOnly)
        {
            // Custom delegate used as a real filter rule.
            PropertyFilter filter = delegate (Property p)
            {
                bool ok = true;
                if (!string.IsNullOrEmpty(city)) ok = ok && p.City == city;
                if (!string.IsNullOrEmpty(type)) ok = ok && p.Type == type;
                if (!string.IsNullOrEmpty(gender)) ok = ok && p.Gender == gender;
                if (minRent > 0) ok = ok && p.Rent >= minRent;
                if (maxRent > 0) ok = ok && p.Rent <= maxRent;
                if (verifiedOnly) ok = ok && p.IsVerified;
                return ok;
            };
            return FilterProperties(filter);
        }

        /// <summary>Filter using the custom PropertyFilter delegate.</summary>
        public static List<Property> FilterProperties(PropertyFilter filter)
        {
            List<Property> result = new List<Property>();
            foreach (Property property in Properties)
            {
                if (filter(property)) result.Add(property);
            }
            return result;
        }

        /// <summary>Filter using a Func predicate (lambda on the pages).</summary>
        public static List<Property> FilterProperties(Func<Property, bool> predicate)
        {
            return Properties.Where(predicate).ToList();
        }

        /// <summary>Sort a copy of a list using a Comparison delegate.</summary>
        public static List<Property> SortProperties(List<Property> source, Comparison<Property> comparison)
        {
            List<Property> copy = new List<Property>(source);
            copy.Sort(comparison);
            return copy;
        }

        public static Property GetProperty(int id)
        {
            return Properties.FirstOrDefault(p => p.Id == id);
        }

        public static List<UserAccount> GetUsers(string role)
        {
            return Users.Where(u => u.Role == role).ToList();
        }

        public static List<Booking> GetBookingsForStudent(string studentName)
        {
            return Bookings.Where(b => !string.IsNullOrEmpty(b.StudentName) && string.Equals(b.StudentName, studentName, StringComparison.OrdinalIgnoreCase)).ToList();
        }

        public static List<Booking> GetBookingsForOwner(string ownerName)
        {
            return Bookings.Where(b => !string.IsNullOrEmpty(b.OwnerName) && string.Equals(b.OwnerName, ownerName, StringComparison.OrdinalIgnoreCase)).ToList();
        }

        public static List<Review> GetReviewsForProperty(string propertyName)
        {
            return Reviews.Where(r => !string.IsNullOrEmpty(r.PropertyName) && string.Equals(r.PropertyName, propertyName, StringComparison.OrdinalIgnoreCase)).ToList();
        }

        public static List<NotificationItem> GetNotifications(string audience)
        {
            return Notifications.Where(n => n.Audience == audience).ToList();
        }

        // -------- Dictionary grouping (generic collection requirement) --------
        public static Dictionary<string, int> CountPropertiesByCity()
        {
            Dictionary<string, int> counts = new Dictionary<string, int>();
            foreach (Property p in Properties)
            {
                if (counts.ContainsKey(p.City)) counts[p.City]++;
                else counts[p.City] = 1;
            }
            return counts;
        }

        public static Dictionary<string, int> CountPropertiesByType()
        {
            Dictionary<string, int> counts = new Dictionary<string, int>();
            foreach (Property p in Properties)
            {
                if (counts.ContainsKey(p.Type)) counts[p.Type]++;
                else counts[p.Type] = 1;
            }
            return counts;
        }

        public static Dictionary<string, int> CountBookingsByStatus()
        {
            Dictionary<string, int> counts = new Dictionary<string, int>();
            foreach (Booking b in Bookings)
            {
                if (counts.ContainsKey(b.Status)) counts[b.Status]++;
                else counts[b.Status] = 1;
            }
            return counts;
        }
    }
}
