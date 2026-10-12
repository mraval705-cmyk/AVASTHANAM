using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Guest
{
    public partial class Compare : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PopulatePropertyList();
                BindCompare();
            }
        }

        // Fill the drop down with every active property.
        private void PopulatePropertyList()
        {
            ddlProperty.Items.Clear();
            ddlProperty.Items.Add(new ListItem("-- Select a property --", string.Empty));
            foreach (Property p in SampleData.Properties)
            {
                if (!p.IsActive) continue;
                ddlProperty.Items.Add(new ListItem(p.Name + " - " + p.City, p.Id.ToString()));
            }
        }

        // The selected property ids live in ViewState between postbacks.
        private List<int> GetSelectedIds()
        {
            List<int> ids = ViewState["CompareIds"] as List<int>;
            if (ids == null)
            {
                ids = new List<int>();
                ViewState["CompareIds"] = ids;
            }
            return ids;
        }

        private void BindCompare()
        {
            List<int> ids = GetSelectedIds();
            List<Property> selected = SampleData.Properties.Where(p => ids.Contains(p.Id)).ToList();

            // Comparison<T> delegate used as a real sorting rule (cheapest rent first).
            selected = SampleData.SortProperties(selected, delegate (Property a, Property b)
            {
                return a.Rent.CompareTo(b.Rent);
            });

            rptCompare.DataSource = selected;
            rptCompare.DataBind();

            rptCompareCards.DataSource = selected;
            rptCompareCards.DataBind();

            pnlEmpty.Visible = selected.Count == 0;
            pnlCompare.Visible = selected.Count > 0;

            if (selected.Count == 0)
            {
                lblMessage.Text = "Nothing selected yet. Add properties to compare.";
            }
            else if (selected.Count < 2)
            {
                lblMessage.Text = "Select at least 2 properties to compare.";
            }
            else
            {
                lblMessage.Text = "Comparing " + selected.Count + " properties (sorted by rent).";
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            int id;
            if (!int.TryParse(ddlProperty.SelectedValue, out id))
            {
                lblMessage.Text = "Please choose a property first.";
                return;
            }

            List<int> ids = GetSelectedIds();
            if (ids.Contains(id))
            {
                lblMessage.Text = "That property is already in the compare list.";
                return;
            }
            if (ids.Count >= 3)
            {
                lblMessage.Text = "You can compare up to 3 properties at a time.";
                return;
            }

            ids.Add(id);
            BindCompare();
            Property added = SampleData.GetProperty(id);
            lblMessage.Text = "Added " + added.Name + ". " + lblMessage.Text;
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            GetSelectedIds().Clear();
            BindCompare();
        }

        protected void rptCompare_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Remove")
            {
                int id;
                if (int.TryParse(Convert.ToString(e.CommandArgument), out id))
                {
                    GetSelectedIds().Remove(id);
                    BindCompare();
                    lblMessage.Text = "Removed from compare. " + lblMessage.Text;
                }
            }
        }
    }
}
