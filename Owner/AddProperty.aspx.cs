using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class AddProperty : System.Web.UI.Page
    {
        // Demo owner used across all Owner pages.
        private const string OwnerName = "Rameshbhai Patel";

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            // Server side validation (validators run before this handler).
            if (!Page.IsValid)
            {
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

            int newId = SampleData.Properties.Count == 0 ? 1 : SampleData.Properties.Max(p => p.Id) + 1;

            // Facilities are typed as a comma separated list.
            List<string> facilities = txtFacilities.Text
                .Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries)
                .Select(f => f.Trim())
                .Where(f => f.Length > 0)
                .ToList();

            SampleData.Properties.Add(new Property
            {
                Id = newId,
                Name = txtName.Text.Trim(),
                City = txtCity.Text.Trim(),
                Area = txtArea.Text.Trim(),
                Address = txtArea.Text.Trim() + ", " + txtCity.Text.Trim(),
                Type = ddlType.SelectedValue,
                Gender = ddlGender.SelectedValue,
                Rent = rent,
                Deposit = deposit,
                IsActive = true,
                IsVerified = false,
                OwnerName = OwnerName,
                Description = txtDescription.Text.Trim(),
                ImageClass = "r1",
                Rating = 0,
                ReviewCount = 0,
                Facilities = facilities
            });

            lblMessage.Text = "Property added successfully.";
        }
    }
}
