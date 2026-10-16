using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Profile page: loads the student profile and saves the edited details to database.
    public partial class Profile : Page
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
            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        // Copy the user into the form.
        private void LoadProfile()
        {
            UserAccount user = DbHelper.GetUserByEmail(StudentEmail) ??
                               SampleData.Users.FirstOrDefault(u => u.Email == StudentEmail);
            if (user == null)
            {
                lblMessage.Text = "Student account was not found.";
                return;
            }

            txtFullName.Text = user.FullName;
            txtEmail.Text = user.Email;
            txtPhone.Text = user.Phone;
            txtCity.Text = user.City;
            txtCollege.Text = user.College;
            txtCourse.Text = user.Course;

            // Header avatar block.
            lblHeroName.Text = user.FullName;
            lblHeroCollege.Text = user.College;
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                lblMessage.Text = "Please fix the highlighted fields.";
                return;
            }

            string fullName = txtFullName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string city = txtCity.Text.Trim();
            string college = txtCollege.Text.Trim();
            string course = txtCourse.Text.Trim();

            // 1. Update in SQL Server database via DbHelper
            DbHelper.UpdateUserProfile(StudentEmail, fullName, phone, college, course, city, null);

            // 2. Synchronize active session so headers, bookings, and reviews reflect the updated identity
            Session["UserName"] = fullName;
            Session["UserPhone"] = phone;
            Session["UserCollege"] = college;

            lblHeroName.Text = fullName;
            lblHeroCollege.Text = college;

            lblMessage.Text = "Profile saved successfully.";
        }
    }
}
