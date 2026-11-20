using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class BookingRequestDetails : System.Web.UI.Page
    {
        private string OwnerName
        {
            get
            {
                string name = Session["UserName"] as string;
                return !string.IsNullOrEmpty(name) ? name : "Rameshbhai Patel";
            }
        }

        private Booking booking;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                booking = FindBooking();
                BindBooking();
            }
        }

        // Reads the requested booking from the query string.
        private Booking FindBooking()
        {
            int id;
            int.TryParse(Request.QueryString["id"], out id);
            return AVASTHANAM.DataAccess.DbHelper.GetBookingById(id) ?? SampleData.Bookings.FirstOrDefault(b => b.Id == id);
        }

        private void BindBooking()
        {
            if (booking == null)
            {
                lblTitle.Text = "Request not found";
                btnAccept.Enabled = false;
                btnReject.Enabled = false;
                return;
            }

            if (!string.Equals(booking.OwnerName, OwnerName, StringComparison.OrdinalIgnoreCase))
            {
                lblTitle.Text = "Access Denied";
                lblMessage.Text = "You do not have permission to view this booking request.";
                btnAccept.Enabled = false;
                btnReject.Enabled = false;
                return;
            }

            lblTitle.Text = "Booking Request Details";
            lblCode.Text = booking.Code;
            lblInitial.Text = booking.Initial;
            lblStudentName.Text = booking.StudentName;
            lblStudentCollege.Text = booking.StudentCollege;
            lblStudentCourse.Text = booking.StudentCourse;
            lblEmail.Text = booking.StudentEmail;
            lblPhone.Text = booking.StudentPhone;
            lblGuardian.Text = booking.Guardian;
            lblProperty.Text = booking.PropertyName;
            lblRoomType.Text = booking.RoomType;
            lblRent.Text = booking.RentText;
            lblMoveIn.Text = booking.MoveInText;
            lblDuration.Text = booking.Duration;
            lblRequestDate.Text = booking.RequestDateText;
            lblRequestMessage.Text = booking.Message;
            lblStatus.Text = booking.Status;
            lblStatus.CssClass = "status " + booking.StatusClass;
        }

        private void UpdateStatus(string status)
        {
            booking = FindBooking();
            if (booking == null)
            {
                lblMessage.Text = "Request not found.";
                return;
            }

            booking.Status = status;
            try
            {
                AVASTHANAM.DataAccess.DbHelper.UpdateBookingStatus(booking.Id, status);
            }
            catch { }

            BindBooking();
            lblMessage.Text = "Request " + status.ToLower() + ".";
        }

        protected void btnAccept_Click(object sender, EventArgs e)
        {
            UpdateStatus("Accepted");
        }

        protected void btnReject_Click(object sender, EventArgs e)
        {
            UpdateStatus("Rejected");
        }
    }
}
