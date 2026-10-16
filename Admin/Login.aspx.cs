using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    /// <summary>
    /// Standalone admin sign-in (Figma frame 3:11416). It uses the shared
    /// authentication layout so the admin sidebar is not shown here.
    /// Connected to SQL Server LocalDB via DbHelper.
    /// </summary>
    public partial class Login : Page
    {
        private const string AdminEmail = "admin@avasthanam.com";
        private const string AdminPassword = "admin123";

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            // Check SQL Server database first via DbHelper
            UserAccount dbUser = DbHelper.AuthenticateUser(email, password, "Admin");
            if (dbUser != null && string.Equals(dbUser.Role, "Admin", StringComparison.OrdinalIgnoreCase))
            {
                Session["AdminEmail"] = dbUser.Email;
                Session["UserName"] = dbUser.FullName;
                Session["UserRole"] = "Admin";
                Response.Redirect("~/Admin/Dashboard.aspx");
                return;
            }

            // Accept the Figma demo admin credentials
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
                lblMessage.Text = "Invalid email or password. Default demo admin password is 'admin123'.";
            }
        }

        protected void lnkForgot_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "Please contact the platform administrator to reset this account.";
        }
    }
}
