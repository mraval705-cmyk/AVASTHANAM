using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class Settings : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            // Extra server side check the validators cannot express.
            if (txtNewPassword.Text.Length < 6)
            {
                lblMessage.Text = "Password must be at least 6 characters long.";
                return;
            }

            string email = Session["UserEmail"] as string;
            if (string.IsNullOrEmpty(email)) email = "ramesh@shreeproperties.in";

            try
            {
                AVASTHANAM.DataAccess.DbHelper.ChangePassword(email, txtNewPassword.Text.Trim());
                lblMessage.Text = "Settings and password updated successfully.";
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error updating settings: " + ex.Message;
            }

            txtCurrentPassword.Text = "";
            txtNewPassword.Text = "";
            txtConfirmPassword.Text = "";
        }
    }
}
