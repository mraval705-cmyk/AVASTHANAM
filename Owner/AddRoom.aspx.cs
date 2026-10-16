using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class AddRoom : System.Web.UI.Page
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

                // If propertyId was passed in query string (from ManageRooms or Properties), select it
                if (!string.IsNullOrEmpty(Request.QueryString["propertyId"]))
                {
                    string propIdStr = Request.QueryString["propertyId"];
                    if (ddlProperty.Items.FindByValue(propIdStr) != null)
                    {
                        ddlProperty.SelectedValue = propIdStr;
                    }
                }
            }
        }

        private void BindProperties()
        {
            // Custom delegate (PropertyFilter) + SampleData.FilterProperties (College OOP requirement)
            PropertyFilter ownerFilter = delegate (Property p) { return p.OwnerName == OwnerName; };
            ddlProperty.DataSource = SampleData.FilterProperties(ownerFilter);
            ddlProperty.DataTextField = "Name";
            ddlProperty.DataValueField = "Id";
            ddlProperty.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }
            if (ddlProperty.Items.Count == 0)
            {
                lblMessage.CssClass = "msg error";
                lblMessage.Text = "No property available. Please add a property first.";
                return;
            }

            int capacity;
            if (!int.TryParse(txtCapacity.Text.Trim(), out capacity) || capacity <= 0)
            {
                lblMessage.CssClass = "msg error";
                lblMessage.Text = "Please enter a valid capacity.";
                return;
            }
            decimal rent;
            if (!decimal.TryParse(txtRent.Text.Trim(), out rent))
            {
                lblMessage.CssClass = "msg error";
                lblMessage.Text = "Please enter a valid rent amount.";
                return;
            }

            int propertyId = Convert.ToInt32(ddlProperty.SelectedValue);
            Property property = SampleData.GetProperty(propertyId);
            string propName = property != null ? property.Name : "";

            Room newRoom = new Room
            {
                PropertyId = propertyId,
                PropertyName = propName,
                Number = txtNumber.Text.Trim(),
                Type = ddlType.SelectedValue,
                Capacity = capacity,
                Occupied = 0,
                Rent = rent,
                Status = ddlStatus.SelectedValue
            };

            // Save to SQL Server Database via DbHelper
            int newRoomId = DbHelper.AddRoom(newRoom);
            if (newRoomId > 0)
            {
                lblMessage.CssClass = "msg success";
                lblMessage.Text = "Room " + newRoom.Number + " added successfully.";
                txtNumber.Text = "";
                txtCapacity.Text = "";
                txtRent.Text = "";
            }
            else
            {
                // Fallback to in-memory if DB is in local test mode
                int newId = SampleData.Rooms.Count == 0 ? 1 : SampleData.Rooms.Max(r => r.Id) + 1;
                newRoom.Id = newId;
                SampleData.Rooms.Add(newRoom);
                lblMessage.CssClass = "msg success";
                lblMessage.Text = "Room added successfully.";
                txtNumber.Text = "";
                txtCapacity.Text = "";
                txtRent.Text = "";
            }
        }
    }
}
