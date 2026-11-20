using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    public partial class Reviews : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindPropertyFilter();
                BindReviews();
            }
        }

        // Fill the "All properties" filter from the shared property list.
        private void BindPropertyFilter()
        {
            ddlProperty.Items.Add(new ListItem("All properties", ""));
            foreach (Property p in SampleData.Properties)
            {
                ddlProperty.Items.Add(new ListItem(p.Name, p.Name));
            }
        }

        protected void ddlProperty_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindReviews();
        }

        // Bind the shared review list to the repeater.
        private void BindReviews()
        {
            string property = ddlProperty.SelectedValue;
            var dbReviews = DbHelper.GetAllReviews();
            var list = (dbReviews != null && dbReviews.Count > 0 ? dbReviews : SampleData.Reviews).AsEnumerable();

            if (!string.IsNullOrEmpty(property))
            {
                list = list.Where(r => r.PropertyName == property);
            }

            rptReviews.DataSource = list.ToList();
            rptReviews.DataBind();
            litCount.Text = list.Count().ToString();
        }

        // Remove a review from database and shared list.
        protected void rptReviews_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "remove")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                DbHelper.DeleteReview(id);

                Review review = SampleData.Reviews.FirstOrDefault(r => r.Id == id);
                if (review != null)
                {
                    SampleData.Reviews.Remove(review);
                }
                lblMessage.Text = "Review removed.";
            }

            BindReviews();
        }
    }
}
