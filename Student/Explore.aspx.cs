using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Student Explore page: filtering and sorting of verified properties.
    // Demonstrates delegates, generic collections (List<T>), and sorting predicates.
    public partial class Explore : Page
    {
        private string GenderFilter
        {
            get { return (string)(ViewState["Gender"] ?? string.Empty); }
            set { ViewState["Gender"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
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

            decimal minRent = 0;
            decimal maxRent = 0;
            decimal.TryParse(txtMinRent.Text, out minRent);
            decimal.TryParse(txtMaxRent.Text, out maxRent);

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

            // Sort using delegate based on chosen sort order
            string sort = ddlSort != null ? ddlSort.SelectedValue : "recommended";
            if (sort == "price_asc")
            {
                results = SampleData.SortProperties(results, delegate (Property a, Property b) { return a.Rent.CompareTo(b.Rent); });
            }
            else if (sort == "price_desc")
            {
                results = SampleData.SortProperties(results, delegate (Property a, Property b) { return b.Rent.CompareTo(a.Rent); });
            }
            else if (sort == "rating")
            {
                results = SampleData.SortProperties(results, delegate (Property a, Property b) { return b.Rating.CompareTo(a.Rating); });
            }

            rptProperties.DataSource = results;
            rptProperties.DataBind();
            lblCount.Text = results.Count + " accommodation" + (results.Count == 1 ? "" : "s") + " found";
        }

        private bool HasFacility(Property property, string facility)
        {
            return property.Facilities != null && property.Facilities.Contains(facility);
        }

        protected bool IsInCompare(int propertyId)
        {
            var list = Session["StudentCompareIds"] as List<int>;
            return list != null && list.Contains(propertyId);
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            BindProperties();
        }

        protected void ddlSort_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindProperties();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlCity.ClearSelection();
            ddlType.ClearSelection();
            GenderFilter = string.Empty;
            ResetPillButtons();
            btnAll.CssClass = "selected";
            txtMinRent.Text = "";
            txtMaxRent.Text = "";
            chkWiFi.Checked = false;
            chkFood.Checked = false;
            chkLaundry.Checked = false;
            chkParking.Checked = false;
            chkVerified.Checked = false;
            BindProperties();
        }

        private void ResetPillButtons()
        {
            btnAll.CssClass = "";
            btnMale.CssClass = "";
            btnFemale.CssClass = "";
            btnCoEd.CssClass = "";
        }

        protected void btnAll_Click(object sender, EventArgs e)
        {
            GenderFilter = string.Empty;
            ResetPillButtons();
            btnAll.CssClass = "selected";
            BindProperties();
        }

        protected void btnMale_Click(object sender, EventArgs e)
        {
            GenderFilter = "Male";
            ResetPillButtons();
            btnMale.CssClass = "selected";
            BindProperties();
        }

        protected void btnFemale_Click(object sender, EventArgs e)
        {
            GenderFilter = "Female";
            ResetPillButtons();
            btnFemale.CssClass = "selected";
            BindProperties();
        }

        protected void btnCoEd_Click(object sender, EventArgs e)
        {
            GenderFilter = "Co-ed";
            ResetPillButtons();
            btnCoEd.CssClass = "selected";
            BindProperties();
        }
    }
}
