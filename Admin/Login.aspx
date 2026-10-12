<%@ Page Title="Admin Login" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="AVASTHANAM.Admin.Login" %>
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
            <a href="../Guest/Home.aspx" class="back-link">← Back to Home</a>
            <div class="auth-box">
                <h1>Welcome back</h1>
                <p>Sign in to your Avasthanam account</p>

                <label>
                    Email Address
                    <asp:TextBox ID="txtEmail" runat="server" placeholder="admin@avasthanam.com" />
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                        ControlToValidate="txtEmail"
                        ErrorMessage="Email is required"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="login" />
                    <asp:RegularExpressionValidator ID="revEmail" runat="server"
                        ControlToValidate="txtEmail"
                        ValidationExpression="\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ErrorMessage="Invalid email address"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="login" />
                </label>

                <label>
                    Password
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter your password" />
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                        ControlToValidate="txtPassword"
                        ErrorMessage="Password is required"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="login" />
                </label>

                <div class="auth-row">
                    <label>
                        <asp:CheckBox ID="chkRememberMe" runat="server" /> Remember me
                    </label>
                    <asp:LinkButton ID="lnkForgot" runat="server" CssClass="forgot-link"
                        CausesValidation="false" OnClick="lnkForgot_Click">Forgot Password?</asp:LinkButton>
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="Sign In as Admin" CssClass="submit"
                    ValidationGroup="login" OnClick="btnLogin_Click" />
                <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
                <small class="auth-hint">Demo admin account: admin@avasthanam.com / admin123</small>

                <p>Not an administrator? <a href="../Guest/Login.aspx">Student / Owner Login</a></p>
            </div>
        </main>
    </div>
</asp:Content>
