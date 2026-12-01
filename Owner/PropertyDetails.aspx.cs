using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class PropertyDetails : System.Web.UI.Page
    {
        private string OwnerName
        {
            get
            {
                string name = Session["UserName"] as string;
                return !string.IsNullOrEmpty(name) ? name : "Rameshbhai Patel";
            }
        }
        private Property property;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id;
                if (int.TryParse(Request.QueryString["id"], out id))
                {
                    property = DbHelper.GetPropertyById(id) ?? SampleData.GetProperty(id);
                }
                if (property == null)
                {
                    // Fall back to the owner's first property.
                    var list = DbHelper.GetPropertiesByOwner(OwnerName);
                    property = (list != null && list.Count > 0)
                        ? list[0]
                        : SampleData.Properties.FirstOrDefault(p => string.Equals(p.OwnerName, OwnerName, StringComparison.OrdinalIgnoreCase));
                }
                BindProperty();
            }
        }

        private void BindProperty()
        {
            if (property == null)
            {
                lblName.Text = "Property not found";
                return;
            }

            lblName.Text = property.Name;
            lblPhotoName.Text = property.Name;
            imgPropertyMain.Src = ResolveUrl(property.ImageUrl);
            imgPropertyMain.Alt = property.Name;
            lnkEdit.NavigateUrl = "EditProperty.aspx?id=" + property.Id;
            lnkManageRooms.NavigateUrl = "ManageRooms.aspx?propertyId=" + property.Id;
            lblDescription.Text = property.Description;
            lblTypeGender.Text = property.Type + " · " + property.Gender;
            lblAddress.Text = property.Area + ", " + property.City;
            lblDistance.Text = property.Distance;
            lblStatus.Text = property.StatusText;
            lblStatus.CssClass = property.IsActive ? "status active" : "status full";
            lblRent.Text = property.RentText;
            lblDeposit.Text = property.DepositText;
            lblRating.Text = property.RatingText;
            lblReviews.Text = property.ReviewCount.ToString();

            // Facilities joined so they read nicely in one line.
            lblFacilities.Text = property.Facilities == null
                ? ""
                : string.Join("   ", property.Facilities.Select(f => "✓ " + f).ToArray());

            // Rooms that belong to this property (from database).
            List<Room> rooms = DbHelper.GetRoomsByProperty(property.Id);
            if (rooms == null || rooms.Count == 0)
            {
                rooms = SampleData.Rooms.Where(r => r.PropertyId == property.Id).ToList();
            }
            rptRooms.DataSource = rooms;
            rptRooms.DataBind();

            int totalBeds = rooms.Sum(r => r.Capacity);
            int occupiedBeds = rooms.Sum(r => r.Occupied);
            lblTotalRooms.Text = rooms.Count.ToString();
            lblOccupiedRooms.Text = occupiedBeds.ToString();
            lblOccupancy.Text = totalBeds == 0 ? "0%" : ((occupiedBeds * 100) / totalBeds).ToString() + "%";
        }
    }
}
