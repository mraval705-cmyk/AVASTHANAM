using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Profile page: loads the demo student and saves the edited details.
    public partial class Profile : Page
    {
        private const string StudentEmail = "arjun@ldce.ac.in";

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
            UserAccount user = SampleData.Users.FirstOrDefault(u => u.Email == StudentEmail);
            if (user == null)
            {
                lblMessage.Text = "Demo student account was not found.";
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

            UserAccount user = SampleData.Users.FirstOrDefault(u => u.Email == StudentEmail);
            if (user == null)
            {
                lblMessage.Text = "Demo student account was not found.";
                return;
            }

            // Save the values back to the shared user list.
            user.FullName = txtFullName.Text;
            user.Email = txtEmail.Text;
            user.Phone = txtPhone.Text;
            user.City = txtCity.Text;
            user.College = txtCollege.Text;
            user.Course = txtCourse.Text;

            lblHeroName.Text = user.FullName;
            lblHeroCollege.Text = user.College;

            lblMessage.Text = "Profile saved successfully.";
        }
    }
}
