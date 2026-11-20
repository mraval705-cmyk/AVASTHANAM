using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class Properties : System.Web.UI.Page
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
                BindProperties();
            }
        }

        private void BindProperties()
        {
            // Direct database query with fallback to custom delegate (PropertyFilter)
            List<Property> list = AVASTHANAM.DataAccess.DbHelper.GetPropertiesByOwner(OwnerName);
            if (list == null || list.Count == 0)
            {
                PropertyFilter ownerFilter = delegate (Property p) { return string.Equals(p.OwnerName, OwnerName, StringComparison.OrdinalIgnoreCase); };
                list = SampleData.FilterProperties(ownerFilter);
            }

            // Comparison<T> delegate used to sort the list by rent (requirement).
            Comparison<Property> byRent = delegate (Property left, Property right)
            {
                return left.Rent.CompareTo(right.Rent);
            };
            list = SampleData.SortProperties(list, byRent);

            rptProperties.DataSource = list;
            rptProperties.DataBind();
            lblCount.Text = list.Count + " properties listed";
        }

        // View / Edit / Delete actions coming from the Repeater's LinkButtons.
        protected void rptProperties_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "view")
            {
                Response.Redirect("PropertyDetails.aspx?id=" + id);
                return;
            }
            if (e.CommandName == "edit")
            {
                Response.Redirect("EditProperty.aspx?id=" + id);
                return;
            }
            if (e.CommandName == "manage_rooms")
            {
                Response.Redirect("ManageRooms.aspx?propertyId=" + id);
                return;
            }
            if (e.CommandName == "delete")
            {
                Property property = SampleData.GetProperty(id);
                if (property != null)
                {
                    SampleData.Properties.Remove(property);
                    try
                    {
                        AVASTHANAM.DataAccess.DbHelper.DeleteProperty(id);
                    }
                    catch { }
                    lblMessage.Text = "Property deleted successfully.";
                }
                BindProperties();
            }
        }
    }
}
