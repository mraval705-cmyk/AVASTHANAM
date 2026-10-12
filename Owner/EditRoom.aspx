<%@ Page Title="Edit Room" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="EditRoom.aspx.cs" Inherits="AVASTHANAM.Owner.EditRoom" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1><asp:Label ID="lblTitle" runat="server" /></h1>
            <p><asp:Label ID="lblSubtitle" runat="server" /></p>
        </div>
    </div>
    <div class="form-card">
        <h2>Room information</h2>
        <p>Update the room details and save your changes.</p>
        <asp:HiddenField ID="hfId" runat="server" />
        <div class="fields">
            <div class="field">
                <label>Property</label>
                <asp:DropDownList ID="ddlProperty" runat="server" />
            </div>
            <div class="field">
                <label>Room Number</label>
                <asp:TextBox ID="txtNumber" runat="server" />
                <asp:RequiredFieldValidator ID="rfvNumber" runat="server" ControlToValidate="txtNumber" ErrorMessage="Room number is required." CssClass="msg" Display="Dynamic" />
            </div>
            <div class="field">
                <label>Room Type</label>
                <asp:DropDownList ID="ddlType" runat="server">
                    <asp:ListItem Text="Single" Value="Single" />
                    <asp:ListItem Text="Double Sharing" Value="Double Sharing" />
                    <asp:ListItem Text="Triple Sharing" Value="Triple Sharing" />
                </asp:DropDownList>
            </div>
            <div class="field">
                <label>Capacity</label>
                <asp:TextBox ID="txtCapacity" runat="server" />
                <asp:RequiredFieldValidator ID="rfvCapacity" runat="server" ControlToValidate="txtCapacity" ErrorMessage="Capacity is required." CssClass="msg" Display="Dynamic" />
            </div>
            <div class="field">
                <label>Rent (₹)</label>
                <asp:TextBox ID="txtRent" runat="server" />
                <asp:RequiredFieldValidator ID="rfvRent" runat="server" ControlToValidate="txtRent" ErrorMessage="Rent is required." CssClass="msg" Display="Dynamic" />
            </div>
            <div class="field">
                <label>Status</label>
                <asp:DropDownList ID="ddlStatus" runat="server">
                    <asp:ListItem Text="Available" Value="Available" />
                    <asp:ListItem Text="Partial" Value="Partial" />
                    <asp:ListItem Text="Full" Value="Full" />
                    <asp:ListItem Text="Maintenance" Value="Maintenance" />
                </asp:DropDownList>
            </div>
        </div>
        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="btn primary" OnClick="btnSave_Click" />
            <a class="btn" href="ManageRooms.aspx">Cancel</a>
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
