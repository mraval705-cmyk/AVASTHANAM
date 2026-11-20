using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // My Requests page: status tabs plus cancel for pending requests.
    public partial class Requests : Page
    {
        private string StudentName
        {
            get
            {
                string name = Session["UserName"] as string;
                return !string.IsNullOrEmpty(name) ? name : "Arjun Mehta";
            }
        }

        // Small view-model used to render the status filter tabs.
        public class StatusTab
        {
            public string Status { get; set; }
            public int Count { get; set; }
            public string CssClass { get; set; }
        }

        private string CurrentStatus
        {
            get { return (ViewState["reqStatus"] as string) ?? "Pending"; }
            set { ViewState["reqStatus"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindAll();
            }
        }

        private void BindAll()
        {
            BindTabs();
            BindRequests();
        }

        private void BindTabs()
        {
            List<Booking> all = DbHelper.GetBookingsByStudent(StudentName);
            if (all == null || all.Count == 0)
            {
                all = SampleData.GetBookingsForStudent(StudentName);
            }
            string[] statuses = { "Pending", "Accepted", "Rejected", "Cancelled" };

            List<StatusTab> tabs = statuses.Select(delegate(string s)
            {
                return new StatusTab
                {
                    Status = s,
                    Count = all.Count(b => b.Status == s),
                    CssClass = s == CurrentStatus ? "tab active" : "tab"
                };
            }).ToList();

            rptTabs.DataSource = tabs;
            rptTabs.DataBind();
        }

        private void BindRequests()
        {
            // Only the requests matching the selected tab are listed.
            string status = CurrentStatus;
            List<Booking> all = DbHelper.GetBookingsByStudent(StudentName);
            if (all == null || all.Count == 0)
            {
                all = SampleData.GetBookingsForStudent(StudentName);
            }
            List<Booking> list = all
                .Where(b => b.Status == status)
                .ToList();

            rptRequests.DataSource = list;
            rptRequests.DataBind();
        }

        // Status tab click.
        protected void rptTabs_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "filter")
            {
                CurrentStatus = e.CommandArgument.ToString();
                BindAll();
            }
        }

        protected void rptRequests_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Cancel")
            {
                int id = int.Parse(e.CommandArgument.ToString());

                // Update in SQL Server Database via DbHelper
                DbHelper.UpdateBookingStatus(id, "Cancelled");

                // Update the shared booking so the change is visible everywhere.
                Booking booking = SampleData.Bookings.FirstOrDefault(b => b.Id == id);
                if (booking != null)
                {
                    booking.Status = "Cancelled";
                    lblMessage.Text = "Request " + booking.Code + " has been cancelled.";
                }

                BindAll();
            }
        }
    }
}
