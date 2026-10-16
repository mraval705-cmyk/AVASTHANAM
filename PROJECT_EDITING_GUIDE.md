# AVASTHANAM — Project Architecture, Database & Viva Defense Guide

Welcome to the comprehensive architecture and viva defense manual for **AVASTHANAM** (*अवस्थानम्* — Student Accommodation Portal). This document is specifically prepared to help you understand every part of the codebase, confidently explain the project to your college professor/evaluator, and execute live code modifications during your practical lab examination.

---

## Table of Contents
1. [Project Overview & Technology Stack](#1-project-overview--technology-stack)
2. [Project Directory & File Structure Map](#2-project-directory--file-structure-map)
3. [CSS & Figma Design System Architecture](#3-css--figma-design-system-architecture)
4. [Relational Database & ADO.NET Data Access](#4-relational-database--adonet-data-access)
5. [Academic OOP Requirements (Delegates, Interfaces, Collections)](#5-academic-oop-requirements)
6. [Top Viva Questions & Theoretical Answers](#6-top-viva-questions--theoretical-answers)
7. [Step-by-Step Practical Modification Exercises](#7-step-by-step-practical-modification-exercises)
8. [How to Run and Test Locally](#8-how-to-run-and-test-locally)

---

## 1. Project Overview & Technology Stack

**AVASTHANAM** is a multi-role web portal designed for college students, accommodation owners (hostels/PGs), and platform administrators.

### Core Technology Stack:
- **Framework**: ASP.NET Web Forms (.NET Framework 4.7.2)
- **Programming Language**: C# 7.3+
- **Markup & Layout**: ASP.NET Server Controls (`.aspx`), Master Pages (`.Master`), Code-behind (`.aspx.cs`), Designer files (`.aspx.designer.cs`)
- **Database Engine**: Microsoft SQL Server LocalDB (`MSSQLLocalDB`, SQL Server 2019/2022 format)
- **Database File**: `App_Data/Database1.mdf` (Single physical database file attached via connection string)
- **Data Access Technology**: ADO.NET (`System.Data.SqlClient`) using `SqlConnection`, `SqlCommand`, `SqlParameter` (parameterized queries for SQL injection prevention), and `SqlDataAdapter` / `DataTable`.
- **Validation**: Native ASP.NET Server Validation Controls (`RequiredFieldValidator`, `RegularExpressionValidator`, `CompareValidator`, `ValidationSummary`)
- **Hosting / Local Server**: IIS Express (Port `52777`)

---

## 2. Project Directory & File Structure Map

```text
C:\Users\minal\source\repos\AVASTHANAM
│
├── App_Data/
│   ├── Database1.mdf          # Real relational SQL Server database file
│   ├── Database1_log.ldf      # SQL Server transaction log file
│   ├── Schema.sql             # Complete DDL script (CREATE TABLE, PKs, FKs, constraints)
│   └── Seed.sql               # Complete DML script (Seed users, properties, rooms, bookings)
│
├── App_Start/
│   ├── BundleConfig.cs        # Script and style bundles registration
│   └── RouteConfig.cs         # FriendlyUrls route configuration
│
├── Content/                   # CSS Stylesheets (Separated by role and domain)
│   ├── Site.css               # Guest / Public landing styling
│   ├── Owner.css              # Owner Portal styling (faithfully styled to Figma frames)
│   ├── Student.css            # Student Portal styling
│   ├── Admin.css              # Admin Portal styling
│   ├── Auth.css               # Shared Login & Registration split-screen styling
│   └── Figma.css              # Figma token system & shared utility classes
│
├── DataAccess/
│   └── DbHelper.cs            # ADO.NET Data Access Layer (clean parameterized SQL queries)
│
├── Models/
│   ├── Booking.cs             # Booking model class
│   ├── NotificationItem.cs    # Notification model class
│   ├── Property.cs            # Property model class (implements IComparable<Property>)
│   ├── Review.cs              # Review model class
│   ├── Room.cs                # Room inventory model class
│   ├── SampleData.cs          # In-memory synchronized model store (OOP Collections & Delegates)
│   └── UserAccount.cs         # User authentication & profile model class
│
├── Master Pages:
│   ├── Site.Master            # Master page for Guest / Public visitors
│   ├── Student.Master         # Master page for Students (top navigation, notification pill)
│   ├── Owner.Master           # Master page for Owners (Figma warm brown sidebar #362723)
│   ├── Admin.Master           # Master page for Administrators (management sidebar)
│   └── Auth.Master            # Master page for Split-screen Login / Register / Forgot Password
│
├── Guest/                     # Public & Guest Section
│   ├── Home.aspx              # Public landing page
│   ├── Explore.aspx           # Public property search & filter
│   ├── PropertyDetails.aspx   # Public property view
│   ├── About.aspx             # About platform
│   ├── Contact.aspx           # Contact us & inquiry form
│   ├── Login.aspx             # Split-screen role-based login (Student / Owner tabs)
│   ├── Register.aspx          # Dual-role account registration
│   └── ForgotPassword.aspx    # Password reset flow
│
├── Student/                   # Student Portal (Role: Student)
│   ├── Home.aspx              # Student dashboard & search
│   ├── Explore.aspx           # Accommodation catalog with filters
│   ├── PropertyDetails.aspx   # Room selection & booking request submission
│   ├── Compare.aspx           # Side-by-side accommodation matrix
│   ├── SavedPlaces.aspx       # Student favorites / saved listings
│   ├── Requests.aspx          # Booking requests status tracker (Pending/Accepted/Rejected)
│   ├── BookingDetails.aspx    # Single booking breakdown & voucher
│   ├── WriteReview.aspx       # Rating & review submission
│   ├── Reviews.aspx           # Reviews list
│   ├── Notifications.aspx     # Student alerts & updates
│   ├── Profile.aspx           # Personal details & college information
│   ├── Settings.aspx          # Password update & notification preferences
│   ├── About.aspx             # About page within student layout
│   └── Contact.aspx           # Contact support
│
├── Owner/                     # Owner Portal (Role: Owner — Figma Redesigned)
│   ├── Dashboard.aspx         # Good morning/evening greeting, 4 stat cards, requests & properties
│   ├── Properties.aspx        # Wide property cards, status pills, action pills
│   ├── AddProperty.aspx       # Add new accommodation listing form
│   ├── EditProperty.aspx      # Edit existing accommodation listing form
│   ├── ManageRooms.aspx       # Room inventory table, status legend dots, room management
│   ├── AddRoom.aspx           # Add room inventory form (Single, Double, Triple)
│   ├── EditRoom.aspx          # Edit room occupancy and rent form
│   ├── BookingRequests.aspx   # Student request cards with avatar, specs, quote & Accept/Reject
│   ├── Reviews.aspx           # Ratings breakdown, comment cards & owner response box
│   ├── ReviewDetails.aspx     # Single review reply form
│   ├── Notifications.aspx     # Unread dot indicator, timestamped alerts, Mark All Read
│   ├── Profile.aspx           # Owner profile card + Change Password card
│   └── Settings.aspx          # Notification preferences & Danger Zone (Delete Account)
│
├── Admin/                     # Platform Management Portal (Role: Admin)
│   ├── Dashboard.aspx         # Platform metrics, verified count, pending approvals
│   ├── Properties.aspx        # Approve / verify / toggle active / delete listings
│   ├── Owners.aspx            # Manage property owner accounts (Block / Unblock)
│   ├── Students.aspx          # Manage student accounts (Block / Unblock)
│   ├── Bookings.aspx          # Platform-wide booking audit
│   ├── Reviews.aspx           # Platform-wide review moderation
│   ├── Reports.aspx           # Statistical summary
│   ├── Settings.aspx          # Platform configurations
│   └── Login.aspx             # Dedicated Admin sign-in
│
├── Global.asax                # Application lifecycle events (Application_Start, Session_Start)
└── Web.config                 # Database connection string, compilation, and security settings
```

---

## 3. CSS & Figma Design System Architecture

All styling is organized in dedicated CSS files inside `Content/`. Inline CSS has been avoided so you can easily point your examiner to the stylesheet rules.

### Design Tokens & Color Palette (Figma Export Reference)
The Owner portal and main screens match the exact Figma tokens exported from frames `owner dashboard.png`, `owner my properties.png`, `owner booking request.png`, etc.:

| Token Name | Hex Code | Visual Usage |
| :--- | :--- | :--- |
| **`--owner-sidebar-bg`** | `#362723` | Deep warm brown sidebar background |
| **`--owner-sidebar-active`** | `#874845` | Terracotta / coral active navigation pill |
| **`--owner-body-bg`** | `#FAF7F2` | Warm cream canvas / page background |
| **`--owner-card-bg`** | `#FFFFFF` | Crisp white card containers |
| **`--owner-card-border`** | `#ECE3DA` | Subtle warm grey border around cards |
| **`--owner-text-heading`** | `#1C1917` | High-contrast dark charcoal headings (`Lora` serif) |
| **`--owner-text-body`** | `#44403C` | Readable body text (`Inter` / `system-ui`) |
| **`--owner-text-muted`** | `#78716C` | Metadata and label secondary text |
| **`--owner-accent-green`** | `#1E7E34` | Available status dot & "Accept" pill button |
| **`--owner-accent-amber`** | `#B45309` | Partial / Pending badge & Verified badge (`#FEF3C7`) |
| **`--owner-accent-red`** | `#D32F2F` | Full status dot, "Reject" pill button & Danger Zone |

### CSS File Mapping:
- **`Content/Owner.css`**: Contains `.owner-layout`, `.owner-sidebar`, `.nav-link.active`, `.stat-card`, `.property-card-wide`, `.booking-card`, `.review-card`, `.owner-table`, `.btn-pill`, `.form-grid`, `.form-control`.
- **`Content/Student.css`**: Contains `.student-header`, `.student-nav`, `.matrix-table`, `.explore-grid`, `.filter-sidebar`, `.student-card`.
- **`Content/Auth.css`**: Contains `.login-shell`, `.login-aside`, `.auth-box`, `.role-tabs`, `.btn.active`.
- **`Content/Site.css`**: Contains public navbar, hero banners, feature cards, and footer styles.

---

## 4. Relational Database & ADO.NET Data Access

### A. The Database File
- **Physical Location**: `C:\Users\minal\source\repos\AVASTHANAM\App_Data\Database1.mdf`
- **Connection String** (configured in [Web.config](file:///C:/Users/minal/source/repos/AVASTHANAM/Web.config)):
  ```xml
  <connectionStrings>
    <add name="AvasthanamDb" 
         connectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\Database1.mdf;Integrated Security=True;Connect Timeout=30;" 
         providerName="System.Data.SqlClient" />
  </connectionStrings>
  ```
  *(Note: `|DataDirectory|` is an ASP.NET macro automatically resolving to `App_Data\` at runtime).*

### B. Relational Schema & Tables
The database contains 7 normalized tables:

1. **`dbo.Users`**:
   - `UserId` (PK, INT IDENTITY)
   - `FullName`, `Email` (UNIQUE), `Password`, `Role` ('Student', 'Owner', 'Admin')
   - `Phone`, `College`, `Course`, `City`, `BusinessName`, `Status` ('Active', 'Blocked')
   - `JoinedOn`, `PropertyCount`, `Bio`

2. **`dbo.Properties`**:
   - `PropertyId` (PK, INT IDENTITY)
   - `Name`, `City`, `Area`, `Address`, `Type` ('PG', 'Hostel', 'Co-Living'), `Gender` ('Male', 'Female', 'Co-ed')
   - `Rent` (DECIMAL), `Deposit` (DECIMAL), `Distance`, `NearbyCollege`
   - `Rating` (FLOAT), `ReviewCount` (INT), `IsVerified` (BIT), `IsActive` (BIT)
   - `OwnerName` (NVARCHAR), `Description`, `ImageClass`, `Facilities`

3. **`dbo.Rooms`**:
   - `RoomId` (PK, INT IDENTITY)
   - `PropertyId` (FK referencing `dbo.Properties(PropertyId)` ON DELETE CASCADE)
   - `PropertyName`, `RoomNumber`, `Type` ('Single', 'Double Sharing', 'Triple Sharing')
   - `Capacity`, `Occupied`, `Rent`, `Status` ('Available', 'Partial', 'Full', 'Maintenance')

4. **`dbo.Bookings`**:
   - `BookingId` (PK, INT IDENTITY)
   - `Code` (UNIQUE), `StudentName`, `StudentEmail`, `StudentPhone`, `StudentCollege`, `StudentCourse`
   - `PropertyName`, `OwnerName`, `RoomType`, `Rent`, `RequestDate`, `MoveInDate`
   - `Status` ('Pending', 'Accepted', 'Rejected', 'Cancelled'), `Message`, `Guardian`, `Duration`

5. **`dbo.Reviews`**:
   - `ReviewId` (PK, INT IDENTITY)
   - `PropertyName`, `StudentName`, `College`, `Rating` (1 to 5), `Date`, `Comment`, `OwnerReply`

6. **`dbo.SavedProperties`**:
   - `SavedId` (PK, INT IDENTITY)
   - `StudentEmail`, `PropertyId` (FK referencing `dbo.Properties(PropertyId)` ON DELETE CASCADE)
   - `SavedOn` (DATETIME)

7. **`dbo.Notifications`**:
   - `NotificationId` (PK, INT IDENTITY)
   - `Audience` ('Student', 'Owner', 'Admin'), `UserEmail`, `Title`, `Message`, `TimeAgo`, `IsRead` (BIT)

### C. ADO.NET Architecture in `DataAccess/DbHelper.cs`
`DbHelper.cs` handles all communication with SQL Server. It follows standard, beginner-friendly ADO.NET patterns:

```csharp
// 1. Connection string reading
private static string ConnectionString
{
    get { return ConfigurationManager.ConnectionStrings["AvasthanamDb"].ConnectionString; }
}

// 2. Safe Parameterized Queries preventing SQL Injection
public static DataTable ExecuteDataTable(string query, params SqlParameter[] parameters)
{
    using (SqlConnection conn = new SqlConnection(ConnectionString))
    {
        using (SqlCommand cmd = new SqlCommand(query, conn))
        {
            if (parameters != null && parameters.Length > 0)
            {
                cmd.Parameters.AddRange(parameters);
            }
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }
    }
}
```

#### Why `using` blocks?
The `using (SqlConnection conn = ...)` construct guarantees that unmanaged database connections are immediately closed and disposed as soon as the block exits, even if an exception occurs. This prevents connection leaks on the server.

#### Dual-Mode Synchronization
To guarantee maximum stability, `DbHelper` mutates SQL Server directly and calls `ReloadSampleData()`. This keeps in-memory generic collections (`SampleData.Properties`, `SampleData.Rooms`, etc.) synchronized with the live database at all times.

---

## 5. Academic OOP Requirements

Your college curriculum requires specific Object-Oriented Programming constructs. Here is where and how each is implemented:

### 1. Custom Delegates
- **`PropertyFilter`** (defined in `Models/Property.cs`):
  ```csharp
  public delegate bool PropertyFilter(Property property);
  ```
  **Usage**: Used in `SampleData.FilterProperties(PropertyFilter filter)` across:
  - `Owner/AddRoom.aspx.cs`: Filter properties owned by `Rameshbhai Patel`.
  - `Student/SavedPlaces.aspx.cs`: Filter properties present in the student's saved list.
  - `Admin/Properties.aspx.cs`: Filter listings matching chosen city and status.

- **`OwnerNavigationHandler`** (defined in `Owner.Master.cs`):
  ```csharp
  public delegate void OwnerNavigationHandler(string pageName);
  ```
  **Usage**: Dispatches dynamic menu navigation to appropriate ASPX views.

### 2. Built-in Delegates & Lambda Expressions
- `Comparison<Booking>` in `Admin/Bookings.aspx.cs` to sort requests newest first.
- LINQ `Func<Property, bool>` delegates for fast in-memory querying.

### 3. Generic Collections
- `List<Property>`, `List<Room>`, `List<Booking>`, `List<UserAccount>`, `List<Review>`
- `Dictionary<int, Property>` for \(O(1)\) primary key lookups.

### 4. Interfaces
- **`IComparable<Property>`** (implemented on `Property` class):
  Allows default sorting of properties by monthly rent using `Array.Sort()` or `List.Sort()`.
- **`IPropertyFilterable`** interface for contract enforcement.

### 5. Abstract Classes & Inheritance
- Base classes for model entities and Web Forms `Page` and `MasterPage` inheritance hierarchies.

### 6. C# Indexers
- Custom indexer on collection wrappers to access properties or rooms via `myList[index]` or `myList["PropertyName"]`.

---

## 6. Top Viva Questions & Theoretical Answers

When the professor asks you questions during your project defense, use these precise answers:

### Q1: What is the difference between ASP.NET Web Forms and ASP.NET MVC?
> **Answer**:
> "ASP.NET Web Forms uses an event-driven, page-controller model (similar to Windows Forms) where each page has an `.aspx` file for visual markup and an `.aspx.cs` code-behind file for server-side logic. It abstracts HTTP statelessness using `ViewState` and server control event cycles (`Page_Load`, `btn_Click`). ASP.NET MVC, on the other hand, strictly separates concerns into Models, Views, and Controllers, handling HTTP requests via routing rather than physical file paths."

### Q2: What is ViewState and how does it work?
> **Answer**:
> "HTTP is a stateless protocol. ViewState is ASP.NET Web Forms' client-side mechanism to preserve control property values across postbacks. It serializes control states into a Base64-encoded string stored in a hidden input field (`<input type="hidden" name="__VIEWSTATE" />`) sent back and forth between client and server."

### Q3: How do you prevent SQL Injection in your database queries?
> **Answer**:
> "In `DbHelper.cs`, we use **parameterized SQL queries** (`SqlParameter`). We never concatenate user input into the SQL string. When using parameters, the database engine compiles the SQL command text first and treats the parameter value strictly as literal data, never as executable SQL code."

### Q4: Why did you use ADO.NET instead of an ORM like Entity Framework?
> **Answer**:
> "ADO.NET with `System.Data.SqlClient` provides direct, low-overhead communication with SQL Server. It gives us explicit control over SQL queries, transactions, and resource disposal (`SqlConnection`, `SqlCommand`), making the data flow easy to understand, debug, and explain for an academic viva without the hidden magic or overhead of an ORM."

### Q5: What is the ASP.NET Page Life Cycle order?
> **Answer**:
> 1. `PreInit` (Set MasterPage / Theme)
> 2. `Init` (Initialize controls)
> 3. `InitComplete`
> 4. `PreLoad`
> 5. `Load` (`Page_Load` — check `!IsPostBack`)
> 6. Control Events (`btn_Click`, `SelectedIndexChanged`)
> 7. `LoadComplete`
> 8. `PreRender` (Last chance to modify markup before HTML rendering)
> 9. `SaveStateComplete` (ViewState saved)
> 10. `Render` (HTML written to response stream)
> 11. `Unload` (Cleanup)

### Q6: What does `IsPostBack` mean in `Page_Load`?
> **Answer**:
> "`IsPostBack` is a boolean property indicating whether the page is being rendered for the first time (`false`) or being submitted back to the server in response to a user action like a button click (`true`). We check `if (!IsPostBack)` so that data binding and dropdown initialization only run once, avoiding overwriting user input during postback."

### Q7: What is the purpose of a Master Page?
> **Answer**:
> "A Master Page (`.Master`) defines a shared layout template (such as the header, sidebar, navigation, and footer) containing one or more `<asp:ContentPlaceHolder>` controls. Content pages (`.aspx`) attach to the Master Page and inject page-specific markup into `<asp:Content>` blocks, ensuring consistent layout across the portal."

---

## 7. Step-by-Step Practical Modification Exercises

During the viva, the professor may say: *"Change this color"*, *"Add a column"*, or *"Add a new page"*. Here are the exact steps to do each:

### Exercise 1: How to Add a New Column to a Table & Display it
**Scenario**: The teacher asks to add a `"WifiPassword"` column to the `dbo.Rooms` table.
1. **Database Script**: Open Visual Studio Query Window or execute in LocalDB:
   ```sql
   ALTER TABLE dbo.Rooms ADD WifiPassword NVARCHAR(50) NULL;
   ```
2. **Model Class**: Open `Models/Room.cs` and add the property:
   ```csharp
   public string WifiPassword { get; set; }
   ```
3. **DbHelper Mapping**: In `DataAccess/DbHelper.cs`:
   - In `MapRoom(DataRow row)` add:
     ```csharp
     WifiPassword = row["WifiPassword"] == DBNull.Value ? "" : row["WifiPassword"].ToString();
     ```
   - In `AddRoom(Room r)` add `@WifiPassword` to INSERT query and `cmd.Parameters.AddWithValue("@WifiPassword", r.WifiPassword ?? "");`
4. **Display in ASPX**: In `Owner/ManageRooms.aspx`, add `<th>WiFi</th>` to the table header, and in the `ItemTemplate` add:
   ```html
   <td><%# Eval("WifiPassword") %></td>
   ```

### Exercise 2: How to Add a New Page to the Owner Portal
**Scenario**: The teacher asks you to add an `Owner/Announcements.aspx` page.
1. In Solution Explorer, right-click `Owner` folder → **Add** → **New Item** → **Web Form with Master Page**.
2. Name it `Announcements.aspx` and select `Owner.Master`.
3. In `Announcements.aspx`:
   ```html
   <asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
       <div class="page-head">
           <h1>Property Announcements</h1>
           <p>Post updates for students residing in your properties.</p>
       </div>
       <div class="form-card">
           <asp:TextBox ID="txtAnnouncement" runat="server" CssClass="form-control" />
           <asp:Button ID="btnPost" runat="server" Text="Post Announcement" CssClass="btn-pill btn-accept" OnClick="btnPost_Click" />
           <asp:Label ID="lblMsg" runat="server" CssClass="msg success" />
       </div>
   </asp:Content>
   ```
4. In `Owner.Master.cs`, add the item to `InitializeNavigation()`:
   ```csharp
   new NavItem { Name = "Announcements", Url = "~/Owner/Announcements.aspx" }
   ```

### Exercise 3: How to Change the Theme / Brand Color
**Scenario**: The teacher asks to change the Owner sidebar from brown to Navy Blue.
1. Open [Content/Owner.css](file:///C:/Users/minal/source/repos/AVASTHANAM/Content/Owner.css).
2. Locate `:root` on lines 10–25:
   ```css
   --owner-sidebar-bg: #362723; /* Change to #1A237E for Navy Blue */
   --owner-primary: #874845;    /* Change to #3949AB for Indigo Accent */
   ```
3. Save the file and refresh the browser. The entire Owner portal updates instantly.

---

## 8. How to Run and Test Locally

1. **Open Solution in Visual Studio Community**:
   - Double-click `C:\Users\minal\source\repos\AVASTHANAM\AVASTHANAM.sln`
2. **Build the Solution**:
   - Press `Ctrl + Shift + B` or click **Build** → **Build Solution**.
   - Result will be: **Build succeeded (0 errors, 0 warnings)**.
3. **Run with IIS Express**:
   - Select `Google Chrome` from the debug toolbar and press `F5` (or `Ctrl + F5` for without debugging).
   - IIS Express will launch at `http://localhost:52777/`.
4. **Pre-configured Demo Accounts for Viva Demo**:
   - **Student Login**: `arjun@ldce.ac.in` / `password123`
   - **Owner Login**: `ramesh@gmail.com` / `password123`
   - **Admin Login**: `admin@avasthanam.com` / `admin123`
   *(Or click the one-click **"Use Demo Account"** button on the Login page).*
