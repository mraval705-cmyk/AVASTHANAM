using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class EditProperty : System.Web.UI.Page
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
                int.TryParse(Request.QueryString["id"], out id);
                property = SampleData.GetProperty(id);
                if (property == null)
                {
                    lblMessage.Text = "Property not found.";
                    btnSave.Enabled = false;
                    return;
                }

                // Ownership verification
                if (!string.Equals(property.OwnerName, OwnerName, StringComparison.OrdinalIgnoreCase))
                {
                    lblMessage.Text = "You do not have permission to edit this property.";
                    btnSave.Enabled = false;
                    return;
                }

                // Prefill the form with the current values.
                hfId.Value = property.Id.ToString();
                lblSubtitle.Text = "Update " + property.Name + " information.";
                txtName.Text = property.Name;
                txtCity.Text = property.City;
                txtArea.Text = property.Area;
                ddlType.SelectedValue = property.Type;
                ddlGender.SelectedValue = property.Gender;
                txtRent.Text = property.Rent.ToString("0");
                txtDeposit.Text = property.Deposit.ToString("0");
                txtFacilities.Text = property.Facilities == null ? "" : string.Join(", ", property.Facilities);
                txtDescription.Text = property.Description;
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int id;
            int.TryParse(hfId.Value, out id);
            property = SampleData.GetProperty(id);
            if (property == null)
            {
                lblMessage.Text = "Property not found.";
                return;
            }

            if (!string.Equals(property.OwnerName, OwnerName, StringComparison.OrdinalIgnoreCase))
            {
                lblMessage.Text = "You do not have permission to edit this property.";
                return;
            }

            decimal rent;
            if (!decimal.TryParse(txtRent.Text.Trim(), out rent))
            {
                lblMessage.Text = "Please enter a valid rent amount.";
                return;
            }
            decimal deposit;
            decimal.TryParse(txtDeposit.Text.Trim(), out deposit);

            property.Name = txtName.Text.Trim();
            property.City = txtCity.Text.Trim();
            property.Area = txtArea.Text.Trim();
            property.Address = txtArea.Text.Trim() + ", " + txtCity.Text.Trim();
            property.Type = ddlType.SelectedValue;
            property.Gender = ddlGender.SelectedValue;
            property.Rent = rent;
            property.Deposit = deposit;
            property.Description = txtDescription.Text.Trim();
            property.Facilities = txtFacilities.Text
                .Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries)
                .Select(f => f.Trim())
                .Where(f => f.Length > 0)
                .ToList();

            try
            {
                AVASTHANAM.DataAccess.DbHelper.UpdateProperty(property);
            }
            catch { }

            lblSubtitle.Text = "Update " + property.Name + " information.";
            lblMessage.Text = "Property updated successfully.";
        }
    }
}
