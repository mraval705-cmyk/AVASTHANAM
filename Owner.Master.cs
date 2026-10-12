using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    // Delegate for owner navigation
    public delegate void OwnerNavigationHandler(string pageName);

    public partial class OwnerMaster : MasterPage
    {
        // Collection to store owner navigation pages
        private List<NavItem> navItems;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Access protection: owner pages need a signed-in owner session.
            if (!string.Equals(Session["UserRole"] as string, "Owner", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Guest/Login.aspx?role=Owner");
                return;
            }

            if (!IsPostBack)
            {
                InitializeNavigation();
            }

            ApplyUserInfo();
        }

        // Shows the signed-in owner's name in the sidebar.
        private void ApplyUserInfo()
        {
            string name = Session["UserName"] as string;
            if (string.IsNullOrEmpty(name))
            {
                return;
            }

            lblOwnerName.Text = name;

            // Build a short initial pair, e.g. "Rameshbhai Patel" -> "RP".
            string[] parts = name.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            string initials = string.Empty;
            foreach (string part in parts)
            {
                initials += part.Substring(0, 1).ToUpper();
                if (initials.Length == 2)
                {
                    break;
                }
            }
            if (initials.Length > 0)
            {
                lblOwnerInitial.Text = initials;
            }
        }

        // Initialize navigation collection
        private void InitializeNavigation()
        {
            navItems = new List<NavItem>
            {
                new NavItem { Name = "Dashboard", Url = "~/Owner/Dashboard.aspx" },
                new NavItem { Name = "My Properties", Url = "~/Owner/Properties.aspx" },
                new NavItem { Name = "Add Property", Url = "~/Owner/AddProperty.aspx" },
                new NavItem { Name = "Manage Rooms", Url = "~/Owner/ManageRooms.aspx" },
                new NavItem { Name = "Booking Requests", Url = "~/Owner/BookingRequests.aspx" },
                new NavItem { Name = "Reviews", Url = "~/Owner/Reviews.aspx" },
                new NavItem { Name = "Notifications", Url = "~/Owner/Notifications.aspx" },
                new NavItem { Name = "Profile", Url = "~/Owner/Profile.aspx" },
                new NavItem { Name = "Settings", Url = "~/Owner/Settings.aspx" }
            };
        }

        // Navigate using delegate
        private void NavigateToPage(string pageName)
        {
            OwnerNavigationHandler handler = new OwnerNavigationHandler(PerformNavigation);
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