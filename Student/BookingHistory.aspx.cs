using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Booking history page: all bookings for the demo student with counters.
    public partial class BookingHistory : Page
    {
        private string StudentName
        {
            get
            {
                string name = Session["UserName"] as string;
                return !string.IsNullOrEmpty(name) ? name : "Arjun Mehta";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindHistory();
            }
        }

        private void BindHistory()
        {
            List<Booking> bookings = AVASTHANAM.DataAccess.DbHelper.GetBookingsByStudent(StudentName);
            if (bookings == null || bookings.Count == 0)
            {
                bookings = SampleData.GetBookingsForStudent(StudentName);
            }

            rptBookings.DataSource = bookings;
            rptBookings.DataBind();

            // Simple counters calculated from the collection.
            lblTotal.Text = bookings.Count.ToString();
            lblPending.Text = bookings.Count(b => b.Status == "Pending").ToString();
            lblAccepted.Text = bookings.Count(b => b.Status == "Accepted").ToString();
            lblCancelled.Text = bookings.Count(b => b.Status == "Cancelled").ToString();
        }
    }
}
