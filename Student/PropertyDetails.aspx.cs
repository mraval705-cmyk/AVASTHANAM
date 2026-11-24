using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Property details page: shows one property, its rooms, reviews and booking button.
    public partial class PropertyDetails : Page
    {
        // Demo student (same account as the profile page).
        private const string StudentName = "Arjun Mehta";
        private const string StudentEmail = "arjun@ldce.ac.in";

        protected int PropertyId { get; set; }
        protected List<string> PropertyImages = new List<string>();

        public string GetGalleryImageUrl(int index)
        {
            if (PropertyImages != null && index >= 0 && index < PropertyImages.Count)
            {
                return ResolveUrl(PropertyImages[index]);
            }
            return ResolveUrl("~/Images/properties/r1.jpg");
        }

        protected bool IsInCompare
        {
            get
            {
                var list = Session["StudentCompareIds"] as List<int>;
                return list != null && list.Contains(PropertyId);
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            int id = 0;
            int.TryParse(Request.QueryString["id"], out id);
            PropertyId = id;

            Property property = DbHelper.GetPropertyById(id) ?? SampleData.GetProperty(id);
            if (property != null)
            {
                PropertyImages = property.GalleryImageList;
            }

            if (!IsPostBack)
            {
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

            rptGalleryThumbs.DataSource = PropertyImages;
            rptGalleryThumbs.DataBind();
        }

        private void BindRooms(int propertyId)
        {
            // Rooms filtered from the database or shared collection.
            List<Room> rooms = DbHelper.GetRoomsByProperty(propertyId);
            if (rooms == null || rooms.Count == 0)
            {
                rooms = SampleData.Rooms.Where(r => r.PropertyId == propertyId).ToList();
            }
            rptRooms.DataSource = rooms;
            rptRooms.DataBind();
        }

        private void BindReviews(string propertyName)
        {
            // Reviews for this property from database or shared collection.
            List<Review> reviews = DbHelper.GetReviewsByProperty(propertyName);
            if (reviews == null || reviews.Count == 0)
            {
                reviews = SampleData.GetReviewsForProperty(propertyName);
            }
            rptReviews.DataSource = reviews;
            rptReviews.DataBind();
        }

        // Adds a new booking request to the database and shared collection.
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

            string sName = (Session["UserName"] as string);
            if (string.IsNullOrEmpty(sName)) sName = StudentName;

            string sEmail = (Session["UserEmail"] as string);
            if (string.IsNullOrEmpty(sEmail)) sEmail = StudentEmail;

            string sPhone = (Session["UserPhone"] as string);
            if (string.IsNullOrEmpty(sPhone)) sPhone = "+91 98765 43210";

            string sCollege = (Session["UserCollege"] as string);
            if (string.IsNullOrEmpty(sCollege)) sCollege = "LDCE Ahmedabad";

            Booking booking = new Booking
            {
                Id = newId,
                Code = "AVR-2026-" + newId.ToString("0000"),
                StudentName = sName,
                StudentEmail = sEmail,
                StudentPhone = sPhone,
                StudentCollege = sCollege,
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

            // Save to SQL Server Database via DbHelper
            int insertedId = DbHelper.CreateBooking(booking);
            if (insertedId > 0)
            {
                booking.Id = insertedId;
            }
            else
            {
                SampleData.Bookings.Add(booking);
            }

            lblMessage.Text = "Booking request submitted. Track it on the My Requests page.";
        }
    }
}
