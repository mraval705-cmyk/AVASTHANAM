using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Student Compare page matching Figma user compare 1.png and User compare 2.png.
    // Demonstrates generic collections (List<T>) and Comparison delegates.
    public partial class Compare : Page
    {
        private List<int> CompareIds
        {
            get
            {
                if (Session["StudentCompareIds"] == null)
                {
                    Session["StudentCompareIds"] = new List<int>();
                }
                return (List<int>)Session["StudentCompareIds"];
            }
            set
            {
                Session["StudentCompareIds"] = value;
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
            sb.Append("<tr><td style=\"padding:14px 16px; font-size:11px; font-weight:600; text-transform:uppercase; color:#9a7b6e; border-top:1px solid #f0e6da;\">MONTHLY RENT</td>");
            foreach (var p in selected)
            {
                bool isMin = p.Rent == minRent;
                string style = isMin ? "color:#2b7a3e; font-weight:700;" : "color:#3d2a22; font-weight:600;";
                sb.AppendFormat("<td style=\"padding:14px 16px; text-align:center; border-top:1px solid #f0e6da; {0}\">{1}/mo</td>", style, p.RentText);
            }
            sb.Append("</tr>");

            AppendRow(sb, "DEPOSIT", selected, p => p.DepositText);

            // Rating row with highest rating in gold
            sb.Append("<tr><td style=\"padding:14px 16px; font-size:11px; font-weight:600; text-transform:uppercase; color:#9a7b6e; border-top:1px solid #f0e6da;\">RATING</td>");
            foreach (var p in selected)
            {
                bool isMax = Math.Abs(p.Rating - maxRating) < 0.05;
                string style = isMax ? "color:#c89b3c; font-weight:700;" : "color:#3d2a22; font-weight:600;";
                sb.AppendFormat("<td style=\"padding:14px 16px; text-align:center; border-top:1px solid #f0e6da; {0}\">{1}</td>", style, p.RatingText);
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
            sb.AppendFormat("<tr><td style=\"padding:14px 16px; font-size:11px; font-weight:600; text-transform:uppercase; color:#9a7b6e; border-top:1px solid #f0e6da;\">{0}</td>", label);
            foreach (var p in list)
            {
                sb.AppendFormat("<td style=\"padding:14px 16px; text-align:center; color:#3d2a22; font-size:14px; border-top:1px solid #f0e6da;\">{0}</td>", valueSelector(p));
            }
            sb.Append("</tr>");
        }

        private void AppendCheckRow(StringBuilder sb, string label, List<Property> list, Func<Property, bool> checkSelector)
        {
            sb.AppendFormat("<tr><td style=\"padding:14px 16px; font-size:11px; font-weight:600; text-transform:uppercase; color:#9a7b6e; border-top:1px solid #f0e6da;\">{0}</td>", label);
            foreach (var p in list)
            {
                bool ok = checkSelector(p);
                string symbol = ok ? "<span style=\"color:#2b7a3e; font-weight:bold;\">&#10003;</span>" : "<span style=\"color:#c92a2a;\">&#10005;</span>";
                sb.AppendFormat("<td style=\"padding:14px 16px; text-align:center; border-top:1px solid #f0e6da;\">{0}</td>", symbol);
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
