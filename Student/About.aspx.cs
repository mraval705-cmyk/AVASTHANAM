using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    public partial class About : Page
    {
        // Live figures shown in the stats band, taken from the shared SampleData collections.
        protected int StatVerified;
        protected int StatStudents;
        protected int StatCities;
        protected string StatRating = "0.0";

        protected void Page_Load(object sender, EventArgs e)
        {
            BindStats();
        }

        private void BindStats()
        {
            StatVerified = SampleData.Properties.Count(p => p.IsVerified);
            StatStudents = SampleData.Users.Count(u => u.Role == "Student");
            StatCities = SampleData.CountPropertiesByCity().Count;
            StatRating = SampleData.Reviews.Count == 0
                ? "0.0"
                : SampleData.Reviews.Average(r => (double)r.Rating).ToString("0.0");
        }
    }
}
