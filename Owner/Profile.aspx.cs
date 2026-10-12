using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class Profile : System.Web.UI.Page
    {
        // Id of the demo owner account in SampleData.Users.
        private const int OwnerUserId = 101;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UserAccount owner = SampleData.Users.FirstOrDefault(u => u.Id == OwnerUserId);
                if (owner != null)
                {
                    // Prefill the form from the shared user list.
                    txtFullName.Text = owner.FullName;
                    txtEmail.Text = owner.Email;
                    txtPhone.Text = owner.Phone;
                    txtCity.Text = owner.City;
                    txtBusinessName.Text = owner.BusinessName;
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            UserAccount owner = SampleData.Users.FirstOrDefault(u => u.Id == OwnerUserId);
            if (owner == null)
            {
                lblMessage.Text = "Owner profile not found.";
                return;
            }

            // Save the edited details back to the shared object.
            owner.FullName = txtFullName.Text.Trim();
            owner.Email = txtEmail.Text.Trim();
            owner.Phone = txtPhone.Text.Trim();
            owner.City = txtCity.Text.Trim();
            owner.BusinessName = txtBusinessName.Text.Trim();

            lblMessage.Text = "Profile updated successfully.";
        }
    }
}
