using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Booking details page: reads one booking by the id in the query string.
    public partial class BookingDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id = 0;
                int.TryParse(Request.QueryString["id"], out id);

                Booking booking = AVASTHANAM.DataAccess.DbHelper.GetBookingById(id) ?? SampleData.Bookings.FirstOrDefault(b => b.Id == id);
                if (booking == null)
                {
                    lblName.Text = "Booking not found";
                    lblSub.Text = "Please open this page from your booking history.";
                    lblMessage.Text = "No booking matches the requested id.";
                    return;
                }

                BindBooking(booking);
            }
        }

        private void BindBooking(Booking booking)
        {
            lblName.Text = booking.PropertyName;
            lblSub.Text = booking.RoomType + " \u00B7 " + booking.RentText + "/month";
            lblStatus.Text = booking.Status;
            lblCode.Text = booking.Code;
            lblRoomType.Text = booking.RoomType;
            lblRent.Text = booking.RentText + " / month";
            lblOwner.Text = booking.OwnerName;
            lblRequestDate.Text = booking.RequestDateText;
            lblMoveIn.Text = booking.MoveInText;
            lblDuration.Text = booking.Duration;
            lblGuardian.Text = booking.Guardian;
            lblBookingMessage.Text = booking.Message;
        }
    }
}
