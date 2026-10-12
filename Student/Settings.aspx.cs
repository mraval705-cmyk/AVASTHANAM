using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AVASTHANAM.Student
{
    // Settings page: change password plus notification preferences (demo only).
    public partial class Settings : Page
    {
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

            // Demo only: no real password store is updated.
            lblMessage.Text = "Password updated (demo).";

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
