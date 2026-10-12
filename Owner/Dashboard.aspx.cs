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
        // Demo owner used across all Owner pages.
        private const string OwnerName = "Rameshbhai Patel";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindStats();
                BindRequests();
            }
        }

        // Stat cards are built from the shared SampleData collections.
        private void BindStats()
        {
            // Collections + custom delegate (PropertyFilter) used with SampleData.FilterProperties.
            PropertyFilter ownerFilter = delegate (Property p) { return p.OwnerName == OwnerName; };
            List<Property> myProperties = SampleData.FilterProperties(ownerFilter);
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
            List<Booking> list = SampleData.GetBookingsForOwner(OwnerName)
                .Where(b => b.Status == "Pending")
                .OrderByDescending(b => b.RequestDate)
                .Take(2)
                .ToList();

            rptRequests.DataSource = list;
            rptRequests.DataBind();
        }

        // Accept / Reject a request from the Repeater's LinkButtons.
        protected void rptRequests_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Booking booking = SampleData.Bookings.FirstOrDefault(x => x.Id == id);
            if (booking != null)
            {
                booking.Status = e.CommandName == "accept" ? "Accepted" : "Rejected";
            }

            BindStats();
            BindRequests();
            lblMessage.Text = "Request updated.";
        }
    }
}
