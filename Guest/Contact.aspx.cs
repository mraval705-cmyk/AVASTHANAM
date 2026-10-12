using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AVASTHANAM.Guest
{
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Text = string.Empty;
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            // Server-side validation in addition to the validator controls.
            if (!Page.IsValid)
            {
                lblMessage.Text = "Please fix the highlighted fields and try again.";
                return;
            }

            if (txtMessage.Text.Trim().Length < 10)
            {
                lblMessage.Text = "Please describe your query in a little more detail.";
                return;
            }

            lblMessage.Text = "Thank you " + txtName.Text.Trim() + "! Your \"" +
                ddlSubject.SelectedItem.Text + "\" message has been sent. We will reply to " +
                txtEmail.Text.Trim() + " soon.";

            // Clear the form after a successful send.
            txtName.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtPhone.Text = string.Empty;
            ddlSubject.ClearSelection();
            txtMessage.Text = string.Empty;
        }
    }
}
