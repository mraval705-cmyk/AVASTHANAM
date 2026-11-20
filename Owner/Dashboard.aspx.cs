using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class Dashboard : System.Web.UI.Page
    {
        private string OwnerName
        {
            get
            {
                string name = Session["UserName"] as string;
                return !string.IsNullOrEmpty(name) ? name : "Rameshbhai Patel";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SetGreeting();
                BindStats();
                BindRequests();
                BindProperties();
            }
        }

        private void SetGreeting()
        {
            int hour = DateTime.Now.Hour;
            string timeGreet = "Good evening";
            if (hour >= 5 && hour < 12) timeGreet = "Good morning";
            else if (hour >= 12 && hour < 17) timeGreet = "Good afternoon";

            lblGreeting.Text = timeGreet + ", " + OwnerName;
        }

        // Stat cards are built from the shared SampleData collections and Database.
        private void BindStats()
        {
            List<Property> myProperties = AVASTHANAM.DataAccess.DbHelper.GetPropertiesByOwner(OwnerName);
            if (myProperties == null || myProperties.Count == 0)
            {
                PropertyFilter ownerFilter = delegate (Property p) { return string.Equals(p.OwnerName, OwnerName, StringComparison.OrdinalIgnoreCase); };
                myProperties = SampleData.FilterProperties(ownerFilter);
            }
            List<int> propertyIds = myProperties.Select(p => p.Id).ToList();

            List<Room> myRooms = SampleData.Rooms.Where(r => propertyIds.Contains(r.PropertyId)).ToList();

            lblTotalProperties.Text = myProperties.Count.ToString();
            lblAvailableRooms.Text = myRooms.Count(r => r.Status == "Available").ToString();
            lblOccupiedRooms.Text = myRooms.Count(r => r.Status == "Full").ToString();
            lblPendingRequests.Text = SampleData.GetBookingsForOwner(OwnerName).Count(b => b.Status == "Pending").ToString();
        }

        // Recent pending requests shown in the Repeater.
        private void BindRequests()
        {
            List<Booking> list = AVASTHANAM.DataAccess.DbHelper.GetBookingsByOwner(OwnerName);
            if (list == null || list.Count == 0)
            {
                list = SampleData.GetBookingsForOwner(OwnerName);
            }
            list = list
                .Where(b => b.Status == "Pending")
                .OrderByDescending(b => b.RequestDate)
                .Take(2)
                .ToList();

            rptRequests.DataSource = list;
            rptRequests.DataBind();
        }

        private void BindProperties()
        {
            List<Property> myProperties = AVASTHANAM.DataAccess.DbHelper.GetPropertiesByOwner(OwnerName);
            if (myProperties == null || myProperties.Count == 0)
            {
                PropertyFilter ownerFilter = delegate (Property p) { return string.Equals(p.OwnerName, OwnerName, StringComparison.OrdinalIgnoreCase); };
                myProperties = SampleData.FilterProperties(ownerFilter);
            }
            myProperties = myProperties.Take(3).ToList();

            rptProperties.DataSource = myProperties;
            rptProperties.DataBind();
        }

        // Accept / Reject a request from the Repeater's LinkButtons.
        protected void rptRequests_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Booking booking = SampleData.Bookings.FirstOrDefault(x => x.Id == id);
            if (booking != null)
            {
                booking.Status = e.CommandName == "accept" ? "Accepted" : "Rejected";
                try
                {
                    AVASTHANAM.DataAccess.DbHelper.UpdateBookingStatus(id, booking.Status);
                }
                catch { }
            }

            BindStats();
            BindRequests();
            lblMessage.Text = "Request updated.";
        }
    }
}
