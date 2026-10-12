# Avasthanam Web Forms – Editing Guide

## Project open karna

1. ZIP ko extract karein.
2. Visual Studio mein `AVASTHANAM.slnx` open karein.
3. Solution Explorer mein role-wise folders milenge: `Guest`, `Student`, `Owner`, `Admin`.
4. Run karne ke liye `Guest/Home.aspx` par right-click karke **Set as Start Page** karein.

## Kaunsa page kahaan hai

- Public home: `Guest/Home.aspx`
- Search: `Guest/Explore.aspx`
- Property details: `Guest/PropertyDetails.aspx`
- Login/Register: `Guest/Login.aspx`, `Guest/Register.aspx`
- Student dashboard: `Student/Home.aspx`
- Owner dashboard: `Owner/Dashboard.aspx`
- Admin login/dashboard: `Admin/Login.aspx`, `Admin/Dashboard.aspx`

## Text edit karna

Relevant `.aspx` file open karein, required text search karein aur HTML tags ke beech ka text change karein.

Example:

```html
<h1>Find a place that feels like home.</h1>
```

## Colours, fonts aur spacing edit karna

- Guest: `Content/Site.css`, `Content/Figma.css`, `Content/GuestPages.css`
- Login/Register: `Content/Auth.css`
- Student: `Content/Student.css`
- Owner: `Content/Owner.css`
- Admin: `Content/Admin.css`

CSS mein colour codes, jaise `#3d2a22`, `#8b4a47`, `#fff8f2`, search karke replace kiye ja sakte hain.

## Page connection dena

Normal navigation ke liye anchor link use hota hai:

```html
<a href="../Student/Home.aspx">Student Home</a>
<a href="../Owner/Dashboard.aspx">Owner Dashboard</a>
```

Same folder ke page ke liye:

```html
<a href="Profile.aspx">My Profile</a>
```

Figma prototype connections sirf design preview ke liye hote hain; exported Web Forms project mein connections ko `href`, JavaScript, ya C# events se separately implement karna hota hai.

## Current GUI interaction file

`Scripts/AvasthanamDemo.js` login role switching, demo navigation, confirmation messages aur non-database buttons handle karta hai.

## Database add karne ke baad

Actual login, registration, save, booking, approve/reject aur CRUD ke liye `.aspx.cs` code-behind files, SQL Server connection string, tables aur queries add karni hongi. GUI demo JavaScript ko actual C# button events se replace karein.
