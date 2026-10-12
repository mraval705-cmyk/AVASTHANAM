using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    public partial class Reports : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindReports();
            }
        }

        // Requirement: render Dictionary<K,V> results as Repeaters of KeyValuePair.
        private void BindReports()
        {
            // Property verification status: verified vs. still pending.
            List<KeyValuePair<string, int>> verified = new List<KeyValuePair<string, int>>();
            verified.Add(new KeyValuePair<string, int>("Verified", SampleData.Properties.Count(p => p.IsVerified)));
            verified.Add(new KeyValuePair<string, int>("Pending", SampleData.Properties.Count(p => !p.IsVerified)));
            rptVerified.DataSource = verified;
            rptVerified.DataBind();

            rptByCity.DataSource = SampleData.CountPropertiesByCity().OrderBy(kv => kv.Key).ToList();
            rptByCity.DataBind();

            rptByType.DataSource = SampleData.CountPropertiesByType().OrderBy(kv => kv.Key).ToList();
            rptByType.DataBind();

            rptByStatus.DataSource = SampleData.CountBookingsByStatus().OrderBy(kv => kv.Key).ToList();
            rptByStatus.DataBind();
        }
    }
}
