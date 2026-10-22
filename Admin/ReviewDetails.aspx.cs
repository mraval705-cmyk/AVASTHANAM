using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    public partial class ReviewDetails : Page
    {
        // Reads the review id from the query string (?id=1).
        private int ReviewId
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
                BindReview();
            }
        }

        private void BindReview()
        {
            Review review = SampleData.Reviews.FirstOrDefault(r => r.Id == ReviewId);

            if (review == null)
            {
                lblMessage.Text = "Review not found.";
                btnRemove.Enabled = false;
                return;
            }

            litStudent.Text = review.StudentName;
            lblStars.Text = review.Stars;
            lblProperty.Text = review.PropertyName;
            lblCollege.Text = review.College;
            lblRating.Text = review.Rating.ToString() + " / 5";
            lblDate.Text = review.DateText;
            lblComment.Text = review.Comment;
            lblOwnerReply.Text = string.IsNullOrEmpty(review.OwnerReply) ? "No reply yet." : review.OwnerReply;
        }

        // Remove this review from the shared list.
        protected void btnRemove_Click(object sender, EventArgs e)
        {
            Review review = SampleData.Reviews.FirstOrDefault(r => r.Id == ReviewId);
            if (review != null)
            {
                SampleData.Reviews.Remove(review);
                try
                {
                    AVASTHANAM.DataAccess.DbHelper.DeleteReview(ReviewId);
                }
                catch { }
                lblMessage.Text = "Review removed.";
                btnRemove.Enabled = false;
            }
        }
    }
}
