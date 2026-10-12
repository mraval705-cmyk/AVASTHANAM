using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Write Review page: adds a new review to the shared SampleData list.
    public partial class WriteReview : Page
    {
        private const string StudentName = "Arjun Mehta";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Fill the property dropdown from the shared collection.
                ddlProperty.DataSource = SampleData.Properties;
                ddlProperty.DataBind();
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
                College = "LDCE Ahmedabad",
                PropertyName = property == null ? ddlProperty.SelectedItem.Text : property.Name,
                Rating = int.Parse(ddlRating.SelectedValue),
                Date = DateTime.Today,
                Comment = txtComment.Text,
                OwnerReply = null
            };

            SampleData.Reviews.Add(review);
            lblMessage.Text = "Thank you! Your review has been posted.";

            // Reset the form.
            ddlProperty.ClearSelection();
            ddlRating.ClearSelection();
            txtComment.Text = "";
        }
    }
}
