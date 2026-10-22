using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    public partial class Dashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindDashboard();
            }
        }

        // Fills the stat cards, the approval queue, recent users and recent bookings.
        private void BindDashboard()
        {
            litStudents.Text = SampleData.GetUsers("Student").Count.ToString();
            litOwners.Text = SampleData.GetUsers("Owner").Count.ToString();
            litProperties.Text = SampleData.Properties.Count.ToString();
            litPending.Text = SampleData.Properties.Count(p => !p.IsVerified).ToString();
            litBookings.Text = SampleData.Bookings.Count.ToString();
            litReviews.Text = SampleData.Reviews.Count.ToString();

            BindApprovals();
            BindRecentUsers();
            BindRecentBookings();
        }

        // Properties still waiting for admin verification.
        private void BindApprovals()
        {
            List<Property> pending = SampleData.Properties.Where(p => !p.IsVerified).ToList();
            litPendingCount.Text = pending.Count.ToString();
            rptApprovals.DataSource = pending;
            rptApprovals.DataBind();
            lblNoApprovals.Visible = pending.Count == 0;
        }

        // Newest accounts across both roles (generic collection + LINQ ordering).
        private void BindRecentUsers()
        {
            List<UserAccount> recent = SampleData.Users.OrderByDescending(u => u.JoinedOn).Take(4).ToList();
            rptUsers.DataSource = recent;
            rptUsers.DataBind();
        }

        private void BindRecentBookings()
        {
            List<Booking> recent = SampleData.Bookings.OrderByDescending(b => b.RequestDate).Take(5).ToList();
            rptBookings.DataSource = recent;
            rptBookings.DataBind();
        }

        // Approve or reject a property straight from the dashboard.
        protected void rptApprovals_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Property property = SampleData.GetProperty(id);
            if (property == null)
            {
                lblMessage.Text = "Property not found.";
                return;
            }

            if (e.CommandName == "approve")
            {
                property.IsVerified = true;
                property.IsActive = true;
                try
                {
                    AVASTHANAM.DataAccess.DbHelper.SetPropertyVerified(id, true);
                    AVASTHANAM.DataAccess.DbHelper.SetPropertyActive(id, true);
                }
                catch { }
                lblMessage.Text = property.Name + " approved.";
            }
            else if (e.CommandName == "reject")
            {
                property.IsVerified = false;
                property.IsActive = false;
                try
                {
                    AVASTHANAM.DataAccess.DbHelper.SetPropertyVerified(id, false);
                    AVASTHANAM.DataAccess.DbHelper.SetPropertyActive(id, false);
                }
                catch { }
                lblMessage.Text = property.Name + " rejected.";
            }

            BindDashboard();
        }
    }
}
