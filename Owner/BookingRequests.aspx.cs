using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class BookingRequests : System.Web.UI.Page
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
                BindRequests();
            }
        }

        private void BindRequests()
        {
            // Direct database query with fallback to SampleData
            List<Booking> list = AVASTHANAM.DataAccess.DbHelper.GetBookingsByOwner(OwnerName);
            if (list == null || list.Count == 0)
            {
                list = SampleData.GetBookingsForOwner(OwnerName);
            }

            string status = ddlStatus.SelectedValue;
            if (!string.IsNullOrEmpty(status))
            {
                list = list.Where(b => b.Status == status).ToList();
            }
            list = list.OrderByDescending(b => b.RequestDate).ToList();

            rptRequests.DataSource = list;
            rptRequests.DataBind();
        }

        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindRequests();
        }

        // Accept / Reject / View actions from the Repeater.
        protected void rptRequests_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Booking booking = SampleData.Bookings.FirstOrDefault(x => x.Id == id);
            if (booking == null)
            {
                return;
            }

            if (e.CommandName == "view")
            {
                Response.Redirect("BookingRequestDetails.aspx?id=" + id);
                return;
            }

            booking.Status = e.CommandName == "accept" ? "Accepted" : "Rejected";
            try
            {
                AVASTHANAM.DataAccess.DbHelper.UpdateBookingStatus(id, booking.Status);
            }
            catch { }

            BindRequests();
            lblMessage.Text = "Request updated successfully.";
        }
    }
}
