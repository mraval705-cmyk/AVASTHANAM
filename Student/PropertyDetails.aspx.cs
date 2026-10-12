using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Property details page: shows one property, its rooms, reviews and booking button.
    public partial class PropertyDetails : Page
    {
        // Demo student (same account as the profile page).
        private const string StudentName = "Arjun Mehta";
        private const string StudentEmail = "arjun@ldce.ac.in";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id = 0;
                int.TryParse(Request.QueryString["id"], out id);
                Property property = SampleData.GetProperty(id);

                if (property == null)
                {
                    lblName.Text = "Property not found";
                    lblSummary.Text = "Please open this page from Explore.";
                    btnRequest.Enabled = false;
                    return;
                }

                BindProperty(property);
                BindRooms(property.Id);
                BindReviews(property.Name);
            }
        }

        // Copy one property into the labels.
        private void BindProperty(Property property)
        {
            lblName.Text = property.Name;
            lblSummary.Text = property.RatingText + " \u2605 (" + property.ReviewCount + " reviews) \u00b7 " + property.Address;
            lblType.Text = property.Type;
            lblGender.Text = property.Gender;
            lblRent.Text = property.RentText + " / month";
            lblDeposit.Text = property.DepositText;
            lblDistance.Text = property.Distance;
            lblRating.Text = property.RatingText + " (" + property.ReviewCount + " reviews)";
            lblFacilities.Text = property.FacilityText;
            lblDescription.Text = property.Description;
        }

        private void BindRooms(int propertyId)
        {
            // Rooms filtered from the shared SampleData collection.
            List<Room> rooms = SampleData.Rooms.Where(r => r.PropertyId == propertyId).ToList();
            rptRooms.DataSource = rooms;
            rptRooms.DataBind();
        }

        private void BindReviews(string propertyName)
        {
            // Reviews for this property using the SampleData helper.
            rptReviews.DataSource = SampleData.GetReviewsForProperty(propertyName);
            rptReviews.DataBind();
        }

        // Adds a new booking request to the shared SampleData list.
        protected void btnRequest_Click(object sender, EventArgs e)
        {
            int id = 0;
            int.TryParse(Request.QueryString["id"], out id);
            Property property = SampleData.GetProperty(id);

            if (property == null)
            {
                lblMessage.Text = "Cannot create a request for an unknown property.";
                return;
            }

            int newId = SampleData.Bookings.Count == 0 ? 1 : SampleData.Bookings.Max(b => b.Id) + 1;

            Booking booking = new Booking
            {
                Id = newId,
                Code = "AVR-2026-" + newId.ToString("0000"),
                StudentName = StudentName,
                StudentEmail = StudentEmail,
                StudentPhone = "+91 98765 43210",
                StudentCollege = "LDCE Ahmedabad",
                StudentCourse = "B.Tech Computer Engineering",
                PropertyName = property.Name,
                OwnerName = property.OwnerName,
                RoomType = "Double Sharing",
                Rent = property.Rent,
                RequestDate = DateTime.Today,
                MoveInDate = DateTime.Today.AddDays(14),
                Status = "Pending",
                Message = "Request created from the property details page.",
                Guardian = "Suresh Mehta",
                Duration = "11 months"
            };

            SampleData.Bookings.Add(booking);
            lblMessage.Text = "Booking request submitted. Track it on the My Requests page.";
        }
    }
}
