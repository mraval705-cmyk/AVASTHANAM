<%@ Page Title="Forgot Password" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="AVASTHANAM.Guest.ForgotPassword" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <div class="login-shell">
        <aside class="login-aside">
            <div class="auth-logo"><span class="brand-mark">⌂</span> <b>अवस्थानम्</b><small>AVASTHANAM</small></div>
            <h1>Find a place<br />that feels<br /><em>like home.</em></h1>
            <p>Thousands of verified hostels and PGs.<br />Transparent pricing. Close to your college.</p>
            <ul class="auth-features">
                <li>Verified accommodation only</li>
                <li>Transparent rent and deposit</li>
                <li>Close to your college</li>
            </ul>
        </aside>
        <main class="login-main">
            <a href="Login.aspx" class="back-link">← Back to Sign In</a>
            <div class="auth-box">
                <h1>Reset Password</h1>
                <p>We will help you set a new password.</p>

                <%-- Step 1: ask for the registered email address. --%>
                <asp:Panel ID="pnlRequest" runat="server">
                    <label>
                        Registered Email Address
                        <asp:TextBox ID="txtEmail" runat="server" placeholder="you@example.com" />
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Email is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="request" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ValidationExpression="\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                            ErrorMessage="Invalid Email"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="request" />
                    </label>
                    <asp:Button ID="btnRequest" runat="server" Text="Continue" CssClass="submit"
                        ValidationGroup="request" OnClick="btnRequest_Click" />
                </asp:Panel>

                <%-- Step 2: choose a new password (shown only after the email is verified). --%>
                <asp:Panel ID="pnlReset" runat="server" Visible="false">
                    <label>
                        New Password
                        <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" placeholder="Min 8 characters" />
                        <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server"
                            ControlToValidate="txtNewPassword"
                            ErrorMessage="New password is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="reset" />
                    </label>
                    <label>
                        Confirm New Password
                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" placeholder="Repeat password" />
                        <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server"
                            ControlToValidate="txtConfirmPassword"
                            ErrorMessage="Please confirm the new password"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="reset" />
                        <asp:CompareValidator ID="cvPassword" runat="server"
                            ControlToValidate="txtConfirmPassword"
                            ControlToCompare="txtNewPassword"
                            ErrorMessage="Passwords do not match"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="reset" />
                    </label>
                    <asp:Button ID="btnReset" runat="server" Text="Update Password" CssClass="submit"
                        ValidationGroup="reset" OnClick="btnReset_Click" />
                </asp:Panel>

                <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

                <p>Remembered your password? <a href="Login.aspx">Sign In</a></p>
            </div>
        </main>
    </div>
</asp:Content>
