using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Delegate for student navigation
    public delegate void StudentNavigationHandler(string pageName);

    public partial class StudentMaster : MasterPage
    {
        // Collection to store student navigation pages
        private List<NavItem> navItems;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Access protection: student pages need a signed-in student session.
            if (!string.Equals(Session["UserRole"] as string, "Student", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Guest/Login.aspx?role=Student");
                return;
            }

            if (!IsPostBack)
            {
                InitializeNavigation();
            }

            ApplyUserInfo();
        }

        // Shows the signed-in student's details in the header profile menu.
        private void ApplyUserInfo()
        {
            string name = Session["UserName"] as string;
            string email = Session["UserEmail"] as string;

            if (!string.IsNullOrEmpty(name))
            {
                lblUserName.Text = name;
                lblUserInitial.Text = name.Substring(0, 1).ToUpper();
            }

            if (!string.IsNullOrEmpty(email))
            {
                lblUserEmail.Text = email;
            }
        }

        // Initialize navigation collection
        private void InitializeNavigation()
        {
            navItems = new List<NavItem>
            {
                new NavItem { Name = "Home", Url = "~/Student/Home.aspx" },
                new NavItem { Name = "Explore", Url = "~/Student/Explore.aspx" },
                new NavItem { Name = "Compare", Url = "~/Student/Compare.aspx" },
                new NavItem { Name = "About", Url = "~/Student/About.aspx" },
                new NavItem { Name = "Contact", Url = "~/Student/Contact.aspx" },
                new NavItem { Name = "Saved Places", Url = "~/Student/SavedPlaces.aspx" },
                new NavItem { Name = "My Requests", Url = "~/Student/Requests.aspx" },
                new NavItem { Name = "Booking History", Url = "~/Student/BookingHistory.aspx" },
                new NavItem { Name = "My Reviews", Url = "~/Student/Reviews.aspx" },
                new NavItem { Name = "Notifications", Url = "~/Student/Notifications.aspx" },
                new NavItem { Name = "Profile", Url = "~/Student/Profile.aspx" },
                new NavItem { Name = "Settings", Url = "~/Student/Settings.aspx" }
            };
        }

        // Navigate using delegate
        private void NavigateToPage(string pageName)
        {
            StudentNavigationHandler handler = new StudentNavigationHandler(PerformNavigation);
            handler(pageName);
        }

        // Perform navigation method using delegate
        private void PerformNavigation(string pageName)
        {
            var page = navItems.FirstOrDefault(n => n.Name == pageName);
            if (page != null)
            {
                Response.Redirect(page.Url);
            }
        }

        // Active navigation tab helper
        public string GetActiveClass(string pageName)
        {
            string path = Request.AppRelativeCurrentExecutionFilePath ?? "";
            return path.EndsWith(pageName, StringComparison.OrdinalIgnoreCase) ? "active" : "";
        }

        // Saved places active state helper (heart indicator)
        public bool IsSavedActive()
        {
            string path = Request.AppRelativeCurrentExecutionFilePath ?? "";
            return path.EndsWith("SavedPlaces.aspx", StringComparison.OrdinalIgnoreCase);
        }
    }
}