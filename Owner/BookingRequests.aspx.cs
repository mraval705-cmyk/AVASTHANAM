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
        // Demo owner used across all Owner pages.
        private const string OwnerName = "Rameshbhai Patel";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindRequests();
            }
        }

        private void BindRequests()
        {
            // Collections + status filter.
            List<Booking> list = SampleData.GetBookingsForOwner(OwnerName);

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
            BindRequests();
            lblMessage.Text = "Request updated.";
        }
    }
}
