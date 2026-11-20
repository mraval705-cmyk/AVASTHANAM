using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class Reviews : System.Web.UI.Page
    {
        private string OwnerName
        {
            get
            {
                string name = Session["UserName"] as string;
                return !string.IsNullOrEmpty(name) ? name : "Rameshbhai Patel";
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
            // Custom delegate (PropertyFilter) is used to get the owner's property names.
            PropertyFilter ownerFilter = delegate (Property p) { return string.Equals(p.OwnerName, OwnerName, StringComparison.OrdinalIgnoreCase); };
            List<string> propertyNames = SampleData.FilterProperties(ownerFilter).Select(p => p.Name).ToList();

            // Collections + Comparison<T> used to sort reviews newest first.
            List<Review> list = SampleData.Reviews.Where(r => propertyNames.Contains(r.PropertyName)).ToList();
            Comparison<Review> newestFirst = delegate (Review left, Review right)
            {
                return right.Date.CompareTo(left.Date);
            };
            list.Sort(newestFirst);

            rptReviews.DataSource = list;
            rptReviews.DataBind();

            // Rating summary shown above the list.
            litAverage.Text = list.Count == 0
                ? "0.0"
                : Math.Round(list.Average(r => r.Rating), 1).ToString("0.0");
            litTotal.Text = list.Count.ToString();
            litReplied.Text = list.Count(r => string.IsNullOrEmpty(r.OwnerReply)).ToString();
        }
    }
}
