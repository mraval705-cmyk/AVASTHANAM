using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Compare page: shows selected properties sorted by monthly rent.
    public partial class Compare : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                cblProperties.DataSource = SampleData.Properties;
                cblProperties.DataBind();
            }
        }

        protected void btnCompare_Click(object sender, EventArgs e)
        {
            List<Property> selected = new List<Property>();

            // Collect the properties the student ticked.
            foreach (ListItem item in cblProperties.Items)
            {
                if (item.Selected)
                {
                    Property p = SampleData.GetProperty(int.Parse(item.Value));
                    if (p != null) selected.Add(p);
                }
            }

            // Need at least two properties to compare.
            if (selected.Count < 2)
            {
                lblMessage.Text = "Nothing to compare yet. Select at least 2 properties to compare them here.";
                rptCompare.DataSource = null;
                rptCompare.DataBind();
                return;
            }

            // Comparison<T> delegate sorts by rent (cheapest first).
            Comparison<Property> byRent = delegate (Property a, Property b)
            {
                return a.Rent.CompareTo(b.Rent);
            };
            List<Property> sorted = SampleData.SortProperties(selected, byRent);

            rptCompare.DataSource = sorted;
            rptCompare.DataBind();
            lblMessage.Text = "Comparing " + sorted.Count + " accommodations (sorted by monthly rent).";
        }
    }
}
