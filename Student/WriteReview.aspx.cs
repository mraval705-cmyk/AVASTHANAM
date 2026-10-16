using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Write Review page: adds a new review to the database and shared collection.
    public partial class WriteReview : Page
    {
        private string StudentName
        {
            get
            {
                string name = Session["UserName"] as string;
                return !string.IsNullOrEmpty(name) ? name : "Arjun Mehta";
            }
        }

        private string StudentCollege
        {
            get
            {
                string college = Session["UserCollege"] as string;
                return !string.IsNullOrEmpty(college) ? college : "LDCE Ahmedabad";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Fill the property dropdown from the shared collection.
                ddlProperty.DataSource = SampleData.Properties;
                ddlProperty.DataBind();

                // Support preselecting property from PropertyDetails navigation
                int propId = 0;
                if ((int.TryParse(Request.QueryString["propertyId"], out propId) ||
                     int.TryParse(Request.QueryString["id"], out propId)) && propId > 0)
                {
                    ListItem item = ddlProperty.Items.FindByValue(propId.ToString());
                    if (item != null)
                    {
                        ddlProperty.ClearSelection();
                        item.Selected = true;
                    }
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                lblMessage.Text = "Please fix the highlighted fields.";
                return;
            }

            int propertyId = int.Parse(ddlProperty.SelectedValue);
            Property property = SampleData.GetProperty(propertyId);

            int newId = SampleData.Reviews.Count == 0
                ? 1
                : SampleData.Reviews.Max(r => r.Id) + 1;

            Review review = new Review
            {
                Id = newId,
                StudentName = StudentName,
                College = StudentCollege,
                PropertyName = property == null ? ddlProperty.SelectedItem.Text : property.Name,
                Rating = int.Parse(ddlRating.SelectedValue),
                Date = DateTime.Today,
                Comment = txtComment.Text,
                OwnerReply = null
            };

            // Save to SQL Server Database via DbHelper
            int insertedId = DbHelper.AddReview(review);
            if (insertedId > 0)
            {
                review.Id = insertedId;
            }
            else
            {
                SampleData.Reviews.Add(review);
            }

            lblMessage.Text = "Thank you! Your review has been posted.";

            // Reset the form.
            ddlProperty.ClearSelection();
            ddlRating.ClearSelection();
            txtComment.Text = "";
        }
    }
}
