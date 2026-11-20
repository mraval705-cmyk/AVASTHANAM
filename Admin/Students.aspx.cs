using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    public partial class Students : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Bind();
            }
        }

        // Collections + LINQ filtering (requirement).
        private void Bind()
        {
            List<UserAccount> list = DbHelper.GetUsersByRole("Student");
            if (list == null || list.Count == 0)
            {
                list = SampleData.GetUsers("Student");
            }

            if (!string.IsNullOrEmpty(txtSearch.Text))
            {
                list = list.Where(u => u.FullName.ToLower().Contains(txtSearch.Text.ToLower())).ToList();
            }

            rptStudents.DataSource = list;
            rptStudents.DataBind();
            litCount.Text = list.Count.ToString();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            Bind();
        }

        // Block or unblock a student account with database persistence.
        protected void rptStudents_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            UserAccount user = SampleData.Users.FirstOrDefault(x => x.Id == id);

            if (user != null)
            {
                user.Status = user.Status == "Active" ? "Blocked" : "Active";
                DbHelper.SetUserStatus(id, user.Status);
                lblMessage.Text = "Student status updated.";
            }

            Bind();
        }
    }
}
