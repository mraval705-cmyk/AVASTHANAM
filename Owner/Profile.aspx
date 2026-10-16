<%@ Page Title="Owner Profile" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="AVASTHANAM.Owner.Profile" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>My Profile</h1>
            <p>Manage your owner account information.</p>
        </div>
    </div>

    <!-- Personal Information Card -->
    <div class="form-card">
        <div style="display: flex; align-items: center; gap: 18px; margin-bottom: 28px; padding-bottom: 22px; border-bottom: 1px solid #F5EFE8;">
            <div class="user-avatar" style="width: 56px; height: 56px; font-size: 22px;">
                <asp:Label ID="lblAvatarInitial" runat="server" Text="R" />
            </div>
            <div>
                <h2 style="font-family: 'Lora', serif; font-size: 20px; margin: 0 0 3px; color: var(--owner-text-heading);">
                    <asp:Label ID="lblProfileName" runat="server" Text="Rameshbhai Patel" />
                </h2>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <span style="font-size: 13px; color: var(--owner-text-muted);"><asp:Label ID="lblProfileBusiness" runat="server" Text="Shree Properties" /></span>
                    <span class="status pending" style="font-size: 11px; padding: 2px 10px;">Property Owner</span>
                </div>
            </div>
        </div>

        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
            <h3 style="font-family: 'Lora', serif; font-size: 18px; margin: 0; color: var(--owner-text-heading);">Personal Information</h3>
            <asp:Button ID="btnSave" runat="server" Text="Save Profile" CssClass="btn" OnClick="btnSave_Click" />
        </div>

        <div class="form-grid">
            <div class="form-group">
                <label class="form-label">Full Name</label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Full name is required." CssClass="msg error" Display="Dynamic" ValidationGroup="ProfileGroup" />
            </div>
            <div class="form-group">
                <label class="form-label">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="msg error" Display="Dynamic" ValidationGroup="ProfileGroup" />
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Enter a valid email address." CssClass="msg error" Display="Dynamic" ValidationGroup="ProfileGroup" />
            </div>
            <div class="form-group">
                <label class="form-label">Phone</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group">
                <label class="form-label">Business Name</label>
                <asp:TextBox ID="txtBusinessName" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group">
                <label class="form-label">City</label>
                <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group full">
                <label class="form-label">Address</label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group full">
                <label class="form-label">About / Bio</label>
                <asp:TextBox ID="txtBio" runat="server" TextMode="MultiLine" CssClass="form-control" />
            </div>
        </div>

        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>

    <!-- Change Password Card -->
    <div class="form-card">
        <h3 style="font-family: 'Lora', serif; font-size: 18px; margin: 0 0 18px; color: var(--owner-text-heading);">Change Password</h3>
        <div class="form-grid">
            <div class="form-group full">
                <label class="form-label">New Password</label>
                <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="••••••••" />
            </div>
            <div class="form-group full">
                <label class="form-label">Confirm New Password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="••••••••" />
            </div>
        </div>
        <div class="form-actions">
            <asp:Button ID="btnUpdatePassword" runat="server" Text="Update Password" CssClass="btn primary" OnClick="btnUpdatePassword_Click" />
        </div>
        <asp:Label ID="lblPasswordMsg" runat="server" CssClass="msg" />
    </div>
</asp:Content>
