using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM
{
    // Delegate for navigation
    public delegate void NavigationHandler(string pageName);

    public partial class SiteMaster : MasterPage
    {
        // Collection to store navigation pages
        private List<NavItem> navItems;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                InitializeNavigation();
            }

            ApplyLoginState();
        }

        // Shows either Login/Register or the signed-in user's links in the header.
        private void ApplyLoginState()
        {
            string role = Session["UserRole"] as string;
            bool loggedIn = !string.IsNullOrEmpty(role);

            phGuestActions.Visible = !loggedIn;
            phUserActions.Visible = loggedIn;

            if (loggedIn)
            {
                string name = Session["UserName"] as string;
                lnkMyArea.Text = string.IsNullOrEmpty(name) ? "My Area" : "Hi, " + name;

                if (role == "Owner")
                {
                    lnkMyArea.NavigateUrl = "~/Owner/Dashboard.aspx";
                }
                else if (role == "Admin")
                {
                    lnkMyArea.NavigateUrl = "~/Admin/Dashboard.aspx";
                }
                else
                {
                    lnkMyArea.NavigateUrl = "~/Student/Home.aspx";
                }
            }
        }

        // Initialize navigation collection
        private void InitializeNavigation()
        {
            navItems = new List<NavItem>
            {
                new NavItem { Name = "Home", Url = "~/Guest/Home.aspx" },
                new NavItem { Name = "Explore", Url = "~/Guest/Explore.aspx" },
                new NavItem { Name = "Compare", Url = "~/Guest/Compare.aspx" },
                new NavItem { Name = "About", Url = "~/Guest/About.aspx" },
                new NavItem { Name = "Contact", Url = "~/Guest/Contact.aspx" }
            };
        }

        // Navigate using delegate
        private void NavigateToPage(string pageName)
        {
            NavigationHandler handler = new NavigationHandler(PerformNavigation);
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