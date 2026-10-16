using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AVASTHANAM.Student
{
    // Contact page: a validated message form (demo only, nothing is emailed).
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            // Server side validation in addition to the validator controls.
            if (!Page.IsValid)
            {
                lblMessage.Text = "Please fix the highlighted fields.";
                return;
            }

            lblMessage.Text = "Thank you, " + txtName.Text + ". Your message has been received.";

            // Clear the form after a successful send.
            txtName.Text = "";
            txtEmail.Text = "";
            ddlSubject.ClearSelection();
            txtMessage.Text = "";
        }
    }
}
