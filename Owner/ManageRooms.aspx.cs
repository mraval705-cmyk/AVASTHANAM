using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class ManageRooms : System.Web.UI.Page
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
                BindPropertyFilter();
                int qPropId;
                if (int.TryParse(Request.QueryString["propertyId"], out qPropId) && qPropId > 0)
                {
                    ListItem item = ddlProperty.Items.FindByValue(qPropId.ToString());
                    if (item != null)
                    {
                        ddlProperty.ClearSelection();
                        item.Selected = true;
                    }
                }
                BindRooms();
            }
        }

        // The owner's properties used to fill the filter DropDownList.
        private List<int> OwnerPropertyIds()
        {
            // Custom delegate (PropertyFilter) + SampleData.FilterProperties.
            PropertyFilter ownerFilter = delegate (Property p) { return string.Equals(p.OwnerName, OwnerName, StringComparison.OrdinalIgnoreCase); };
            return SampleData.FilterProperties(ownerFilter).Select(p => p.Id).ToList();
        }

        private void BindPropertyFilter()
        {
            PropertyFilter ownerFilter = delegate (Property p) { return string.Equals(p.OwnerName, OwnerName, StringComparison.OrdinalIgnoreCase); };
            List<Property> properties = SampleData.FilterProperties(ownerFilter);

            ddlProperty.DataSource = properties;
            ddlProperty.DataTextField = "Name";
            ddlProperty.DataValueField = "Id";
            ddlProperty.DataBind();
            ddlProperty.Items.Insert(0, new ListItem("All Properties", ""));
        }

        private void BindRooms()
        {
            List<int> ids = OwnerPropertyIds();
            List<Room> rooms = SampleData.Rooms.Where(r => ids.Contains(r.PropertyId)).ToList();

            // Optional filter by the selected property.
            int propertyId;
            if (int.TryParse(ddlProperty.SelectedValue, out propertyId))
            {
                rooms = rooms.Where(r => r.PropertyId == propertyId).ToList();
            }

            rptRooms.DataSource = rooms;
            rptRooms.DataBind();
        }

        protected void ddlProperty_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindRooms();
        }

        protected void rptRooms_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "edit")
            {
                Response.Redirect("EditRoom.aspx?id=" + id);
                return;
            }
            if (e.CommandName == "delete")
            {
                Room room = SampleData.Rooms.FirstOrDefault(r => r.Id == id);
                if (room != null)
                {
                    SampleData.Rooms.Remove(room);
                    try
                    {
                        AVASTHANAM.DataAccess.DbHelper.DeleteRoom(id);
                    }
                    catch { }
                }
                BindRooms();
                lblMessage.Text = "Room deleted successfully.";
            }
        }
    }
}
