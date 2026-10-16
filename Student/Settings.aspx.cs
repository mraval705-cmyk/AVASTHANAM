using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Settings page: change password plus notification preferences.
    // Connected to SQL Server database via DbHelper.
    public partial class Settings : Page
    {
        private string StudentEmail
        {
            get
            {
                string email = Session["UserEmail"] as string;
                return !string.IsNullOrEmpty(email) ? email : "arjun@ldce.ac.in";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        // Update Password form (Change Password section).
        protected void btnPassword_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                lblMessage.Text = "Please fix the highlighted fields.";
                return;
            }

            // Extra server side rule: the two new passwords must match.
            if (txtNew.Text != txtConfirm.Text)
            {
                lblMessage.Text = "The new passwords do not match.";
                return;
            }

            if (txtNew.Text.Length < 8)
            {
                lblMessage.Text = "New password must be at least 8 characters long.";
                return;
            }

            // Verify current password against database / sample data
            UserAccount user = DbHelper.GetUserByEmail(StudentEmail) ??
                               SampleData.Users.FirstOrDefault(u => u.Email == StudentEmail);

            if (user != null && !string.IsNullOrEmpty(user.Password) && user.Password != txtCurrent.Text)
            {
                lblMessage.Text = "Current password is incorrect.";
                return;
            }

            // Update in SQL Server Database via DbHelper
            DbHelper.ChangePassword(StudentEmail, txtNew.Text);

            lblMessage.Text = "Password updated successfully.";

            txtCurrent.Text = "";
            txtNew.Text = "";
            txtConfirm.Text = "";
        }

        // Notification Preferences section.
        protected void btnSavePrefs_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "Preferences saved. Email notifications: "
                + (chkEmail.Checked ? "on" : "off")
                + ", Request status updates: "
                + (chkStatus.Checked ? "on" : "off")
                + ", New properties: "
                + (chkNewProps.Checked ? "on" : "off") + ".";
        }
    }
}
