using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Student home page matching Figma User home.png.
    // Demonstrates delegates, generic collections (List<T>, Dictionary<K,V>), and sorting.
    public partial class Home : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindFeatured();
                lblMessage.Text = SampleData.Properties.Count + " verified stays available right now.";
            }
        }

        // Bind the two featured grids from the shared SampleData collection.
        private void BindFeatured()
        {
            // Comparison<T> delegate used as a real sorting rule (highest rating first).
            List<Property> topRated = SampleData.SortProperties(SampleData.Properties, delegate (Property a, Property b)
            {
                return b.Rating.CompareTo(a.Rating);
            });

            // Generic collection filtering with delegate
            List<Property> hostels = topRated.FindAll(delegate (Property p) { return p.Type == "Hostel"; });
            rptFeatured.DataSource = hostels.Take(2).ToList();
            rptFeatured.DataBind();

            // Custom delegate (PropertyFilter) used as a real filter rule.
            PropertyFilter pgFilter = delegate (Property p)
            {
                return p.Type == "PG" || p.Type == "Co-Living";
            };
            List<Property> pgs = SampleData.FilterProperties(pgFilter);
            rptFeaturedPGs.DataSource = pgs.Take(3).ToList();
            rptFeaturedPGs.DataBind();
        }

        // Search redirects to the student Explore page with selected query parameters.
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string url = string.Format("Explore.aspx?city={0}&type={1}&college={2}&max={3}",
                HttpUtility.UrlEncode(ddlCity.SelectedValue),
                HttpUtility.UrlEncode(ddlType.SelectedValue),
                HttpUtility.UrlEncode(txtCollege.Text.Trim()),
                HttpUtility.UrlEncode(ddlBudget.SelectedValue));
            Response.Redirect(url);
        }

        // Helper method that formats the facility list into clean tag badges.
        protected string FacilityTags(object facilities)
        {
            List<string> list = facilities as List<string>;
            if (list == null) return string.Empty;
            return string.Join(string.Empty, list.Select(f => "<span>" + f + "</span>"));
        }
    }
}
