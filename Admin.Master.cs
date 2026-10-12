using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    // Delegate for admin navigation
    public delegate void AdminNavigationHandler(string pageName);

    public partial class AdminMaster : MasterPage
    {
        // Collection to store admin navigation pages
        private List<NavItem> navItems;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Access protection: admin pages need a signed-in admin session.
            if (!string.Equals(Session["UserRole"] as string, "Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Admin/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                InitializeNavigation();
            }

            ApplyUserInfo();
        }

        // Shows the signed-in admin's name in the sidebar.
        private void ApplyUserInfo()
        {
            string name = Session["UserName"] as string;
            if (!string.IsNullOrEmpty(name))
            {
                lblAdminName.Text = name;
            }
        }

        // Initialize navigation collection
        private void InitializeNavigation()
        {
            navItems = new List<NavItem>
            {
                new NavItem { Name = "Dashboard", Url = "~/Admin/Dashboard.aspx" },
                new NavItem { Name = "Students", Url = "~/Admin/Students.aspx" },
                new NavItem { Name = "Owners", Url = "~/Admin/Owners.aspx" },
                new NavItem { Name = "Properties", Url = "~/Admin/Properties.aspx" },
                new NavItem { Name = "Bookings", Url = "~/Admin/Bookings.aspx" },
                new NavItem { Name = "Reviews", Url = "~/Admin/Reviews.aspx" },
                new NavItem { Name = "Reports", Url = "~/Admin/Reports.aspx" },
                new NavItem { Name = "Settings", Url = "~/Admin/Settings.aspx" }
            };
        }

        // Navigate using delegate
        private void NavigateToPage(string pageName)
        {
            AdminNavigationHandler handler = new AdminNavigationHandler(PerformNavigation);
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
    }
}