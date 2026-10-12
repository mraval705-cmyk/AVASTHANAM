using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AVASTHANAM.Admin
{
    public partial class Settings : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSettings();
            }
        }

        // Show current settings (kept in Session for this demo).
        private void LoadSettings()
        {
            string siteName = Convert.ToString(Session["SiteName"]);
            string contactEmail = Convert.ToString(Session["ContactEmail"]);

            txtSiteName.Text = string.IsNullOrEmpty(siteName) ? "Avasthanam" : siteName;
            txtContactEmail.Text = string.IsNullOrEmpty(contactEmail) ? "admin@avasthanam.com" : contactEmail;
            chkMaintenance.Checked = Session["Maintenance"] != null && (bool)Session["Maintenance"];
            chkAutoVerify.Checked = Session["AutoVerify"] != null && (bool)Session["AutoVerify"];
        }

        // Server-side validation before saving.
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                Session["SiteName"] = txtSiteName.Text.Trim();
                Session["ContactEmail"] = txtContactEmail.Text.Trim();
                Session["Maintenance"] = chkMaintenance.Checked;
                Session["AutoVerify"] = chkAutoVerify.Checked;
                lblMessage.Text = "Settings saved successfully.";
            }
        }
    }
}
