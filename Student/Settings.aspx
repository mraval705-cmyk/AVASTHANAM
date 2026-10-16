<%@ Page Title="Settings" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="Settings.aspx.cs" Inherits="AVASTHANAM.Student.Settings" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page narrow">
        <nav class="crumbs"><a href="Home.aspx">Home</a> / <a href="Profile.aspx">Account</a> / Settings</nav>
        <header class="acct-head" style="margin-bottom: 22px;">
            <h1>Settings</h1>
        </header>

        <section class="form-card">
            <h2>Change Password</h2>

            <div class="fields">
                <div class="field">
                    <label>Current Password</label>
                    <asp:TextBox ID="txtCurrent" runat="server" TextMode="Password" />
                    <asp:RequiredFieldValidator ID="rfvCurrent" runat="server" ControlToValidate="txtCurrent"
                        ErrorMessage="Current password is required." Text="*" ForeColor="Red" ValidationGroup="Settings" />
                </div>
                <div class="field">
                    <label>New Password</label>
                    <asp:TextBox ID="txtNew" runat="server" TextMode="Password" />
                    <asp:RequiredFieldValidator ID="rfvNew" runat="server" ControlToValidate="txtNew"
                        ErrorMessage="New password is required." Text="*" ForeColor="Red" ValidationGroup="Settings" />
                    <asp:RegularExpressionValidator ID="revNew" runat="server" ControlToValidate="txtNew"
                        ValidationExpression="^.{6,}$" ErrorMessage="Use at least 6 characters." Text="*" ForeColor="Red" ValidationGroup="Settings" />
                </div>
                <div class="field">
                    <label>Confirm New Password</label>
                    <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" />
                    <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirm"
                        ErrorMessage="Please confirm the new password." Text="*" ForeColor="Red" ValidationGroup="Settings" />
                    <asp:CompareValidator ID="cvConfirm" runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtNew"
                        Operator="Equal" ErrorMessage="Passwords do not match." Text="*" ForeColor="Red" ValidationGroup="Settings" />
                </div>
            </div>

            <asp:Button ID="btnPassword" runat="server" Text="Update Password" CssClass="primary" OnClick="btnPassword_Click" ValidationGroup="Settings" style="margin-top: 16px;" />
        </section>

        <section class="form-card">
            <h2>Notification Preferences</h2>
            <div class="settings-list">
                <div class="setting">
                    <div>
                        <h3>Email Notifications</h3>
                        <p>Receive updates via email</p>
                    </div>
                    <asp:CheckBox ID="chkEmail" runat="server" Checked="true" />
                </div>
                <div class="setting">
                    <div>
                        <h3>Request Status Updates</h3>
                        <p>When your requests are accepted or rejected</p>
                    </div>
                    <asp:CheckBox ID="chkStatus" runat="server" Checked="true" />
                </div>
                <div class="setting">
                    <div>
                        <h3>New Properties</h3>
                        <p>When new properties match your search criteria</p>
                    </div>
                    <asp:CheckBox ID="chkNewProps" runat="server" />
                </div>
            </div>

            <asp:Button ID="btnSavePrefs" runat="server" Text="Save Preferences" CssClass="primary" OnClick="btnSavePrefs_Click" CausesValidation="false" style="margin-top: 16px;" />
        </section>

        <section class="form-card">
            <h2>Account</h2>
            <div class="setting">
                <div>
                    <h3>Sign Out</h3>
                    <p>Sign out of your Avasthanam account on this device.</p>
                </div>
                <a class="outline" href="../Logout.aspx">Sign Out</a>
            </div>
        </section>

        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </main>
</asp:Content>
