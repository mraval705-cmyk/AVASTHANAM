using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Explore page: filter the shared property list and show the results.
    public partial class Explore : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProperties();
            }
        }

        // Reads the filters and rebinds the results.
        private void BindProperties()
        {
            decimal minRent = 0;
            decimal maxRent = 0;
            decimal.TryParse(txtMinRent.Text, out minRent);
            decimal.TryParse(txtMaxRent.Text, out maxRent);

            // SampleData.SearchProperties uses the custom PropertyFilter delegate.
            List<Property> list = SampleData.SearchProperties(
                ddlCity.SelectedValue,
                ddlType.SelectedValue,
                ddlGender.SelectedValue,
                minRent,
                maxRent,
                false);

            // Facility filter: keep properties offering every selected facility.
            List<string> required = cblFacilities.Items.Cast<ListItem>()
                .Where(i => i.Selected)
                .Select(i => i.Value)
                .ToList();

            if (required.Count > 0)
            {
                list = list.Where(p => p.Facilities != null && required.All(f => p.Facilities.Contains(f))).ToList();
            }

            // Comparison<T> delegate sorts the results by rent (lowest first).
            Comparison<Property> byRent = delegate (Property a, Property b)
            {
                return a.Rent.CompareTo(b.Rent);
            };
            list = SampleData.SortProperties(list, byRent);

            rptProperties.DataSource = list;
            rptProperties.DataBind();

            lblCount.Text = list.Count + " accommodation" + (list.Count == 1 ? "" : "s") + " found";
        }

        // Returns the verified badge text for the repeater.
        protected string VerifiedBadge(object isVerified)
        {
            return (isVerified != null && Convert.ToBoolean(isVerified)) ? "\u2605 Verified" : "";
        }

        protected void btnApply_Click(object sender, EventArgs e)
        {
            BindProperties();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlCity.ClearSelection();
            ddlType.ClearSelection();
            ddlGender.ClearSelection();
            txtMinRent.Text = "";
            txtMaxRent.Text = "";
            foreach (ListItem item in cblFacilities.Items)
            {
                item.Selected = false;
            }
            BindProperties();
        }
    }
}
