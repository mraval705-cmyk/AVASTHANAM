using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Guest
{
    public partial class Explore : Page
    {
        // The selected gender is remembered across postbacks in ViewState.
        private string GenderFilter
        {
            get { return (string)(ViewState["Gender"] ?? string.Empty); }
            set { ViewState["Gender"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Home page search can pass values in the query string.
                SelectByValue(ddlCity, Request.QueryString["city"]);
                SelectByValue(ddlType, Request.QueryString["type"]);
                if (!string.IsNullOrEmpty(Request.QueryString["max"]))
                {
                    txtMaxRent.Text = Request.QueryString["max"];
                }
                BindProperties();
            }
        }

        private void SelectByValue(DropDownList list, string value)
        {
            if (string.IsNullOrEmpty(value)) return;
            ListItem item = list.Items.FindByValue(value);
            if (item != null)
            {
                list.ClearSelection();
                item.Selected = true;
            }
        }

        // Load the matching properties into the repeater.
        private void BindProperties()
        {
            string city = ddlCity.SelectedValue;
            string type = ddlType.SelectedValue;
            string gender = GenderFilter;

            decimal minRent;
            decimal maxRent;
            decimal.TryParse(txtMinRent.Text, out minRent);
            decimal.TryParse(txtMaxRent.Text, out maxRent);
            if (!string.IsNullOrEmpty(txtMaxRent.Text) && maxRent == 0)
            {
                lblCount.Text = "Please enter a valid maximum budget.";
                rptProperties.DataSource = new List<Property>();
                rptProperties.DataBind();
                return;
            }

            bool verifiedOnly = chkVerified.Checked;
            bool wifi = chkWiFi.Checked;
            bool food = chkFood.Checked;
            bool laundry = chkLaundry.Checked;
            bool parking = chkParking.Checked;

            // Custom delegate (PropertyFilter) used as a real filter rule over SampleData.Properties.
            PropertyFilter filter = delegate (Property p)
            {
                if (!p.IsActive) return false;
                if (!string.IsNullOrEmpty(city) && p.City != city) return false;
                if (!string.IsNullOrEmpty(type) && p.Type != type) return false;
                if (!string.IsNullOrEmpty(gender) && p.Gender != gender) return false;
                if (minRent > 0 && p.Rent < minRent) return false;
                if (maxRent > 0 && p.Rent > maxRent) return false;
                if (verifiedOnly && !p.IsVerified) return false;
                if (wifi && !HasFacility(p, "WiFi")) return false;
                if (food && !HasFacility(p, "Food")) return false;
                if (laundry && !HasFacility(p, "Laundry")) return false;
                if (parking && !HasFacility(p, "Parking")) return false;
                return true;
            };

            List<Property> results = SampleData.FilterProperties(filter);
            rptProperties.DataSource = results;
            rptProperties.DataBind();
            lblCount.Text = results.Count + " properties found";
        }

        private bool HasFacility(Property property, string facility)
        {
            return property.Facilities != null && property.Facilities.Contains(facility);
        }

        protected bool IsInCompare(int propertyId)
        {
            var list = Session["GuestCompareIds"] as List<int>;
            return list != null && list.Contains(propertyId);
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            BindProperties();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlCity.ClearSelection();
            ddlType.ClearSelection();
            txtMinRent.Text = string.Empty;
            txtMaxRent.Text = string.Empty;
            chkWiFi.Checked = false;
            chkFood.Checked = false;
            chkLaundry.Checked = false;
            chkParking.Checked = false;
            chkVerified.Checked = false;
            GenderFilter = string.Empty;
            HighlightGender("All");
            BindProperties();
        }

        protected void btnAll_Click(object sender, EventArgs e)
        {
            GenderFilter = string.Empty;
            HighlightGender("All");
            BindProperties();
        }

        protected void btnMale_Click(object sender, EventArgs e)
        {
            GenderFilter = "Male";
            HighlightGender("Male");
            BindProperties();
        }

        protected void btnFemale_Click(object sender, EventArgs e)
        {
            GenderFilter = "Female";
            HighlightGender("Female");
            BindProperties();
        }

        protected void btnCoEd_Click(object sender, EventArgs e)
        {
            GenderFilter = "Co-ed";
            HighlightGender("Co-ed");
            BindProperties();
        }

        // Keeps the "selected" look on the gender pill buttons.
        private void HighlightGender(string gender)
        {
            btnAll.CssClass = gender == "All" ? "selected" : string.Empty;
            btnMale.CssClass = gender == "Male" ? "selected" : string.Empty;
            btnFemale.CssClass = gender == "Female" ? "selected" : string.Empty;
            btnCoEd.CssClass = gender == "Co-ed" ? "selected" : string.Empty;
        }
    }
}
