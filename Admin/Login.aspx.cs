using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AVASTHANAM.Admin
{
    /// <summary>
    /// Standalone admin sign-in (Figma frame 3:11416). It uses the shared
    /// authentication layout so the admin sidebar is not shown here.
    /// </summary>
    public partial class Login : Page
    {
        // Demo admin account (this project has no database).
        private const string AdminEmail = "admin@avasthanam.com";
        private const string AdminPassword = "admin123";

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // Server-side validation (the validators also run on the client).
            if (!Page.IsValid)
            {
                return;
            }

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            // Accept the Figma sample address too, so the placeholder works as documented.
            bool emailOk = email.Equals(AdminEmail, StringComparison.OrdinalIgnoreCase)
                        || email.Equals("admin@avasthanam.in", StringComparison.OrdinalIgnoreCase);

            if (emailOk && password == AdminPassword)
            {
                Session["AdminEmail"] = email;
                Session["UserName"] = "Admin User";
                Session["UserRole"] = "Admin";
                Response.Redirect("~/Admin/Dashboard.aspx");
            }
            else
            {
                lblMessage.Text = "Invalid email or password.";
            }
        }

        protected void lnkForgot_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "Please contact the platform administrator to reset this account.";
        }
    }
}
