<%@ Page Title="Settings" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Settings.aspx.cs" Inherits="AVASTHANAM.Owner.Settings" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Settings</h1>
            <p>Manage your owner account preferences.</p>
        </div>
    </div>
    <div class="form-card">
        <h2>Change password</h2>
        <p>Update the password used to sign in to your owner account.</p>
        <div class="fields">
            <div class="field full">
                <label>Current password</label>
                <asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password" />
            </div>
            <div class="field">
                <label>New password</label>
                <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" />
                <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server" ControlToValidate="txtNewPassword" ErrorMessage="New password is required." CssClass="msg" Display="Dynamic" />
            </div>
            <div class="field">
                <label>Confirm new password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" />
                <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="Please confirm the password." CssClass="msg" Display="Dynamic" />
                <asp:CompareValidator ID="cvConfirm" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtNewPassword" ErrorMessage="Passwords do not match." CssClass="msg" Display="Dynamic" />
            </div>
        </div>
        <h3 class="section-label">Notification Preferences</h3>
        <div class="settings-list">
            <div class="setting">
                <div>
                    <h3>New Booking Requests</h3>
                    <p>Receive an alert when a student sends a booking request.</p>
                </div>
                <asp:CheckBox ID="chkEmailNotifications" runat="server" Checked="true" />
            </div>
            <div class="setting">
                <div>
                    <h3>Request Status Updates</h3>
                    <p>Receive a text message when a request changes status.</p>
                </div>
                <asp:CheckBox ID="chkSmsNotifications" runat="server" />
            </div>
        </div>
        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Save Settings" CssClass="btn primary" OnClick="btnSave_Click" />
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
