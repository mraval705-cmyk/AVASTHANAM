using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Guest
{
    // Guest Compare page matching Figma frames Guestuser Compare 1.png and Guestuser compare 2.png.
    public partial class Compare : Page
    {
        private List<int> CompareIds
        {
            get
            {
                if (Session["GuestCompareIds"] == null)
                {
                    Session["GuestCompareIds"] = new List<int>();
                }
                return (List<int>)Session["GuestCompareIds"];
            }
            set
            {
                Session["GuestCompareIds"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int addId;
                if (int.TryParse(Request.QueryString["add"], out addId) && addId > 0)
                {
                    List<int> list = CompareIds;
                    if (!list.Contains(addId))
                    {
                        if (list.Count >= 4)
                        {
                            list.RemoveAt(0);
                        }
                        list.Add(addId);
                        CompareIds = list;
                    }
                }

                BindMatrix();
            }
        }

        private void BindMatrix()
        {
            List<int> ids = CompareIds;
            if (ids == null || ids.Count == 0)
            {
                pnlEmpty.Visible = true;
                pnlCompare.Visible = false;
                return;
            }

            // Retrieve matching properties from SampleData
            List<Property> selected = SampleData.Properties.Where(p => ids.Contains(p.Id)).ToList();
            if (selected.Count == 0)
            {
                pnlEmpty.Visible = true;
                pnlCompare.Visible = false;
                return;
            }

            pnlEmpty.Visible = false;
            pnlCompare.Visible = true;
            lblCount.Text = selected.Count.ToString();

            rptPropertyHeaders.DataSource = selected;
            rptPropertyHeaders.DataBind();

            // Compute highlights
            decimal minRent = selected.Min(p => p.Rent);
            double maxRating = selected.Max(p => p.Rating);

            StringBuilder sb = new StringBuilder();

            AppendRow(sb, "LOCATION", selected, p => p.City);
            AppendRow(sb, "TYPE", selected, p => p.Type);
            AppendRow(sb, "FOR", selected, p => p.Gender);

            // Rent row with lowest price in green
            sb.Append("<tr><td class=\"matrix-row-label\">MONTHLY RENT</td>");
            foreach (var p in selected)
            {
                bool isMin = p.Rent == minRent;
                string cls = isMin ? "matrix-cell-val legend-green" : "matrix-cell-val";
                sb.AppendFormat("<td class=\"{0}\">{1}/mo</td>", cls, p.RentText);
            }
            sb.Append("</tr>");

            AppendRow(sb, "DEPOSIT", selected, p => p.DepositText);

            // Rating row with highest rating in gold
            sb.Append("<tr><td class=\"matrix-row-label\">RATING</td>");
            foreach (var p in selected)
            {
                bool isMax = Math.Abs(p.Rating - maxRating) < 0.05;
                string cls = isMax ? "matrix-cell-val legend-gold" : "matrix-cell-val";
                sb.AppendFormat("<td class=\"{0}\">{1}</td>", cls, p.RatingText);
            }
            sb.Append("</tr>");

            AppendRow(sb, "DISTANCE FROM COLLEGE", selected, p => p.Distance);
            AppendCheckRow(sb, "VERIFIED", selected, p => p.IsVerified);
            AppendCheckRow(sb, "AVAILABILITY", selected, p => p.IsActive);
            AppendCheckRow(sb, "WIFI", selected, p => HasFacility(p, "WiFi"));
            AppendCheckRow(sb, "FOOD", selected, p => HasFacility(p, "Food"));
            AppendCheckRow(sb, "LAUNDRY", selected, p => HasFacility(p, "Laundry"));
            AppendCheckRow(sb, "PARKING", selected, p => HasFacility(p, "Parking"));
            AppendCheckRow(sb, "CCTV", selected, p => HasFacility(p, "CCTV"));
            AppendCheckRow(sb, "STUDY AREA", selected, p => HasFacility(p, "Study Table") || HasFacility(p, "Power Backup"));

            litMatrixRows.Text = sb.ToString();
        }

        private void AppendRow(StringBuilder sb, string label, List<Property> list, Func<Property, string> valueSelector)
        {
            sb.AppendFormat("<tr><td class=\"matrix-row-label\">{0}</td>", label);
            foreach (var p in list)
            {
                sb.AppendFormat("<td class=\"matrix-cell-val\">{0}</td>", valueSelector(p));
            }
            sb.Append("</tr>");
        }

        private void AppendCheckRow(StringBuilder sb, string label, List<Property> list, Func<Property, bool> checkSelector)
        {
            sb.AppendFormat("<tr><td class=\"matrix-row-label\">{0}</td>", label);
            foreach (var p in list)
            {
                bool ok = checkSelector(p);
                string symbol = ok ? "<span class=\"check-yes\">&#10003;</span>" : "<span class=\"check-no\">&#10005;</span>";
                sb.AppendFormat("<td class=\"matrix-cell-val\">{0}</td>", symbol);
            }
            sb.Append("</tr>");
        }

        private bool HasFacility(Property p, string name)
        {
            return p.Facilities != null && p.Facilities.Any(f => f.IndexOf(name, StringComparison.OrdinalIgnoreCase) >= 0);
        }

        protected void rptPropertyHeaders_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Remove")
            {
                int removeId = Convert.ToInt32(e.CommandArgument);
                List<int> list = CompareIds;
                list.Remove(removeId);
                CompareIds = list;
                BindMatrix();
            }
        }

        protected void btnClearAll_Click(object sender, EventArgs e)
        {
            CompareIds = new List<int>();
            BindMatrix();
        }
    }
}
