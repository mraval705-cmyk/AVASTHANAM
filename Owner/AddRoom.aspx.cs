using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class AddRoom : System.Web.UI.Page
    {
        // Demo owner used across all Owner pages.
        private const string OwnerName = "Rameshbhai Patel";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProperties();
            }
        }

        private void BindProperties()
        {
            // Custom delegate (PropertyFilter) + SampleData.FilterProperties.
            PropertyFilter ownerFilter = delegate (Property p) { return p.OwnerName == OwnerName; };
            ddlProperty.DataSource = SampleData.FilterProperties(ownerFilter);
            ddlProperty.DataTextField = "Name";
            ddlProperty.DataValueField = "Id";
            ddlProperty.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }
            if (ddlProperty.Items.Count == 0)
            {
                lblMessage.Text = "No property available. Please add a property first.";
                return;
            }

            int capacity;
            if (!int.TryParse(txtCapacity.Text.Trim(), out capacity) || capacity <= 0)
            {
                lblMessage.Text = "Please enter a valid capacity.";
                return;
            }
            decimal rent;
            if (!decimal.TryParse(txtRent.Text.Trim(), out rent))
            {
                lblMessage.Text = "Please enter a valid rent amount.";
                return;
            }

            int propertyId = Convert.ToInt32(ddlProperty.SelectedValue);
            Property property = SampleData.GetProperty(propertyId);
            int newId = SampleData.Rooms.Count == 0 ? 1 : SampleData.Rooms.Max(r => r.Id) + 1;

            SampleData.Rooms.Add(new Room
            {
                Id = newId,
                PropertyId = propertyId,
                PropertyName = property == null ? "" : property.Name,
                Number = txtNumber.Text.Trim(),
                Type = ddlType.SelectedValue,
                Capacity = capacity,
                Occupied = 0,
                Rent = rent,
                Status = ddlStatus.SelectedValue
            });

            lblMessage.Text = "Room added successfully.";
        }
    }
}
