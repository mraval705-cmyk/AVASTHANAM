using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    public partial class Properties : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCities();
                BindProperties();
            }
        }

        // Build the city filter from the shared sample data.
        private void LoadCities()
        {
            ddlCity.Items.Clear();
            ddlCity.Items.Add(new ListItem("All Cities", ""));

            foreach (string city in SampleData.Properties.Select(p => p.City).Distinct().OrderBy(c => c))
            {
                ddlCity.Items.Add(new ListItem(city, city));
            }
        }

        // Collection + custom PropertyFilter delegate used as a real filter rule (College OOP requirement).
        private void BindProperties()
        {
            string city = ddlCity.SelectedValue;
            string status = ddlStatus.SelectedValue;

            PropertyFilter filter = delegate(Property p)
            {
                bool ok = true;
                if (!string.IsNullOrEmpty(city)) ok = ok && p.City == city;
                if (!string.IsNullOrEmpty(status)) ok = ok && p.StatusText == status;
                return ok;
            };

            List<Property> list = SampleData.FilterProperties(filter);

            rptProperties.DataSource = list;
            rptProperties.DataBind();
            litCount.Text = list.Count.ToString();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            BindProperties();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlCity.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;
            BindProperties();
        }

        // Approve / activate / deactivate / delete a listing with DB sync.
        protected void rptProperties_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Property property = SampleData.GetProperty(id);

            if (property == null)
            {
                lblMessage.Text = "Property not found.";
                return;
            }

            if (e.CommandName == "approve")
            {
                property.IsVerified = true;
                DbHelper.SetPropertyVerified(id, true);
                lblMessage.Text = property.Name + " approved.";
            }
            else if (e.CommandName == "toggle")
            {
                property.IsActive = !property.IsActive;
                DbHelper.SetPropertyActive(id, property.IsActive);
                lblMessage.Text = property.Name + (property.IsActive ? " activated." : " deactivated.");
            }
            else if (e.CommandName == "delete")
            {
                DbHelper.DeleteProperty(id);
                SampleData.Properties.Remove(property);
                lblMessage.Text = property.Name + " deleted.";
            }

            BindProperties();
        }
    }
}
