using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Guest
{
    /// <summary>
    /// Simple in-memory password recovery for the demo project.
    /// Step 1 checks the email exists, step 2 lets the user choose a new password.
    /// </summary>
    public partial class ForgotPassword : Page
    {
        // The email being reset, remembered between the two steps.
        private string EmailToReset
        {
            get { return (string)(ViewState["EmailToReset"] ?? string.Empty); }
            set { ViewState["EmailToReset"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlRequest.Visible = true;
                pnlReset.Visible = false;
            }
        }

        protected void btnRequest_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string email = txtEmail.Text.Trim();
            UserAccount user = SampleData.Users.FirstOrDefault(u =>
                string.Equals(u.Email, email, StringComparison.OrdinalIgnoreCase));

            if (user == null)
            {
                lblMessage.Text = "No account was found with that email address.";
                return;
            }

            // Email verified - move to the new-password step.
            EmailToReset = user.Email;
            pnlRequest.Visible = false;
            pnlReset.Visible = true;
            lblMessage.Text = "Email verified. Choose a new password for " + user.Email + ".";
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            if (txtNewPassword.Text.Length < 8)
            {
                lblMessage.Text = "Password must be at least 8 characters long.";
                return;
            }

            UserAccount user = SampleData.Users.FirstOrDefault(u =>
                string.Equals(u.Email, EmailToReset, StringComparison.OrdinalIgnoreCase));

            if (user == null)
            {
                lblMessage.Text = "The reset session expired. Please start again.";
                pnlRequest.Visible = true;
                pnlReset.Visible = false;
                return;
            }

            // Update the password in database and memory, then send the user back to the sign-in page.
            user.Password = txtNewPassword.Text;
            try
            {
                AVASTHANAM.DataAccess.DbHelper.ChangePassword(user.Email, txtNewPassword.Text);
            }
            catch { }
            Response.Redirect("Login.aspx?reset=1");
        }
    }
}
