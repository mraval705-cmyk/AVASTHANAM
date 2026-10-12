using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // About page: information text plus live statistics from SampleData.
    public partial class About : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindStats();
            }
        }

        private void BindStats()
        {
            lblProperties.Text = SampleData.Properties.Count.ToString();
            lblCities.Text = SampleData.CountPropertiesByCity().Count.ToString();
            lblReviews.Text = SampleData.Reviews.Count.ToString();
            lblBookings.Text = SampleData.Bookings.Count.ToString();

            // Dictionary (KeyValuePair) list reused as the repeater data source.
            List<KeyValuePair<string, int>> typeCounts =
                SampleData.CountPropertiesByType().ToList();
            rptTypeStats.DataSource = typeCounts;
            rptTypeStats.DataBind();
        }
    }
}
