<%@ Page Title="Add Room" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="AddRoom.aspx.cs" Inherits="AVASTHANAM.Owner.AddRoom" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Add New Room</h1>
            <p>Add room inventory and specify occupancy for your property.</p>
        </div>
    </div>

    <div class="form-card">
        <h2 class="form-card-title">Room Details</h2>
        <p class="form-card-desc">Fill in the room details below and save to update your inventory.</p>

        <div class="form-grid">
            <div class="form-group">
                <label class="form-label">Select Property</label>
                <asp:DropDownList ID="ddlProperty" runat="server" CssClass="form-control" />
            </div>

            <div class="form-group">
                <label class="form-label">Room Number / Identifier</label>
                <asp:TextBox ID="txtNumber" runat="server" CssClass="form-control" placeholder="e.g. 101, B-204" />
                <asp:RequiredFieldValidator ID="rfvNumber" runat="server" ControlToValidate="txtNumber" ErrorMessage="Room number is required." CssClass="msg error" Display="Dynamic" />
            </div>

            <div class="form-group">
                <label class="form-label">Room Type</label>
                <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Single" Value="Single" />
                    <asp:ListItem Text="Double Sharing" Value="Double Sharing" />
                    <asp:ListItem Text="Triple Sharing" Value="Triple Sharing" />
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <label class="form-label">Total Capacity (Beds)</label>
                <asp:TextBox ID="txtCapacity" runat="server" CssClass="form-control" placeholder="e.g. 2" />
                <asp:RequiredFieldValidator ID="rfvCapacity" runat="server" ControlToValidate="txtCapacity" ErrorMessage="Capacity is required." CssClass="msg error" Display="Dynamic" />
            </div>

            <div class="form-group">
                <label class="form-label">Monthly Rent per Bed (₹)</label>
                <asp:TextBox ID="txtRent" runat="server" CssClass="form-control" placeholder="e.g. 7500" />
                <asp:RequiredFieldValidator ID="rfvRent" runat="server" ControlToValidate="txtRent" ErrorMessage="Rent is required." CssClass="msg error" Display="Dynamic" />
            </div>

            <div class="form-group">
                <label class="form-label">Availability Status</label>
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Available" Value="Available" />
                    <asp:ListItem Text="Partial" Value="Partial" />
                    <asp:ListItem Text="Full" Value="Full" />
                    <asp:ListItem Text="Maintenance" Value="Maintenance" />
                </asp:DropDownList>
            </div>
        </div>

        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Save Room" CssClass="btn-pill btn-accept" OnClick="btnSave_Click" />
            <a class="btn-pill btn-manage" href="ManageRooms.aspx">Cancel</a>
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
