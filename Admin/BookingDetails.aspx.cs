using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    public partial class BookingDetails : Page
    {
        // Reads the booking id from the query string (?id=1).
        private int BookingId
        {
            get
            {
                int id;
                return int.TryParse(Request.QueryString["id"], out id) ? id : 0;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindBooking();
            }
        }

        private void BindBooking()
        {
            Booking booking = AVASTHANAM.DataAccess.DbHelper.GetBookingById(BookingId) ?? SampleData.Bookings.FirstOrDefault(b => b.Id == BookingId);

            if (booking == null)
            {
                lblMessage.Text = "Booking not found.";
                return;
            }

            litCode.Text = booking.Code;
            lblStatus.Text = booking.Status;
            lblStatus.CssClass = "badge " + booking.StatusClass;
            lblProperty.Text = booking.PropertyName;
            lblOwner.Text = booking.OwnerName;
            lblRoomType.Text = booking.RoomType;
            lblRent.Text = booking.RentText;
            lblDuration.Text = booking.Duration;
            lblRequestDate.Text = booking.RequestDateText;
            lblMoveIn.Text = booking.MoveInText;
            lblStudentName.Text = booking.StudentName;
            lblStudentEmail.Text = booking.StudentEmail;
            lblStudentPhone.Text = booking.StudentPhone;
            lblCollege.Text = booking.StudentCollege;
            lblCourse.Text = booking.StudentCourse;
            lblGuardian.Text = booking.Guardian;
            lblMessageText.Text = booking.Message;
        }
    }
}
