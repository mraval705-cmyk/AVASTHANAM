using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class EditRoom : System.Web.UI.Page
    {
        private string OwnerName
        {
            get
            {
                string name = Session["UserName"] as string;
                return !string.IsNullOrEmpty(name) ? name : "Rameshbhai Patel";
            }
        }
        private Room room;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProperties();

                int id;
                int.TryParse(Request.QueryString["id"], out id);
                room = SampleData.Rooms.FirstOrDefault(r => r.Id == id);
                if (room == null)
                {
                    lblMessage.CssClass = "msg error";
                    lblMessage.Text = "Room not found.";
                    btnSave.Enabled = false;
                    return;
                }

                Property prop = SampleData.GetProperty(room.PropertyId);
                if (prop != null && !string.Equals(prop.OwnerName, OwnerName, StringComparison.OrdinalIgnoreCase))
                {
                    lblMessage.CssClass = "msg error";
                    lblMessage.Text = "You do not have permission to edit this room.";
                    btnSave.Enabled = false;
                    return;
                }

                // Prefill the form with the current values.
                hfId.Value = room.Id.ToString();
                lblTitle.Text = "Edit Room " + room.Number;
                lblSubtitle.Text = room.PropertyName + " · " + room.Type;
                if (ddlProperty.Items.FindByValue(room.PropertyId.ToString()) != null)
                {
                    ddlProperty.SelectedValue = room.PropertyId.ToString();
                }
                txtNumber.Text = room.Number;
                ddlType.SelectedValue = room.Type;
                txtCapacity.Text = room.Capacity.ToString();
                txtRent.Text = room.Rent.ToString("0");
                ddlStatus.SelectedValue = room.Status;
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

            int id;
            int.TryParse(hfId.Value, out id);
            room = SampleData.Rooms.FirstOrDefault(r => r.Id == id);
            if (room == null)
            {
                lblMessage.CssClass = "msg error";
                lblMessage.Text = "Room not found.";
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

            room.PropertyId = propertyId;
            room.PropertyName = property == null ? room.PropertyName : property.Name;
            room.Number = txtNumber.Text.Trim();
            room.Type = ddlType.SelectedValue;
            room.Capacity = capacity;
            room.Rent = rent;
            room.Status = ddlStatus.SelectedValue;

            // Update in SQL Server database via DbHelper
            DbHelper.UpdateRoom(room);

            lblTitle.Text = "Edit Room " + room.Number;
            lblSubtitle.Text = room.PropertyName + " · " + room.Type;
            lblMessage.CssClass = "msg success";
            lblMessage.Text = "Room updated successfully.";
        }
    }
}
