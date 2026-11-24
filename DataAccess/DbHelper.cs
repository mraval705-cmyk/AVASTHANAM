using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using AVASTHANAM.Models;

namespace AVASTHANAM.DataAccess
{
    /// <summary>
    /// Central ADO.NET Data Access Layer for AVASTHANAM.
    /// Uses System.Data.SqlClient with parameterized queries to connect
    /// to SQL Server LocalDB (App_Data\Database1.mdf).
    ///
    /// Key ADO.NET components used:
    /// 1. SqlConnection  - Establishes connection to the database
    /// 2. SqlCommand     - Executes SQL queries and commands
    /// 3. SqlParameter   - Prevents SQL Injection by safely binding inputs
    /// 4. SqlDataAdapter - Fills disconnected DataTables with query results
    /// 5. SqlDataReader  - Reads forward-only streams of data rows
    /// </summary>
    public static class DbHelper
    {
        // Reads connection string from Web.config <connectionStrings>
        public static string ConnectionString
        {
            get
            {
                ConnectionStringSettings setting = ConfigurationManager.ConnectionStrings["AvasthanamDb"];
                if (setting != null && !string.IsNullOrEmpty(setting.ConnectionString))
                {
                    return setting.ConnectionString;
                }
                // Fallback for safety
                return @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\Database1.mdf;Integrated Security=True;Connect Timeout=30;";
            }
        }

        /// <summary>
        /// Creates and returns a new SqlConnection object.
        /// </summary>
        public static SqlConnection GetConnection()
        {
            return new SqlConnection(ConnectionString);
        }

        // =====================================================================
        // CORE ADO.NET HELPER METHODS
        // =====================================================================

