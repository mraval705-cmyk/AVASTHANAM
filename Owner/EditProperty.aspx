<%@ Page Title="Edit Property" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="EditProperty.aspx.cs" Inherits="AVASTHANAM.Owner.EditProperty" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Edit Property</h1>
            <p><asp:Label ID="lblSubtitle" runat="server" /></p>
        </div>
    </div>

    <div class="form-card">
        <h2 class="form-card-title">Property Information</h2>
        <p class="form-card-desc">Update the details and save your changes.</p>
        <asp:HiddenField ID="hfId" runat="server" />

        <div class="form-grid">
            <div class="form-group">
                <label class="form-label">Property Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Property name is required." CssClass="msg error" Display="Dynamic" />
            </div>
            <div class="form-group">
                <label class="form-label">City</label>
                <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity" ErrorMessage="City is required." CssClass="msg error" Display="Dynamic" />
            </div>
            <div class="form-group">
                <label class="form-label">Area / Locality</label>
                <asp:TextBox ID="txtArea" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group">
                <label class="form-label">Property Type</label>
                <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control">
                    <asp:ListItem Text="PG" Value="PG" />
                    <asp:ListItem Text="Hostel" Value="Hostel" />
                    <asp:ListItem Text="Co-Living" Value="Co-Living" />
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <label class="form-label">For (Gender)</label>
                <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Male" Value="Male" />
                    <asp:ListItem Text="Female" Value="Female" />
                    <asp:ListItem Text="Co-ed" Value="Co-ed" />
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <label class="form-label">Monthly Rent (₹)</label>
                <asp:TextBox ID="txtRent" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvRent" runat="server" ControlToValidate="txtRent" ErrorMessage="Rent is required." CssClass="msg error" Display="Dynamic" />
            </div>
            <div class="form-group">
                <label class="form-label">Deposit (₹)</label>
                <asp:TextBox ID="txtDeposit" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group full">
                <label class="form-label">Facilities (comma separated)</label>
                <asp:TextBox ID="txtFacilities" runat="server" placeholder="WiFi, Food, Laundry, CCTV, Power Backup" CssClass="form-control" />
            </div>
            <div class="form-group full">
                <label class="form-label">Description</label>
                <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" CssClass="form-control" />
            </div>
        </div>

        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="btn primary" OnClick="btnSave_Click" />
            <a class="btn" href="Properties.aspx">Cancel</a>
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
