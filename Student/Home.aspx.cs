using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Student home page: welcome banner, live stats and top rated properties.
    public partial class Home : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindStats();
                BindRecommended();
            }
        }

        // Fill the statistic cards from the shared SampleData collections.
        private void BindStats()
        {
            lblPropertyCount.Text = SampleData.Properties.Count.ToString();

            // Dictionary from SampleData is used here for a live count.
            lblCityCount.Text = SampleData.CountPropertiesByCity().Count.ToString();

            // Custom PropertyFilter delegate used as a real filter rule.
            PropertyFilter verifiedFilter = delegate (Property p) { return p.IsVerified; };
            lblVerifiedCount.Text = SampleData.FilterProperties(verifiedFilter).Count.ToString();

            lblReviewCount.Text = SampleData.Reviews.Count.ToString();
        }

        // Show the 3 highest rated properties using a Comparison<T> delegate.
        private void BindRecommended()
        {
            Comparison<Property> byRating = delegate (Property a, Property b)
            {
                return b.Rating.CompareTo(a.Rating); // highest rating first
            };
            List<Property> sorted = SampleData.SortProperties(SampleData.Properties, byRating);

            rptRecommended.DataSource = sorted.Take(3).ToList();
            rptRecommended.DataBind();
        }
    }
}
