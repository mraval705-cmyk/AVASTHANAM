using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    public partial class PropertyDetails : Page
    {
        // Reads the property id from the query string (?id=1).
        private int PropertyId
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
                BindProperty();
            }
        }

        private void BindProperty()
        {
            Property property = SampleData.GetProperty(PropertyId);

            if (property == null)
            {
                lblMessage.Text = "Property not found.";
                btnApprove.Enabled = false;
                btnDeactivate.Enabled = false;
                return;
            }

            litName.Text = property.Name;
            lblStatus.Text = property.StatusText;
            lblStatus.CssClass = "badge " + (property.IsActive ? "active" : "blocked");
            lblCity.Text = property.City;
            lblArea.Text = property.Area;
            lblAddress.Text = property.Address;
            lblType.Text = property.Type;
            lblGender.Text = property.Gender;
            lblRent.Text = property.RentText;
            lblDeposit.Text = property.DepositText;
            lblOwner.Text = property.OwnerName;
            lblRating.Text = property.RatingText + " (" + property.ReviewCount + " reviews)";
            lblVerified.Text = property.IsVerified ? "Verified" : "Not verified";
            lblDescription.Text = property.Description;
            lblFacilities.Text = property.FacilityText;
        }

        protected void btnApprove_Click(object sender, EventArgs e)
        {
            Property property = SampleData.GetProperty(PropertyId);
            if (property != null)
            {
                property.IsVerified = true;
                property.IsActive = true;
                try
                {
                    AVASTHANAM.DataAccess.DbHelper.SetPropertyVerified(PropertyId, true);
                    AVASTHANAM.DataAccess.DbHelper.SetPropertyActive(PropertyId, true);
                }
                catch { }
                lblMessage.Text = property.Name + " approved.";
            }

            BindProperty();
        }

        protected void btnDeactivate_Click(object sender, EventArgs e)
        {
            Property property = SampleData.GetProperty(PropertyId);
            if (property != null)
            {
                property.IsActive = false;
                try
                {
                    AVASTHANAM.DataAccess.DbHelper.SetPropertyActive(PropertyId, false);
                }
                catch { }
                lblMessage.Text = property.Name + " deactivated.";
            }

            BindProperty();
        }
    }
}
