using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Guest
{
    public partial class PropertyDetails : Page
    {
        // Live rating summary shown above the review list.
        protected string ReviewAverage = "0.0";
        protected int ReviewCount = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            Property property = GetCurrentProperty();
            if (property == null)
            {
                Response.Redirect("Explore.aspx");
                return;
            }

            ReviewAverage = property.RatingText;
            ReviewCount = property.ReviewCount;

            if (!IsPostBack)
            {
                BindProperty(property);
            }
        }

        // Read the property id from the query string (?id=..).
        private Property GetCurrentProperty()
        {
            int id;
            if (!int.TryParse(Request.QueryString["id"], out id))
            {
                id = 1;
            }
            return SampleData.GetProperty(id);
        }

        private void BindProperty(Property property)
        {
            lblName.Text = property.Name;
            litRating.Text = "★ " + property.RatingText + " (" + property.ReviewCount + " reviews)";
            litAddress.Text = "⌖ " + property.Address;

            litType.Text = property.Type;
            litGender.Text = property.Gender;
            litRent.Text = property.RentText + "/month";
            litDeposit.Text = property.DepositText;
            litAvailability.Text = property.IsActive ? "Available" : "Unavailable";
            litDistance.Text = property.Distance;
            litDescription.Text = property.Description;

            litBookingRent.Text = property.RentText;
            litBookingDeposit.Text = property.DepositText;
            litBookingType.Text = property.Type;
            litBookingGender.Text = property.Gender;
            litBookingOwner.Text = property.OwnerName;

            lblMessage.Text = property.Name + " · " + property.FacilityText;

            // Rooms belong to this property (filtered by PropertyId).
            rptRooms.DataSource = SampleData.Rooms.Where(r => r.PropertyId == property.Id).ToList();
            rptRooms.DataBind();

            rptFacilities.DataSource = property.Facilities ?? new List<string>();
            rptFacilities.DataBind();

            // Reviews are looked up by property name.
            rptReviews.DataSource = SampleData.GetReviewsForProperty(property.Name);
            rptReviews.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            Property property = GetCurrentProperty();
            lblMessage.Text = "♡ " + property.Name + " saved to your favourites.";
        }

        protected void btnCompare_Click(object sender, EventArgs e)
        {
            Response.Redirect("Compare.aspx");
        }

        protected void btnSendRequest_Click(object sender, EventArgs e)
        {
            RequestBooking("Double Sharing");
        }

        protected void btnBooking_Click(object sender, EventArgs e)
        {
            RequestBooking("Double Sharing");
        }

        protected void rptRooms_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Book")
            {
                RequestBooking(Convert.ToString(e.CommandArgument));
            }
        }

        // A guest must sign in as a student before a booking can be created.
        private void RequestBooking(string roomType)
        {
            Property property = GetCurrentProperty();
            if (property == null) return;

            string role = Convert.ToString(Session["UserRole"]);
            if (role != "Student")
            {
                Response.Redirect("Login.aspx?returnUrl=" + HttpUtility.UrlEncode(Request.RawUrl));
                return;
            }

            decimal rent = property.Rent;
            Room room = SampleData.Rooms.FirstOrDefault(r => r.PropertyId == property.Id && r.Type == roomType);
            if (room != null)
            {
                rent = room.Rent;
            }

            int newId = SampleData.Bookings.Count == 0 ? 1 : SampleData.Bookings.Max(b => b.Id) + 1;
            Booking booking = new Booking
            {
                Id = newId,
                Code = "AVR-" + DateTime.Now.Year + "-" + newId.ToString("D4"),
                StudentName = Convert.ToString(Session["UserName"]),
                StudentEmail = Convert.ToString(Session["UserEmail"]),
                StudentPhone = Convert.ToString(Session["UserPhone"]),
                StudentCollege = Convert.ToString(Session["UserCollege"]),
                PropertyName = property.Name,
                OwnerName = property.OwnerName,
                RoomType = roomType,
                Rent = rent,
                RequestDate = DateTime.Now,
                MoveInDate = DateTime.Now.AddDays(15),
                Status = "Pending",
                Message = "Requested from the property details page.",
                Duration = "11 months"
            };

            SampleData.Bookings.Add(booking);
            lblMessage.Text = "Booking request " + booking.Code + " sent for " + property.Name + " (" + roomType + ").";
        }
    }
}
