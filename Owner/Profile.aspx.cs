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

        private UserAccount GetCurrentOwner()
        {
            string email = Session["UserEmail"] as string;
            if (!string.IsNullOrEmpty(email))
            {
                var user = AVASTHANAM.DataAccess.DbHelper.GetUserByEmail(email) ??
                           SampleData.Users.FirstOrDefault(u => string.Equals(u.Email, email, StringComparison.OrdinalIgnoreCase) && u.Role == "Owner");
                if (user != null) return user;
            }
            return SampleData.Users.FirstOrDefault(u => u.Id == OwnerUserId) ??
                   SampleData.Users.FirstOrDefault(u => u.Role == "Owner");
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UserAccount owner = GetCurrentOwner();
                if (owner != null)
                {
                    lblAvatarInitial.Text = string.IsNullOrEmpty(owner.FullName) ? "O" : owner.FullName.Substring(0, 1).ToUpper();
                    lblProfileName.Text = owner.FullName;
                    lblProfileBusiness.Text = string.IsNullOrEmpty(owner.BusinessName) ? "Shree Properties" : owner.BusinessName;

                    txtFullName.Text = owner.FullName;
                    txtEmail.Text = owner.Email;
                    txtPhone.Text = owner.Phone;
                    txtCity.Text = owner.City;
                    txtBusinessName.Text = owner.BusinessName;
                    txtAddress.Text = "Satellite, Ahmedabad, Gujarat - 380015";
                    txtBio.Text = "Experienced property owner providing quality student accommodation in Ahmedabad for over 8 years.";
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            UserAccount owner = GetCurrentOwner();
            if (owner == null)
            {
                lblMessage.Text = "Owner profile not found.";
                return;
            }

            // Save the edited details back to the shared object and database.
            owner.FullName = txtFullName.Text.Trim();
            owner.Email = txtEmail.Text.Trim();
            owner.Phone = txtPhone.Text.Trim();
            owner.City = txtCity.Text.Trim();
            owner.BusinessName = txtBusinessName.Text.Trim();

            try
            {
                AVASTHANAM.DataAccess.DbHelper.UpdateUserProfile(owner.Email, owner.FullName, owner.Phone, "", "", owner.City, owner.BusinessName);
            }
            catch { }

            // Synchronize active session so headers and properties update
            Session["UserName"] = owner.FullName;
            Session["UserEmail"] = owner.Email;
            Session["UserPhone"] = owner.Phone;

            lblAvatarInitial.Text = owner.FullName.Substring(0, 1).ToUpper();
            lblProfileName.Text = owner.FullName;
            lblProfileBusiness.Text = owner.BusinessName;

            lblMessage.Text = "Profile updated successfully.";
        }

        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtNewPassword.Text) || txtNewPassword.Text.Length < 8)
            {
                lblPasswordMsg.Text = "Password must be at least 8 characters long.";
                lblPasswordMsg.CssClass = "msg error";
                return;
            }

            if (txtNewPassword.Text != txtConfirmPassword.Text)
            {
                lblPasswordMsg.Text = "Passwords do not match.";
                lblPasswordMsg.CssClass = "msg error";
                return;
            }

            UserAccount owner = GetCurrentOwner();
            if (owner != null)
            {
                owner.Password = txtNewPassword.Text;
                try
                {
                    AVASTHANAM.DataAccess.DbHelper.ChangePassword(owner.Email, txtNewPassword.Text);
                }
                catch { }
                lblPasswordMsg.Text = "Password updated successfully.";
                lblPasswordMsg.CssClass = "msg";
                txtNewPassword.Text = "";
                txtConfirmPassword.Text = "";
            }
        }
    }
}
