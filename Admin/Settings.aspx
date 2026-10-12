<%@ Page Title="Admin Settings" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Settings.aspx.cs" Inherits="AVASTHANAM.Admin.Settings" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <header class="a-head">
        <h1>Admin Settings</h1>
        <p>Platform configuration and system settings.</p>
    </header>
    <div class="a-content">
        <div class="a-panel">
            <div class="a-title"><h2>Platform Settings</h2></div>
            <div class="a-fields">
                <div class="a-field">
                    <label>Site Name</label>
                    <asp:TextBox ID="txtSiteName" runat="server" placeholder="Avasthanam" />
                    <asp:RequiredFieldValidator ID="rfvSiteName" runat="server"
                        ControlToValidate="txtSiteName"
                        ErrorMessage="Site name is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="settings" />
                </div>
                <div class="a-field">
                    <label>Contact Email</label>
                    <asp:TextBox ID="txtContactEmail" runat="server" placeholder="admin@avasthanam.com" />
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                        ControlToValidate="txtContactEmail"
                        ErrorMessage="Contact email is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="settings" />
                    <asp:RegularExpressionValidator ID="revEmail" runat="server"
                        ControlToValidate="txtContactEmail"
                        ValidationExpression="\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ErrorMessage="Invalid email address"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="settings" />
                </div>
            </div>
            <div class="setting">
                <div>
                    <h3>Maintenance Mode</h3>
                    <p>Take the site offline for maintenance.</p>
                </div>
                <asp:CheckBox ID="chkMaintenance" runat="server" />
            </div>
            <div class="setting">
                <div>
                    <h3>Auto Property Verification</h3>
                    <p>Automatically verify new property listings.</p>
                </div>
                <asp:CheckBox ID="chkAutoVerify" runat="server" />
            </div>
            <p>
                <asp:Button ID="btnSave" runat="server" Text="Save Settings" CssClass="btn primary"
                    ValidationGroup="settings" OnClick="btnSave_Click" />
            </p>
            <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
        </div>
    </div>
</asp:Content>
