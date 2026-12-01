using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    public partial class PropertyDetails : Page
    {
        private const string DefaultStudentName = "Arjun Mehta";
        private const string DefaultStudentEmail = "arjun@ldce.ac.in";

        protected int PropertyId { get; set; }
        protected string ReviewAverage = "0.0";
        protected int ReviewCount = 0;
        protected List<string> PropertyImages = new List<string>();

        public string GetGalleryImageUrl(int index)
        {
            if (PropertyImages != null && index >= 0 && index < PropertyImages.Count)
            {
                return ResolveUrl(PropertyImages[index]);
            }
            return ResolveUrl("~/Images/properties/r1.jpg");
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            Property property = GetCurrentProperty();
            if (property == null)
            {
                Response.Redirect("Explore.aspx");
                return;
            }

            PropertyId = property.Id;
            ReviewAverage = property.RatingText;
            ReviewCount = property.ReviewCount;
            PropertyImages = property.GalleryImageList;

            if (!IsPostBack)
            {
                BindProperty(property);
            }
        }

        private Property GetCurrentProperty()
        {
            int id;
            if (!int.TryParse(Request.QueryString["id"], out id))
            {
                id = 1;
            }
            return DbHelper.GetPropertyById(id) ?? SampleData.GetProperty(id);
        }

        private void BindProperty(Property property)
        {
            lblName.Text = property.Name;
            spnVerified.Visible = property.IsVerified;
            litRating.Text = property.RatingText + " (" + property.ReviewCount + " reviews)";
            litAddress.Text = property.Address;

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

            lblMessage.Text = "";

            rptGalleryThumbs.DataSource = PropertyImages;
            rptGalleryThumbs.DataBind();

            var rooms = DbHelper.GetRoomsByProperty(property.Id);
            if (rooms == null || rooms.Count == 0)
            {
                rooms = SampleData.Rooms.Where(r => r.PropertyId == property.Id).ToList();
            }
            rptRooms.DataSource = rooms;
            rptRooms.DataBind();

            rptFacilities.DataSource = property.Facilities ?? new List<string>();
            rptFacilities.DataBind();

            var reviews = DbHelper.GetReviewsByProperty(property.Name);
            if (reviews == null || reviews.Count == 0)
            {
                reviews = SampleData.GetReviewsForProperty(property.Name);
            }
            rptReviews.DataSource = reviews;
            rptReviews.DataBind();

            var compareIds = Session["StudentCompareIds"] as List<int> ?? new List<int>();
            if (compareIds.Contains(property.Id))
            {
                btnCompare.Text = "✓ In Compare";
                btnCompare.CssClass = "btn-beige";
            }
            else
            {
                btnCompare.Text = "+ Add to Compare";
                btnCompare.CssClass = "btn-outline";
            }
            btnSendRequest.Text = "Send Request";
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            Property property = GetCurrentProperty();
            if (property == null) return;

            string email = Convert.ToString(Session["UserEmail"]);
            if (string.IsNullOrEmpty(email)) email = DefaultStudentEmail;

            List<int> savedIds = Session["StudentSavedIds"] as List<int>;
            if (savedIds == null)
            {
                savedIds = DbHelper.GetSavedPropertyIds(email) ?? new List<int>();
            }
            if (!savedIds.Contains(property.Id))
            {
                savedIds.Add(property.Id);
                DbHelper.SaveProperty(email, property.Id);
            }
            Session["StudentSavedIds"] = savedIds;
            lblMessage.Text = "♡ " + property.Name + " has been added to your saved places.";
        }

        protected void btnCompare_Click(object sender, EventArgs e)
        {
            Property property = GetCurrentProperty();
            if (property != null)
            {
                Response.Redirect("Compare.aspx?add=" + property.Id);
            }
            else
            {
                Response.Redirect("Compare.aspx");
            }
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

        private void RequestBooking(string roomType)
        {
            Property property = GetCurrentProperty();
            if (property == null)
            {
                lblMessage.Text = "Cannot create a request for an unknown property.";
                return;
            }

            decimal rent = property.Rent;
            Room room = SampleData.Rooms.FirstOrDefault(r => r.PropertyId == property.Id && r.Type == roomType);
            if (room != null)
            {
                rent = room.Rent;
            }

            string sName = Session["UserName"] as string;
            if (string.IsNullOrEmpty(sName)) sName = DefaultStudentName;

            string sEmail = Session["UserEmail"] as string;
            if (string.IsNullOrEmpty(sEmail)) sEmail = DefaultStudentEmail;

            UserAccount studentUser = DbHelper.GetUserByEmail(sEmail);
            string sPhone = Session["UserPhone"] as string;
            if (string.IsNullOrEmpty(sPhone) && studentUser != null) sPhone = studentUser.Phone;

            string sCollege = Session["UserCollege"] as string;
            if (string.IsNullOrEmpty(sCollege) && studentUser != null) sCollege = studentUser.College;

            string sCourse = studentUser != null ? studentUser.Course : "";

            int newId = SampleData.Bookings.Count == 0 ? 1 : SampleData.Bookings.Max(b => b.Id) + 1;
            Booking booking = new Booking
            {
                Id = newId,
                Code = "AVR-" + DateTime.Now.Year + "-" + newId.ToString("D4"),
                StudentName = sName,
                StudentEmail = sEmail,
                StudentPhone = sPhone ?? "",
                StudentCollege = sCollege ?? "",
                StudentCourse = sCourse ?? "",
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

            int insertedId = 0;
            try
            {
                insertedId = DbHelper.CreateBooking(booking);
                if (insertedId > 0)
                {
                    booking.Id = insertedId;
                }
            }
            catch { }

            if (!SampleData.Bookings.Any(b => b.Code == booking.Code))
            {
                SampleData.Bookings.Add(booking);
            }

            lblMessage.Text = "Booking request " + booking.Code + " sent for " + property.Name + " (" + roomType + "). Track it on My Requests.";
        }
    }
}
