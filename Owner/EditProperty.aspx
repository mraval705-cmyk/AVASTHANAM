<%@ Page Title="Edit Property" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="EditProperty.aspx.cs" Inherits="AVASTHANAM.Owner.EditProperty" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Edit Property</h1>
            <p><asp:Label ID="lblSubtitle" runat="server" /></p>
        </div>
    </div>
    <div class="form-card">
        <h2>Property information</h2>
        <p>Update the details and save your changes.</p>
        <asp:HiddenField ID="hfId" runat="server" />
        <div class="fields">
            <div class="field">
                <label>Property Name</label>
                <asp:TextBox ID="txtName" runat="server" />
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Property name is required." CssClass="msg" Display="Dynamic" />
            </div>
            <div class="field">
                <label>City</label>
                <asp:TextBox ID="txtCity" runat="server" />
                <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity" ErrorMessage="City is required." CssClass="msg" Display="Dynamic" />
            </div>
            <div class="field">
                <label>Area</label>
                <asp:TextBox ID="txtArea" runat="server" />
            </div>
            <div class="field">
                <label>Property Type</label>
                <asp:DropDownList ID="ddlType" runat="server">
                    <asp:ListItem Text="PG" Value="PG" />
                    <asp:ListItem Text="Hostel" Value="Hostel" />
                    <asp:ListItem Text="Co-Living" Value="Co-Living" />
                </asp:DropDownList>
            </div>
            <div class="field">
                <label>For</label>
                <asp:DropDownList ID="ddlGender" runat="server">
                    <asp:ListItem Text="Male" Value="Male" />
                    <asp:ListItem Text="Female" Value="Female" />
                    <asp:ListItem Text="Co-ed" Value="Co-ed" />
                </asp:DropDownList>
            </div>
            <div class="field">
                <label>Monthly Rent (₹)</label>
                <asp:TextBox ID="txtRent" runat="server" />
                <asp:RequiredFieldValidator ID="rfvRent" runat="server" ControlToValidate="txtRent" ErrorMessage="Rent is required." CssClass="msg" Display="Dynamic" />
            </div>
            <div class="field">
                <label>Deposit (₹)</label>
                <asp:TextBox ID="txtDeposit" runat="server" />
            </div>
            <div class="field full">
                <label>Facilities (comma separated)</label>
                <asp:TextBox ID="txtFacilities" runat="server" placeholder="WiFi, Food, Laundry" />
            </div>
            <div class="field full">
                <label>Description</label>
                <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" />
            </div>
        </div>
        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="btn primary" OnClick="btnSave_Click" />
            <a class="btn" href="Properties.aspx">Cancel</a>
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