        /// <summary>
        /// Executes a SELECT query with parameters and fills a DataTable.
        /// Demonstrates SqlDataAdapter and DataTable usage.
        /// </summary>
        public static DataTable ExecuteDataTable(string query, params SqlParameter[] parameters)
        {
            DataTable dt = new DataTable();
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parameters != null && parameters.Length > 0)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        adapter.Fill(dt);
                    }
                }
            }
            return dt;
        }

        /// <summary>
        /// Executes an INSERT, UPDATE, or DELETE SQL statement.
        /// Returns the number of affected rows.
        /// </summary>
        public static int ExecuteNonQuery(string query, params SqlParameter[] parameters)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parameters != null && parameters.Length > 0)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    conn.Open();
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        /// <summary>
        /// Executes a query that returns a single scalar value (e.g. COUNT or SCOPE_IDENTITY).
        /// </summary>
        public static object ExecuteScalar(string query, params SqlParameter[] parameters)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parameters != null && parameters.Length > 0)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    conn.Open();
                    return cmd.ExecuteScalar();
                }
            }
        }

        // =====================================================================
        // USER DATA ACCESS METHODS
        // =====================================================================

        public static UserAccount AuthenticateUser(string email, string password, string role = null)
        {
            string query = string.IsNullOrEmpty(role)
                ? "SELECT * FROM dbo.Users WHERE Email = @Email AND Password = @Password"
                : "SELECT * FROM dbo.Users WHERE Email = @Email AND Password = @Password AND Role = @Role";

            List<SqlParameter> parameters = new List<SqlParameter>
            {
                new SqlParameter("@Email", (object)email ?? DBNull.Value),
                new SqlParameter("@Password", (object)password ?? DBNull.Value)
            };
            if (!string.IsNullOrEmpty(role))
            {
                parameters.Add(new SqlParameter("@Role", role));
            }

            DataTable dt = ExecuteDataTable(query, parameters.ToArray());
            if (dt.Rows.Count > 0)
            {
                return MapUser(dt.Rows[0]);
            }
            return null;
        }

        public static UserAccount GetUserByEmail(string email)
        {
            string query = "SELECT * FROM dbo.Users WHERE Email = @Email";
            DataTable dt = ExecuteDataTable(query, new SqlParameter("@Email", (object)email ?? DBNull.Value));
            if (dt.Rows.Count > 0)
            {
                return MapUser(dt.Rows[0]);
            }
            return null;
        }

        public static List<UserAccount> GetUsersByRole(string role)
        {
            string query = string.IsNullOrEmpty(role) 
                ? "SELECT * FROM dbo.Users ORDER BY UserId" 
                : "SELECT * FROM dbo.Users WHERE Role = @Role ORDER BY UserId";
            
            DataTable dt = string.IsNullOrEmpty(role)
                ? ExecuteDataTable(query)
                : ExecuteDataTable(query, new SqlParameter("@Role", role));

            List<UserAccount> list = new List<UserAccount>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(MapUser(row));
            }
            return list;
        }

        public static bool RegisterUser(UserAccount user)
        {
            string query = @"INSERT INTO dbo.Users (FullName, Email, Password, Role, Phone, College, Course, City, BusinessName, Status, JoinedOn, PropertyCount, Bio)
                             VALUES (@FullName, @Email, @Password, @Role, @Phone, @College, @Course, @City, @BusinessName, @Status, @JoinedOn, @PropertyCount, @Bio)";
            SqlParameter[] parameters = {
                new SqlParameter("@FullName", (object)user.FullName ?? DBNull.Value),
                new SqlParameter("@Email", (object)user.Email ?? DBNull.Value),
                new SqlParameter("@Password", (object)user.Password ?? "password123"),
                new SqlParameter("@Role", (object)user.Role ?? "Student"),
                new SqlParameter("@Phone", (object)user.Phone ?? DBNull.Value),
                new SqlParameter("@College", (object)user.College ?? DBNull.Value),
                new SqlParameter("@Course", (object)user.Course ?? DBNull.Value),
                new SqlParameter("@City", (object)user.City ?? DBNull.Value),
                new SqlParameter("@BusinessName", (object)user.BusinessName ?? DBNull.Value),
                new SqlParameter("@Status", (object)user.Status ?? "Active"),
                new SqlParameter("@JoinedOn", user.JoinedOn == DateTime.MinValue ? DateTime.Now : user.JoinedOn),
                new SqlParameter("@PropertyCount", user.PropertyCount),
                new SqlParameter("@Bio", DBNull.Value)
            };

            int affected = ExecuteNonQuery(query, parameters);
            ReloadSampleData();
            return affected > 0;
        }

        public static bool UpdateUserProfile(string email, string fullName, string phone, string college, string course, string city, string businessName)
        {
            string query = @"UPDATE dbo.Users 
                             SET FullName = @FullName, Phone = @Phone, College = @College, Course = @Course, City = @City, BusinessName = @BusinessName
                             WHERE Email = @Email";
            SqlParameter[] parameters = {
                new SqlParameter("@Email", email),
                new SqlParameter("@FullName", (object)fullName ?? DBNull.Value),
                new SqlParameter("@Phone", (object)phone ?? DBNull.Value),
                new SqlParameter("@College", (object)college ?? DBNull.Value),
                new SqlParameter("@Course", (object)course ?? DBNull.Value),
                new SqlParameter("@City", (object)city ?? DBNull.Value),
                new SqlParameter("@BusinessName", (object)businessName ?? DBNull.Value)
            };

            int affected = ExecuteNonQuery(query, parameters);
            ReloadSampleData();
            return affected > 0;
        }

        public static bool ChangePassword(string email, string newPassword)
        {
            string query = "UPDATE dbo.Users SET Password = @Password WHERE Email = @Email";
            int affected = ExecuteNonQuery(query, new SqlParameter("@Password", newPassword), new SqlParameter("@Email", email));
            ReloadSampleData();
            return affected > 0;
        }

        public static bool SetUserStatus(int userId, string status)
        {
            string query = "UPDATE dbo.Users SET Status = @Status WHERE UserId = @UserId";
            int affected = ExecuteNonQuery(query, new SqlParameter("@Status", status), new SqlParameter("@UserId", userId));
            ReloadSampleData();
            return affected > 0;
        }

        private static UserAccount MapUser(DataRow row)
        {
            return new UserAccount
            {
                Id = Convert.ToInt32(row["UserId"]),
                FullName = row["FullName"].ToString(),
                Email = row["Email"].ToString(),
                Password = row["Password"].ToString(),
                Role = row["Role"].ToString(),
                Phone = row["Phone"] == DBNull.Value ? "" : row["Phone"].ToString(),
                College = row["College"] == DBNull.Value ? "" : row["College"].ToString(),
                Course = row["Course"] == DBNull.Value ? "" : row["Course"].ToString(),
                City = row["City"] == DBNull.Value ? "" : row["City"].ToString(),
                BusinessName = row["BusinessName"] == DBNull.Value ? "" : row["BusinessName"].ToString(),
                Status = row["Status"].ToString(),
                JoinedOn = Convert.ToDateTime(row["JoinedOn"]),
                PropertyCount = Convert.ToInt32(row["PropertyCount"])
            };
        }

        // =====================================================================
        // PROPERTY DATA ACCESS METHODS
        // =====================================================================

        public static List<Property> GetAllProperties()
        {
            string query = "SELECT * FROM dbo.Properties ORDER BY PropertyId";
            DataTable dt = ExecuteDataTable(query);
            List<Property> list = new List<Property>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(MapProperty(row));
            }
            return list;
        }

        public static Property GetPropertyById(int id)
        {
            string query = "SELECT * FROM dbo.Properties WHERE PropertyId = @PropertyId";
            DataTable dt = ExecuteDataTable(query, new SqlParameter("@PropertyId", id));
            if (dt.Rows.Count > 0)
            {
                return MapProperty(dt.Rows[0]);
            }
            return null;
        }

        public static List<Property> GetPropertiesByOwner(string ownerName)
        {
            string query = "SELECT * FROM dbo.Properties WHERE OwnerName = @OwnerName ORDER BY PropertyId";
            DataTable dt = ExecuteDataTable(query, new SqlParameter("@OwnerName", (object)ownerName ?? DBNull.Value));
            List<Property> list = new List<Property>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(MapProperty(row));
            }
            return list;
        }

        public static int AddProperty(Property p)
        {
            string query = @"INSERT INTO dbo.Properties (Name, City, Area, Address, Type, Gender, Rent, Deposit, Distance, NearbyCollege, Rating, ReviewCount, IsVerified, IsActive, OwnerName, Description, ImageClass, Facilities, GalleryImages)
                             VALUES (@Name, @City, @Area, @Address, @Type, @Gender, @Rent, @Deposit, @Distance, @NearbyCollege, @Rating, @ReviewCount, @IsVerified, @IsActive, @OwnerName, @Description, @ImageClass, @Facilities, @GalleryImages);
                             SELECT SCOPE_IDENTITY();";
            SqlParameter[] parameters = {
                new SqlParameter("@Name", p.Name),
                new SqlParameter("@City", p.City),
                new SqlParameter("@Area", p.Area ?? ""),
                new SqlParameter("@Address", p.Address ?? ""),
                new SqlParameter("@Type", p.Type),
                new SqlParameter("@Gender", p.Gender),
                new SqlParameter("@Rent", p.Rent),
                new SqlParameter("@Deposit", p.Deposit),
                new SqlParameter("@Distance", p.Distance ?? ""),
                new SqlParameter("@NearbyCollege", p.NearbyCollege ?? ""),
                new SqlParameter("@Rating", p.Rating),
                new SqlParameter("@ReviewCount", p.ReviewCount),
                new SqlParameter("@IsVerified", p.IsVerified),
                new SqlParameter("@IsActive", p.IsActive),
                new SqlParameter("@OwnerName", p.OwnerName),
                new SqlParameter("@Description", p.Description ?? ""),
                new SqlParameter("@ImageClass", string.IsNullOrEmpty(p.ImageClass) ? "r1" : p.ImageClass),
                new SqlParameter("@Facilities", p.Facilities != null ? string.Join(", ", p.Facilities) : ""),
                new SqlParameter("@GalleryImages", (object)p.GalleryImages ?? DBNull.Value)
            };

            object result = ExecuteScalar(query, parameters);
            int newId = Convert.ToInt32(result);
            ReloadSampleData();
            return newId;
        }

        public static bool UpdateProperty(Property p)
        {
            string query = @"UPDATE dbo.Properties
                             SET Name = @Name, City = @City, Area = @Area, Address = @Address, Type = @Type, Gender = @Gender,
                                 Rent = @Rent, Deposit = @Deposit, Distance = @Distance, NearbyCollege = @NearbyCollege,
                                 Description = @Description, ImageClass = @ImageClass, Facilities = @Facilities,
                                 GalleryImages = @GalleryImages
                             WHERE PropertyId = @PropertyId";
            SqlParameter[] parameters = {
                new SqlParameter("@PropertyId", p.Id),
                new SqlParameter("@Name", p.Name),
                new SqlParameter("@City", p.City),
                new SqlParameter("@Area", p.Area ?? ""),
                new SqlParameter("@Address", p.Address ?? ""),
                new SqlParameter("@Type", p.Type),
                new SqlParameter("@Gender", p.Gender),
                new SqlParameter("@Rent", p.Rent),
                new SqlParameter("@Deposit", p.Deposit),
                new SqlParameter("@Distance", p.Distance ?? ""),
                new SqlParameter("@NearbyCollege", p.NearbyCollege ?? ""),
                new SqlParameter("@Description", p.Description ?? ""),
                new SqlParameter("@ImageClass", string.IsNullOrEmpty(p.ImageClass) ? "r1" : p.ImageClass),
                new SqlParameter("@Facilities", p.Facilities != null ? string.Join(", ", p.Facilities) : ""),
                new SqlParameter("@GalleryImages", (object)p.GalleryImages ?? DBNull.Value)
            };

            int affected = ExecuteNonQuery(query, parameters);
            ReloadSampleData();
            return affected > 0;
        }

        public static bool DeleteProperty(int propertyId)
        {
            string query = "DELETE FROM dbo.Properties WHERE PropertyId = @PropertyId";
            int affected = ExecuteNonQuery(query, new SqlParameter("@PropertyId", propertyId));
            ReloadSampleData();
            return affected > 0;
        }

        public static bool SetPropertyVerified(int propertyId, bool isVerified)
        {
            string query = "UPDATE dbo.Properties SET IsVerified = @IsVerified WHERE PropertyId = @PropertyId";
            int affected = ExecuteNonQuery(query, new SqlParameter("@IsVerified", isVerified), new SqlParameter("@PropertyId", propertyId));
            ReloadSampleData();
            return affected > 0;
        }

        public static bool SetPropertyActive(int propertyId, bool isActive)
        {
            string query = "UPDATE dbo.Properties SET IsActive = @IsActive WHERE PropertyId = @PropertyId";
            int affected = ExecuteNonQuery(query, new SqlParameter("@IsActive", isActive), new SqlParameter("@PropertyId", propertyId));
            ReloadSampleData();
            return affected > 0;
        }

        private static Property MapProperty(DataRow row)
        {
            string facStr = row["Facilities"] == DBNull.Value ? "" : row["Facilities"].ToString();
            List<string> facilities = facStr.Split(new[] { ',', ';' }, StringSplitOptions.RemoveEmptyEntries)
                                           .Select(f => f.Trim()).ToList();

            return new Property
            {
                Id = Convert.ToInt32(row["PropertyId"]),
                Name = row["Name"].ToString(),
                City = row["City"].ToString(),
                Area = row["Area"] == DBNull.Value ? "" : row["Area"].ToString(),
                Address = row["Address"] == DBNull.Value ? "" : row["Address"].ToString(),
                Type = row["Type"].ToString(),
                Gender = row["Gender"].ToString(),
                Rent = Convert.ToDecimal(row["Rent"]),
                Deposit = Convert.ToDecimal(row["Deposit"]),
                Distance = row["Distance"] == DBNull.Value ? "" : row["Distance"].ToString(),
                NearbyCollege = row["NearbyCollege"] == DBNull.Value ? "" : row["NearbyCollege"].ToString(),
                Rating = Convert.ToDouble(row["Rating"]),
                ReviewCount = Convert.ToInt32(row["ReviewCount"]),
                IsVerified = Convert.ToBoolean(row["IsVerified"]),
                IsActive = Convert.ToBoolean(row["IsActive"]),
                OwnerName = row["OwnerName"].ToString(),
                Description = row["Description"] == DBNull.Value ? "" : row["Description"].ToString(),
                ImageClass = row["ImageClass"] == DBNull.Value ? "r1" : row["ImageClass"].ToString(),
                GalleryImages = row.Table.Columns.Contains("GalleryImages") && row["GalleryImages"] != DBNull.Value ? row["GalleryImages"].ToString() : null,
                Facilities = facilities
            };
        }

        // =====================================================================
        // ROOM DATA ACCESS METHODS
        // =====================================================================

        public static List<Room> GetAllRooms()
        {
            string query = "SELECT * FROM dbo.Rooms ORDER BY PropertyId, RoomNumber";
            DataTable dt = ExecuteDataTable(query);
            List<Room> list = new List<Room>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(MapRoom(row));
            }
            return list;
        }

        public static List<Room> GetRoomsByProperty(int propertyId)
        {
            string query = "SELECT * FROM dbo.Rooms WHERE PropertyId = @PropertyId ORDER BY RoomNumber";
            DataTable dt = ExecuteDataTable(query, new SqlParameter("@PropertyId", propertyId));
            List<Room> list = new List<Room>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(MapRoom(row));
            }
            return list;
        }

        public static Room GetRoomById(int roomId)
        {
            string query = "SELECT * FROM dbo.Rooms WHERE RoomId = @RoomId";
            DataTable dt = ExecuteDataTable(query, new SqlParameter("@RoomId", roomId));
            if (dt.Rows.Count > 0)
            {
                return MapRoom(dt.Rows[0]);
            }
            return null;
        }

        public static int AddRoom(Room r)
        {
            string query = @"INSERT INTO dbo.Rooms (PropertyId, PropertyName, RoomNumber, Type, Capacity, Occupied, Rent, Status)
                             VALUES (@PropertyId, @PropertyName, @RoomNumber, @Type, @Capacity, @Occupied, @Rent, @Status);
                             SELECT SCOPE_IDENTITY();";
            SqlParameter[] parameters = {
                new SqlParameter("@PropertyId", r.PropertyId),
                new SqlParameter("@PropertyName", r.PropertyName),
                new SqlParameter("@RoomNumber", r.Number),
                new SqlParameter("@Type", r.Type),
                new SqlParameter("@Capacity", r.Capacity),
                new SqlParameter("@Occupied", r.Occupied),
                new SqlParameter("@Rent", r.Rent),
                new SqlParameter("@Status", r.Status)
            };

            object result = ExecuteScalar(query, parameters);
            int newId = Convert.ToInt32(result);
            ReloadSampleData();
            return newId;
        }

        public static bool UpdateRoom(Room r)
        {
            string query = @"UPDATE dbo.Rooms 
                             SET RoomNumber = @RoomNumber, Type = @Type, Capacity = @Capacity, Occupied = @Occupied, Rent = @Rent, Status = @Status
                             WHERE RoomId = @RoomId";
            SqlParameter[] parameters = {
                new SqlParameter("@RoomId", r.Id),
                new SqlParameter("@RoomNumber", r.Number),
                new SqlParameter("@Type", r.Type),
                new SqlParameter("@Capacity", r.Capacity),
                new SqlParameter("@Occupied", r.Occupied),
                new SqlParameter("@Rent", r.Rent),
                new SqlParameter("@Status", r.Status)
            };

            int affected = ExecuteNonQuery(query, parameters);
            ReloadSampleData();
            return affected > 0;
        }

        public static bool DeleteRoom(int roomId)
        {
            string query = "DELETE FROM dbo.Rooms WHERE RoomId = @RoomId";
            int affected = ExecuteNonQuery(query, new SqlParameter("@RoomId", roomId));
            ReloadSampleData();
            return affected > 0;
        }

        private static Room MapRoom(DataRow row)
        {
            return new Room
            {
                Id = Convert.ToInt32(row["RoomId"]),
                PropertyId = Convert.ToInt32(row["PropertyId"]),
                PropertyName = row["PropertyName"].ToString(),
                Number = row["RoomNumber"].ToString(),
                Type = row["Type"].ToString(),
                Capacity = Convert.ToInt32(row["Capacity"]),
                Occupied = Convert.ToInt32(row["Occupied"]),
                Rent = Convert.ToDecimal(row["Rent"]),
                Status = row["Status"].ToString()
            };
        }

        // =====================================================================
        // BOOKING DATA ACCESS METHODS
        // =====================================================================

        public static List<Booking> GetAllBookings()
        {
            string query = "SELECT * FROM dbo.Bookings ORDER BY BookingId DESC";
            DataTable dt = ExecuteDataTable(query);
            List<Booking> list = new List<Booking>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(MapBooking(row));
            }
            return list;
        }

        public static List<Booking> GetBookingsByOwner(string ownerName)
        {
            string query = "SELECT * FROM dbo.Bookings WHERE OwnerName = @OwnerName ORDER BY BookingId DESC";
            DataTable dt = ExecuteDataTable(query, new SqlParameter("@OwnerName", (object)ownerName ?? DBNull.Value));
            List<Booking> list = new List<Booking>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(MapBooking(row));
            }
            return list;
        }

        public static List<Booking> GetBookingsByStudent(string studentName)
        {
            string query = "SELECT * FROM dbo.Bookings WHERE StudentName = @StudentName ORDER BY BookingId DESC";
            DataTable dt = ExecuteDataTable(query, new SqlParameter("@StudentName", (object)studentName ?? DBNull.Value));
            List<Booking> list = new List<Booking>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(MapBooking(row));
            }
            return list;
        }

        public static Booking GetBookingById(int id)
        {
            string query = "SELECT * FROM dbo.Bookings WHERE BookingId = @BookingId";
            DataTable dt = ExecuteDataTable(query, new SqlParameter("@BookingId", id));
            if (dt.Rows.Count > 0)
            {
                return MapBooking(dt.Rows[0]);
            }
            return null;
        }

        public static int CreateBooking(Booking b)
        {
            string query = @"INSERT INTO dbo.Bookings (Code, StudentName, StudentEmail, StudentPhone, StudentCollege, StudentCourse, PropertyName, OwnerName, RoomType, Rent, RequestDate, MoveInDate, Status, Message, Guardian, Duration)
                             VALUES (@Code, @StudentName, @StudentEmail, @StudentPhone, @StudentCollege, @StudentCourse, @PropertyName, @OwnerName, @RoomType, @Rent, @RequestDate, @MoveInDate, @Status, @Message, @Guardian, @Duration);
                             SELECT SCOPE_IDENTITY();";
            SqlParameter[] parameters = {
                new SqlParameter("@Code", b.Code),
                new SqlParameter("@StudentName", b.StudentName),
                new SqlParameter("@StudentEmail", b.StudentEmail ?? ""),
                new SqlParameter("@StudentPhone", b.StudentPhone ?? ""),
                new SqlParameter("@StudentCollege", b.StudentCollege ?? ""),
                new SqlParameter("@StudentCourse", b.StudentCourse ?? ""),
                new SqlParameter("@PropertyName", b.PropertyName),
                new SqlParameter("@OwnerName", b.OwnerName),
                new SqlParameter("@RoomType", b.RoomType),
                new SqlParameter("@Rent", b.Rent),
                new SqlParameter("@RequestDate", b.RequestDate == DateTime.MinValue ? DateTime.Now : b.RequestDate),
                new SqlParameter("@MoveInDate", b.MoveInDate == DateTime.MinValue ? DateTime.Now.AddDays(7) : b.MoveInDate),
                new SqlParameter("@Status", string.IsNullOrEmpty(b.Status) ? "Pending" : b.Status),
                new SqlParameter("@Message", b.Message ?? ""),
                new SqlParameter("@Guardian", b.Guardian ?? ""),
                new SqlParameter("@Duration", b.Duration ?? "11 months")
            };

            object result = ExecuteScalar(query, parameters);
            int newId = Convert.ToInt32(result);
            ReloadSampleData();
            return newId;
        }

        public static bool UpdateBookingStatus(int bookingId, string status)
        {
            string query = "UPDATE dbo.Bookings SET Status = @Status WHERE BookingId = @BookingId";
            int affected = ExecuteNonQuery(query, new SqlParameter("@Status", status), new SqlParameter("@BookingId", bookingId));
            ReloadSampleData();
            return affected > 0;
        }

        private static Booking MapBooking(DataRow row)
        {
            return new Booking
            {
                Id = Convert.ToInt32(row["BookingId"]),
                Code = row["Code"].ToString(),
                StudentName = row["StudentName"].ToString(),
                StudentEmail = row["StudentEmail"] == DBNull.Value ? "" : row["StudentEmail"].ToString(),
                StudentPhone = row["StudentPhone"] == DBNull.Value ? "" : row["StudentPhone"].ToString(),
                StudentCollege = row["StudentCollege"] == DBNull.Value ? "" : row["StudentCollege"].ToString(),
                StudentCourse = row["StudentCourse"] == DBNull.Value ? "" : row["StudentCourse"].ToString(),
                PropertyName = row["PropertyName"].ToString(),
                OwnerName = row["OwnerName"].ToString(),
                RoomType = row["RoomType"].ToString(),
                Rent = Convert.ToDecimal(row["Rent"]),
                RequestDate = Convert.ToDateTime(row["RequestDate"]),
                MoveInDate = Convert.ToDateTime(row["MoveInDate"]),
                Status = row["Status"].ToString(),
                Message = row["Message"] == DBNull.Value ? "" : row["Message"].ToString(),
                Guardian = row["Guardian"] == DBNull.Value ? "" : row["Guardian"].ToString(),
                Duration = row["Duration"] == DBNull.Value ? "" : row["Duration"].ToString()
            };
        }

        // =====================================================================
        // REVIEW DATA ACCESS METHODS
        // =====================================================================

        public static List<Review> GetAllReviews()
        {
            string query = "SELECT * FROM dbo.Reviews ORDER BY ReviewId DESC";
            DataTable dt = ExecuteDataTable(query);
            List<Review> list = new List<Review>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(MapReview(row));
            }
            return list;
        }

        public static List<Review> GetReviewsByProperty(string propertyName)
        {
            string query = "SELECT * FROM dbo.Reviews WHERE PropertyName = @PropertyName ORDER BY ReviewId DESC";
            DataTable dt = ExecuteDataTable(query, new SqlParameter("@PropertyName", (object)propertyName ?? DBNull.Value));
            List<Review> list = new List<Review>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(MapReview(row));
            }
            return list;
        }

        public static int AddReview(Review r)
        {
            string query = @"INSERT INTO dbo.Reviews (PropertyName, StudentName, College, Rating, Date, Comment, OwnerReply)
                             VALUES (@PropertyName, @StudentName, @College, @Rating, @Date, @Comment, @OwnerReply);
                             SELECT SCOPE_IDENTITY();";
            SqlParameter[] parameters = {
                new SqlParameter("@PropertyName", r.PropertyName),
                new SqlParameter("@StudentName", r.StudentName),
                new SqlParameter("@College", r.College ?? ""),
                new SqlParameter("@Rating", r.Rating),
                new SqlParameter("@Date", r.Date == DateTime.MinValue ? DateTime.Now : r.Date),
                new SqlParameter("@Comment", r.Comment),
                new SqlParameter("@OwnerReply", (object)r.OwnerReply ?? DBNull.Value)
            };

            object result = ExecuteScalar(query, parameters);
            int newId = Convert.ToInt32(result);
            ReloadSampleData();
            return newId;
        }

        public static bool UpdateReviewReply(int reviewId, string reply)
        {
            string query = "UPDATE dbo.Reviews SET OwnerReply = @OwnerReply WHERE ReviewId = @ReviewId";
            int affected = ExecuteNonQuery(query, new SqlParameter("@OwnerReply", (object)reply ?? DBNull.Value), new SqlParameter("@ReviewId", reviewId));
            ReloadSampleData();
            return affected > 0;
        }

        public static bool DeleteReview(int reviewId)
        {
            string query = "DELETE FROM dbo.Reviews WHERE ReviewId = @ReviewId";
            int affected = ExecuteNonQuery(query, new SqlParameter("@ReviewId", reviewId));
            ReloadSampleData();
            return affected > 0;
        }

        private static Review MapReview(DataRow row)
        {
            return new Review
            {
                Id = Convert.ToInt32(row["ReviewId"]),
                PropertyName = row["PropertyName"].ToString(),
                StudentName = row["StudentName"].ToString(),
                College = row["College"] == DBNull.Value ? "" : row["College"].ToString(),
                Rating = Convert.ToInt32(row["Rating"]),
                Date = Convert.ToDateTime(row["Date"]),
                Comment = row["Comment"].ToString(),
                OwnerReply = row["OwnerReply"] == DBNull.Value ? null : row["OwnerReply"].ToString()
            };
        }

        // =====================================================================
        // SAVED PROPERTIES (FAVORITES) DATA ACCESS METHODS
        // =====================================================================

        public static List<int> GetSavedPropertyIds(string studentEmail)
        {
            string query = "SELECT PropertyId FROM dbo.SavedProperties WHERE StudentEmail = @StudentEmail";
            DataTable dt = ExecuteDataTable(query, new SqlParameter("@StudentEmail", studentEmail));
            List<int> ids = new List<int>();
            foreach (DataRow row in dt.Rows)
            {
                ids.Add(Convert.ToInt32(row["PropertyId"]));
            }
            return ids;
        }

        public static bool SaveProperty(string studentEmail, int propertyId)
        {
            string query = @"IF NOT EXISTS (SELECT 1 FROM dbo.SavedProperties WHERE StudentEmail = @StudentEmail AND PropertyId = @PropertyId)
                             BEGIN
                                 INSERT INTO dbo.SavedProperties (StudentEmail, PropertyId, SavedOn)
                                 VALUES (@StudentEmail, @PropertyId, GETDATE())
                             END";
            int affected = ExecuteNonQuery(query, new SqlParameter("@StudentEmail", studentEmail), new SqlParameter("@PropertyId", propertyId));
            return affected > 0;
        }

        public static bool RemoveSavedProperty(string studentEmail, int propertyId)
        {
            string query = "DELETE FROM dbo.SavedProperties WHERE StudentEmail = @StudentEmail AND PropertyId = @PropertyId";
            int affected = ExecuteNonQuery(query, new SqlParameter("@StudentEmail", studentEmail), new SqlParameter("@PropertyId", propertyId));
            return affected > 0;
        }

        // =====================================================================
        // NOTIFICATIONS DATA ACCESS METHODS
        // =====================================================================

        public static List<NotificationItem> GetNotifications(string audience, string userEmail = null)
        {
            string query = string.IsNullOrEmpty(userEmail)
                ? "SELECT * FROM dbo.Notifications WHERE Audience = @Audience ORDER BY NotificationId DESC"
                : "SELECT * FROM dbo.Notifications WHERE Audience = @Audience AND (UserEmail = @UserEmail OR UserEmail IS NULL) ORDER BY NotificationId DESC";
            
            SqlParameter[] parameters = string.IsNullOrEmpty(userEmail)
                ? new[] { new SqlParameter("@Audience", audience) }
                : new[] { new SqlParameter("@Audience", audience), new SqlParameter("@UserEmail", userEmail) };

            DataTable dt = ExecuteDataTable(query, parameters);
            List<NotificationItem> list = new List<NotificationItem>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new NotificationItem
                {
                    Id = Convert.ToInt32(row["NotificationId"]),
                    Audience = row["Audience"].ToString(),
                    Title = row["Title"].ToString(),
                    Message = row["Message"].ToString(),
                    TimeAgo = row["TimeAgo"] == DBNull.Value ? "" : row["TimeAgo"].ToString(),
                    IsRead = Convert.ToBoolean(row["IsRead"])
                });
            }
            return list;
        }

        public static bool MarkAllNotificationsRead(string audience, string userEmail = null)
        {
            string query = string.IsNullOrEmpty(userEmail)
                ? "UPDATE dbo.Notifications SET IsRead = 1 WHERE Audience = @Audience"
                : "UPDATE dbo.Notifications SET IsRead = 1 WHERE Audience = @Audience AND (UserEmail = @UserEmail OR UserEmail IS NULL)";
            
            SqlParameter[] parameters = string.IsNullOrEmpty(userEmail)
                ? new[] { new SqlParameter("@Audience", audience) }
                : new[] { new SqlParameter("@Audience", audience), new SqlParameter("@UserEmail", userEmail) };

            int affected = ExecuteNonQuery(query, parameters);
            ReloadSampleData();
            return affected > 0;
        }

        // =====================================================================
        // SYNC SAMPLE DATA WITH SQL SERVER DATABASE
        // =====================================================================

        /// <summary>
        /// Keeps SampleData static collections synced with Database1.mdf.
        /// Called automatically after database mutations.
        /// </summary>
        public static void ReloadSampleData()
        {
            try
            {
                var props = GetAllProperties();
                if (props != null && props.Count > 0) SampleData.Properties = props;

                var rooms = GetAllRooms();
                if (rooms != null && rooms.Count > 0) SampleData.Rooms = rooms;

                var users = GetUsersByRole(null);
                if (users != null && users.Count > 0) SampleData.Users = users;

                var bookings = GetAllBookings();
                if (bookings != null && bookings.Count > 0) SampleData.Bookings = bookings;

                var reviews = GetAllReviews();
                if (reviews != null && reviews.Count > 0) SampleData.Reviews = reviews;

                var studentNotifs = GetNotifications("Student");
                if (studentNotifs != null)
                {
                    var ownerNotifs = GetNotifications("Owner");
                    if (ownerNotifs != null) studentNotifs.AddRange(ownerNotifs);
                    var adminNotifs = GetNotifications("Admin");
                    if (adminNotifs != null) studentNotifs.AddRange(adminNotifs);

                    if (studentNotifs.Count > 0) SampleData.Notifications = studentNotifs;
                }
            }
            catch
            {
                // In case database is temporarily busy during build/test, keep existing in-memory data
            }
        }
    }
}
