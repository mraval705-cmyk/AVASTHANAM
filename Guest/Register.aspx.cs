using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Guest
{
    /// <summary>
    /// Registration screen for both roles (Figma frames 1:4501 and 1:4630).
    /// The Student / Owner cards swap the role-specific fields.
    /// Connected to SQL Server LocalDB via DbHelper.
    /// </summary>
    public partial class Register : Page
    {
        // The role chosen with the Student / Owner cards.
        private string SelectedRole
        {
            get { return (string)(ViewState["Role"] ?? "Student"); }
            set { ViewState["Role"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string role = Request.QueryString["role"];
                SelectedRole = string.Equals(role, "Owner", StringComparison.OrdinalIgnoreCase)
                    ? "Owner"
                    : "Student";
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

        // Highlights the chosen card and shows the matching set of fields.
        private void ApplyRole()
        {
            btnStudent.CssClass = SelectedRole == "Student" ? "active" : string.Empty;
            btnOwner.CssClass = SelectedRole == "Owner" ? "active" : string.Empty;
            pnlStudent.Visible = SelectedRole == "Student";
            pnlOwner.Visible = SelectedRole == "Owner";
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // Validators first, then the extra server-side checks.
            if (!Page.IsValid)
            {
                lblMessage.Text = "Please fix the highlighted fields and try again.";
                return;
            }

            string email = txtEmail.Text.Trim();

            // Check if email already registered in DB or in-memory
            if (DbHelper.GetUserByEmail(email) != null ||
                SampleData.Users.Any(u => string.Equals(u.Email, email, StringComparison.OrdinalIgnoreCase)))
            {
                lblMessage.Text = "An account with this email already exists.";
                return;
            }

            if (txtPassword.Text.Length < 8)
            {
                lblMessage.Text = "Password must be at least 8 characters long.";
                return;
            }

            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                lblMessage.Text = "The two passwords do not match.";
                return;
            }

            // Build the account with the fields that belong to the selected role.
            UserAccount user = new UserAccount
            {
                FullName = txtFullName.Text.Trim(),
                Email = email,
                Phone = txtPhone.Text.Trim(),
                Password = txtPassword.Text,
                Role = SelectedRole,
                Status = "Active",
                JoinedOn = DateTime.Now,
                PropertyCount = 0
            };

            if (SelectedRole == "Owner")
            {
                user.BusinessName = txtBusiness.Text.Trim();
                user.City = ddlOwnerCity.SelectedValue;
            }
            else
            {
                user.College = txtCollege.Text.Trim();
                user.Course = txtCourse.Text.Trim();
                user.City = ddlStudentCity.SelectedValue;
            }

            // 1. Insert into SQL Server LocalDB via DbHelper
            bool dbSuccess = DbHelper.RegisterUser(user);

            // 2. Also ensure in-memory sample collection has the account
            if (!SampleData.Users.Any(u => string.Equals(u.Email, user.Email, StringComparison.OrdinalIgnoreCase)))
            {
                int newId = SampleData.Users.Count == 0 ? 1 : SampleData.Users.Max(u => u.Id) + 1;
                user.Id = newId;
                SampleData.Users.Add(user);
            }

            // Send the new user to sign-in with the matching tab pre-selected.
            Response.Redirect("Login.aspx?registered=1&role=" + SelectedRole);
        }
    }
}
