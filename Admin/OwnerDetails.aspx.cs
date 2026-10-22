using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    public partial class OwnerDetails : Page
    {
        // Reads the owner id from the query string (?id=101).
        private int OwnerId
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
                BindOwner();
            }
        }

        private void BindOwner()
        {
            UserAccount owner = SampleData.Users.FirstOrDefault(u => u.Id == OwnerId && u.Role == "Owner");

            if (owner == null)
            {
                lblMessage.Text = "Owner not found.";
                btnToggle.Enabled = false;
                return;
            }

            litName.Text = owner.FullName;
            lblStatus.Text = owner.Status;
            lblStatus.CssClass = "badge " + owner.StatusClass;
            lblEmail.Text = owner.Email;
            lblPhone.Text = owner.Phone;
            lblBusiness.Text = owner.BusinessName;
            lblCity.Text = owner.City;
            lblPropertyCount.Text = owner.PropertyCount.ToString();
            lblJoined.Text = owner.JoinedText;
            btnToggle.Text = owner.Status == "Active" ? "Block Owner" : "Unblock Owner";
        }

        // Block / unblock from the details page.
        protected void btnToggle_Click(object sender, EventArgs e)
        {
            UserAccount owner = SampleData.Users.FirstOrDefault(u => u.Id == OwnerId && u.Role == "Owner");
            if (owner != null)
            {
                owner.Status = owner.Status == "Active" ? "Blocked" : "Active";
                try
                {
                    AVASTHANAM.DataAccess.DbHelper.SetUserStatus(OwnerId, owner.Status);
                }
                catch { }
                lblMessage.Text = "Owner status updated.";
            }

            BindOwner();
        }
    }
}
