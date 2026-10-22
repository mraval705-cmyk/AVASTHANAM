using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    public partial class StudentDetails : Page
    {
        // Reads the student id from the query string (?id=1).
        private int StudentId
        {
            get
            {
                int id;
                return int.TryParse(Request.QueryString["id"], out id) ? id : 0;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindStudent();
            }
        }

        private void BindStudent()
        {
            UserAccount student = SampleData.Users.FirstOrDefault(u => u.Id == StudentId && u.Role == "Student");

            if (student == null)
            {
                lblMessage.Text = "Student not found.";
                btnToggle.Enabled = false;
                return;
            }

            litName.Text = student.FullName;
            lblStatus.Text = student.Status;
            lblStatus.CssClass = "badge " + student.StatusClass;
            lblEmail.Text = student.Email;
            lblPhone.Text = student.Phone;
            lblCollege.Text = student.College;
            lblCourse.Text = student.Course;
            lblCity.Text = student.City;
            lblJoined.Text = student.JoinedText;
            btnToggle.Text = student.Status == "Active" ? "Block Student" : "Unblock Student";
        }

        // Block / unblock from the details page.
        protected void btnToggle_Click(object sender, EventArgs e)
        {
            UserAccount student = SampleData.Users.FirstOrDefault(u => u.Id == StudentId && u.Role == "Student");
            if (student != null)
            {
                student.Status = student.Status == "Active" ? "Blocked" : "Active";
                try
                {
                    AVASTHANAM.DataAccess.DbHelper.SetUserStatus(StudentId, student.Status);
                }
                catch { }
                lblMessage.Text = "Student status updated.";
            }

            BindStudent();
        }
    }
}
