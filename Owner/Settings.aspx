<%@ Page Title="Settings" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Settings.aspx.cs" Inherits="AVASTHANAM.Owner.Settings" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Settings</h1>
            <p>Manage your owner account preferences.</p>
        </div>
    </div>

    <!-- Notification Preferences Card (Figma frame) -->
    <div class="form-card">
        <h3 style="font-family: 'Lora', serif; font-size: 18px; margin: 0 0 16px; color: var(--owner-text-heading);">Notification Preferences</h3>
        
        <div class="setting-row">
            <div class="setting-info">
                <h4>New Booking Requests</h4>
                <p>Alert when a student sends a request</p>
            </div>
            <asp:CheckBox ID="chkEmailNotifications" runat="server" Checked="true" />
        </div>

        <div class="setting-row">
            <div class="setting-info">
                <h4>New Reviews</h4>
                <p>Alert when a student posts a review</p>
            </div>
            <asp:CheckBox ID="chkSmsNotifications" runat="server" Checked="true" />
        </div>

        <div class="form-actions" style="margin-top: 18px;">
            <asp:Button ID="btnSave" runat="server" Text="Save Preferences" CssClass="btn primary" OnClick="btnSave_Click" CausesValidation="false" />
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>

    <!-- Change Password Section (Hidden collapsible or secondary) -->
    <div class="form-card" style="display: none;">
        <asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password" />
        <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" />
        <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server" ControlToValidate="txtNewPassword" Enabled="false" />
        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" />
        <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirmPassword" Enabled="false" />
        <asp:CompareValidator ID="cvConfirm" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtNewPassword" Enabled="false" />
    </div>

    <!-- Danger Zone Card (Figma frame) -->
    <div class="form-card danger-zone">
        <h3>Danger Zone</h3>
        <p>These actions are permanent and cannot be undone.</p>

        <div style="display: flex; flex-direction: column; gap: 12px; max-width: 450px;">
            <a href='<%= ResolveUrl("~/Logout.aspx") %>' class="btn" style="width: 100%; padding: 12px; font-weight: 600; text-align: center; border-color: #ECE3DA;">Sign Out of All Devices</a>
            <a href="javascript:void(0);" onclick="alert('Account deletion requires admin approval. Contact support@avasthanam.com.');" class="btn danger" style="width: 100%; padding: 12px; font-weight: 600; text-align: center; background: #FFF5F5;">Delete Owner Account</a>
        </div>
    </div>
</asp:Content>
