<%@ Page Title="Edit Room" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="EditRoom.aspx.cs" Inherits="AVASTHANAM.Owner.EditRoom" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1><asp:Label ID="lblTitle" runat="server" /></h1>
            <p><asp:Label ID="lblSubtitle" runat="server" /></p>
        </div>
    </div>

    <div class="form-card">
        <h2 class="form-card-title">Room Details</h2>
        <p class="form-card-desc">Update the room details below and save your changes.</p>
        <asp:HiddenField ID="hfId" runat="server" />

        <div class="form-grid">
            <div class="form-group">
                <label class="form-label">Property</label>
                <asp:DropDownList ID="ddlProperty" runat="server" CssClass="form-control" />
            </div>

            <div class="form-group">
                <label class="form-label">Room Number / Identifier</label>
                <asp:TextBox ID="txtNumber" runat="server" CssClass="form-control" />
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
                <asp:TextBox ID="txtCapacity" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvCapacity" runat="server" ControlToValidate="txtCapacity" ErrorMessage="Capacity is required." CssClass="msg error" Display="Dynamic" />
            </div>

            <div class="form-group">
                <label class="form-label">Monthly Rent per Bed (₹)</label>
                <asp:TextBox ID="txtRent" runat="server" CssClass="form-control" />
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
            <asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="btn-pill btn-accept" OnClick="btnSave_Click" />
            <a class="btn-pill btn-manage" href="ManageRooms.aspx">Cancel</a>
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
