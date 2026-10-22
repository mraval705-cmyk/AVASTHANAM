using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // My Reviews page: lists the demo student's reviews and allows deleting them.
    public partial class Reviews : Page
    {
        private string StudentName
        {
            get
            {
                string name = Session["UserName"] as string;
                return !string.IsNullOrEmpty(name) ? name : "Arjun Mehta";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindReviews();
            }
        }

        private void BindReviews()
        {
            // Filter the shared review list for this student.
            List<Review> mine = SampleData.Reviews
                .Where(r => r.StudentName == StudentName)
                .ToList();

            rptReviews.DataSource = mine;
            rptReviews.DataBind();
        }

        protected void rptReviews_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Delete")
            {
                int id = int.Parse(e.CommandArgument.ToString());
                Review review = SampleData.Reviews.FirstOrDefault(r => r.Id == id);

                if (review != null)
                {
                    SampleData.Reviews.Remove(review);
                    try
                    {
                        AVASTHANAM.DataAccess.DbHelper.DeleteReview(id);
                    }
                    catch { }
                    lblMessage.Text = "Review deleted.";
                }

                BindReviews();
            }
        }
    }
}
