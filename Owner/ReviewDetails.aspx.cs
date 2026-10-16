using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class ReviewDetails : System.Web.UI.Page
    {
        private string OwnerName
        {
            get
            {
                string name = Session["UserName"] as string;
                return !string.IsNullOrEmpty(name) ? name : "Rameshbhai Patel";
            }
        }

        private Review review;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id;
                int.TryParse(Request.QueryString["id"], out id);
                review = SampleData.Reviews.FirstOrDefault(r => r.Id == id);
                BindReview();
            }
        }

        private void BindReview()
        {
            if (review == null)
            {
                lblTitle.Text = "Review not found";
                btnSend.Enabled = false;
                return;
            }

            Property prop = SampleData.Properties.FirstOrDefault(p => p.Name == review.PropertyName);
            if (prop != null && !string.Equals(prop.OwnerName, OwnerName, StringComparison.OrdinalIgnoreCase))
            {
                lblTitle.Text = "Access Denied";
                lblMessage.Text = "You do not have permission to view or reply to this review.";
                btnSend.Enabled = false;
                return;
            }

            lblTitle.Text = "Review Details";
            lblProperty.Text = review.PropertyName;
            lblInitial.Text = review.Initial;
            lblStudentName.Text = review.StudentName;
            lblCollege.Text = review.College;
            lblDate.Text = review.DateText;
            lblStars.Text = review.Stars;
            lblComment.Text = review.Comment;

            // Show the existing reply if one was written before.
            if (!string.IsNullOrEmpty(review.OwnerReply))
            {
                txtReply.Text = review.OwnerReply;
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int id;
            int.TryParse(Request.QueryString["id"], out id);
            review = SampleData.Reviews.FirstOrDefault(r => r.Id == id);
            if (review == null)
            {
                lblMessage.Text = "Review not found.";
                return;
            }

            // Save the owner's reply on the shared Review object and database.
            review.OwnerReply = txtReply.Text.Trim();
            try
            {
                AVASTHANAM.DataAccess.DbHelper.UpdateReviewReply(id, review.OwnerReply);
            }
            catch { }
            lblMessage.Text = "Reply sent successfully.";
        }
    }
}
