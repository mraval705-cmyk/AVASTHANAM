using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    public partial class Owners : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Bind();
            }
        }

        // Collection + LINQ filtering (requirement).
        private void Bind()
        {
            List<UserAccount> list = DbHelper.GetUsersByRole("Owner");
            if (list == null || list.Count == 0)
            {
                list = SampleData.GetUsers("Owner");
            }

            if (!string.IsNullOrEmpty(txtSearch.Text))
            {
                list = list.Where(u => u.FullName.ToLower().Contains(txtSearch.Text.ToLower())).ToList();
            }

            rptOwners.DataSource = list;
            rptOwners.DataBind();
            litCount.Text = list.Count.ToString();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            Bind();
        }

        // Block or unblock an owner account with database persistence.
        protected void rptOwners_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            UserAccount user = SampleData.Users.FirstOrDefault(x => x.Id == id);

            if (user != null)
            {
                user.Status = user.Status == "Active" ? "Blocked" : "Active";
                DbHelper.SetUserStatus(id, user.Status);
                lblMessage.Text = "Owner status updated.";
            }

            Bind();
        }
    }
}
