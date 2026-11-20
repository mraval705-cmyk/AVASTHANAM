using System;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Guest
{
    /// <summary>
    /// Shared login screen for students and owners (Figma frames 1:4257 / 20:123).
    /// The Student / Owner tabs decide which role is being signed in.
    /// Connected to SQL Server LocalDB via DbHelper.
    /// </summary>
    public partial class Login : Page
    {
        // The role chosen with the Student / Owner tabs.
        private string SelectedRole
        {
            get { return (string)(ViewState["Role"] ?? "Student"); }
            set { ViewState["Role"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // ?role=Owner opens the page with the Owner tab already selected
                // (used by the "Owner Login" footer link).
                string role = Request.QueryString["role"];
                SelectedRole = string.Equals(role, "Owner", StringComparison.OrdinalIgnoreCase)
                    ? "Owner"
                    : "Student";

                if (Request.QueryString["registered"] == "1")
                {
                    lblMessage.Text = "Account created successfully. Please sign in.";
                }
                else if (Request.QueryString["reset"] == "1")
                {
                    lblMessage.Text = "Password updated. Please sign in with your new password.";
                }
                else if (!string.IsNullOrEmpty(Request.QueryString["returnUrl"]))
                {
                    lblMessage.Text = "Please sign in to continue.";
                }

                RememberedLogin();
                ApplyRole();
            }
        }

        protected void btnStudent_Click(object sender, EventArgs e)
        {
            SelectedRole = "Student";
            ApplyRole();
        }

        protected void btnOwner_Click(object sender, EventArgs e)
        {
            SelectedRole = "Owner";
            ApplyRole();
        }

        // Updates the active tab, the sign-in button label and the demo button label
        // so the visible state always matches the selected role.
        private void ApplyRole()
        {
            btnStudent.CssClass = SelectedRole == "Student" ? "active" : string.Empty;
            btnOwner.CssClass = SelectedRole == "Owner" ? "active" : string.Empty;
            btnSignIn.Text = "Sign In as " + SelectedRole;
            btnDemo.Text = "Use Demo Account (" + SelectedRole.ToLower() + ")";

            txtEmail.Attributes["placeholder"] = SelectedRole == "Student"
                ? "arjun@ldce.ac.in"
                : "ramesh@gmail.com";
        }

        protected void btnSignIn_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            // 1. Authenticate with SQL Server database via DbHelper
            UserAccount user = DbHelper.AuthenticateUser(email, password, SelectedRole);

            // Fallback to in-memory collection if database query returned null
            if (user == null)
            {
                user = SampleData.Users.FirstOrDefault(u =>
                    string.Equals(u.Email, email, StringComparison.OrdinalIgnoreCase) &&
                    u.Password == password && u.Status == "Active");
            }

            // If still null, check if account exists in database to give a helpful message
            if (user == null)
            {
                UserAccount existing = DbHelper.GetUserByEmail(email) ??
                                       SampleData.Users.FirstOrDefault(u => string.Equals(u.Email, email, StringComparison.OrdinalIgnoreCase));
                if (existing != null)
                {
                    lblMessage.Text = "Incorrect password. Demo password is 'password123'.";
                }
                else
                {
                    lblMessage.Text = "No active account found with this email. Please check your credentials or register.";
                }
                return;
            }

            // 2. The account role must match the tab the user selected
            if (user.Role != SelectedRole)
            {
                lblMessage.Text = "This account is registered as " + user.Role +
                                  ". Please select the " + user.Role + " tab and try again.";
                return;
            }

            SetSession(user);
            StoreRememberMe(user);
            RedirectToRoleHome(user.Role);
        }

        protected void btnDemo_Click(object sender, EventArgs e)
        {
            // The demo button signs in as an active account of the currently selected role.
            UserAccount demo = SampleData.Users.FirstOrDefault(u =>
                u.Role == SelectedRole && u.Status == "Active");

            if (demo == null)
            {
                lblMessage.Text = "No demo " + SelectedRole + " account is available.";
                return;
            }

            SetSession(demo);
            RedirectToRoleHome(demo.Role);
        }

        // Opens the dedicated password-recovery page.
        protected void lnkForgot_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Guest/ForgotPassword.aspx");
        }

        private void RedirectToRoleHome(string role)
        {
            string returnUrl = Request.QueryString["returnUrl"];
            if (!string.IsNullOrEmpty(returnUrl))
            {
                Response.Redirect(returnUrl);
                return;
            }

            if (role == "Owner")
            {
                Response.Redirect("~/Owner/Dashboard.aspx");
            }
            else
            {
                Response.Redirect("~/Student/Home.aspx");
            }
        }

        // Store the signed-in user so other pages and the master pages can use it.
        private void SetSession(UserAccount user)
        {
            Session["UserName"] = user.FullName;
            Session["UserEmail"] = user.Email;
            Session["UserRole"] = user.Role;
            Session["UserPhone"] = user.Phone;
            Session["UserCollege"] = user.College;
        }

        // "Remember me" keeps only the email and role (never the password) in a cookie,
        // so the form can be pre-filled on the next visit.
        private void StoreRememberMe(UserAccount user)
        {
            HttpCookie cookie = new HttpCookie("AvasthanamRemember");

            if (chkRememberMe.Checked)
            {
                cookie["email"] = user.Email;
                cookie["role"] = user.Role;
                cookie.Expires = DateTime.Now.AddDays(30);
            }
            else
            {
                // Expire any previously remembered login.
                cookie.Expires = DateTime.Now.AddDays(-1);
            }

            Response.Cookies.Add(cookie);
        }

        // Pre-fills the form from the "remember me" cookie, if one exists.
        private void RememberedLogin()
        {
            HttpCookie cookie = Request.Cookies["AvasthanamRemember"];
            if (cookie == null)
            {
                return;
            }

            if (!string.IsNullOrEmpty(cookie["email"]))
            {
                txtEmail.Text = cookie["email"];
            }

            if (string.Equals(cookie["role"], "Owner", StringComparison.OrdinalIgnoreCase))
            {
                SelectedRole = "Owner";
            }
        }
    }
}
