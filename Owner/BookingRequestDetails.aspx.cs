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

            // Fill missing student info from Users table if available
            UserAccount studentUser = !string.IsNullOrEmpty(booking.StudentEmail)
                ? AVASTHANAM.DataAccess.DbHelper.GetUserByEmail(booking.StudentEmail)
                : null;

            string college = !string.IsNullOrWhiteSpace(booking.StudentCollege)
                ? booking.StudentCollege
                : (studentUser != null ? studentUser.College : "");
            string course = !string.IsNullOrWhiteSpace(booking.StudentCourse)
                ? booking.StudentCourse
                : (studentUser != null ? studentUser.Course : "");
            string phone = !string.IsNullOrWhiteSpace(booking.StudentPhone)
                ? booking.StudentPhone
                : (studentUser != null ? studentUser.Phone : "");

            var metaParts = new List<string>();
            if (!string.IsNullOrWhiteSpace(college)) metaParts.Add(college);
            if (!string.IsNullOrWhiteSpace(course)) metaParts.Add(course);
            pStudentMeta.Visible = metaParts.Count > 0;
            lblStudentMeta.Text = string.Join(" · ", metaParts);

            SetDetailCard(cardEmail, lblEmail, booking.StudentEmail);
            SetDetailCard(cardPhone, lblPhone, phone);
            SetDetailCard(cardProperty, lblProperty, booking.PropertyName);
            SetDetailCard(cardRoomType, lblRoomType, booking.RoomType);
            SetDetailCard(cardRent, lblRent, booking.Rent > 0 ? booking.RentText : "");
            SetDetailCard(cardMoveIn, lblMoveIn, booking.MoveInDate != DateTime.MinValue ? booking.MoveInText : "");
            SetDetailCard(cardDuration, lblDuration, booking.Duration);
            SetDetailCard(cardRequestDate, lblRequestDate, booking.RequestDate != DateTime.MinValue ? booking.RequestDateText : "");

            bool hasMsg = !string.IsNullOrWhiteSpace(booking.Message);
            pMessage.Visible = hasMsg;
            lblRequestMessage.Text = hasMsg ? booking.Message : "";

            lblStatus.Text = booking.Status;
            lblStatus.CssClass = "status " + booking.StatusClass;
        }

        private void SetDetailCard(System.Web.UI.HtmlControls.HtmlGenericControl card, Label lbl, string val)
        {
            bool visible = !string.IsNullOrWhiteSpace(val);
            card.Visible = visible;
            if (visible)
            {
                lbl.Text = val;
            }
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
