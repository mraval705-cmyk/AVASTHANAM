<%@ Page Title="Owner Profile" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="AVASTHANAM.Owner.Profile" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>My Profile</h1>
            <p>Manage your owner account information.</p>
        </div>
    </div>
    <div class="form-card">
        <div class="profile-card">
            <div class="profile-aside">
                <div class="avatar">RP</div>
                <h2>Rameshbhai Patel</h2>
                <p>Property Owner</p>
            </div>
            <div>
                <div class="fields">
                    <div class="field">
                        <label>Full Name</label>
                        <asp:TextBox ID="txtFullName" runat="server" />
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Full name is required." CssClass="msg" Display="Dynamic" />
                    </div>
                    <div class="field">
                        <label>Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" />
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="msg" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Enter a valid email address." CssClass="msg" Display="Dynamic" />
                    </div>
                    <div class="field">
                        <label>Phone</label>
                        <asp:TextBox ID="txtPhone" runat="server" />
                    </div>
                    <div class="field">
                        <label>City</label>
                        <asp:TextBox ID="txtCity" runat="server" />
                    </div>
                    <div class="field full">
                        <label>Business Name</label>
                        <asp:TextBox ID="txtBusinessName" runat="server" />
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnSave" runat="server" Text="Save Profile" CssClass="btn primary" OnClick="btnSave_Click" />
                </div>
                <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
            </div>
        </div>
    </div>
</asp:Content>
