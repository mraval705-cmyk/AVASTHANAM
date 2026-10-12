<%@ Page Title="Login" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="AVASTHANAM.Guest.Login" %>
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
            <a href="Home.aspx" class="back-link">← Back to Home</a>
            <div class="auth-box">
                <h1>Welcome back</h1>
                <p>Sign in to your Avasthanam account</p>

                <%-- Student / Owner role selector. The active tab and the sign-in
                     button label both follow the selected role. --%>
                <div class="role-tabs">
                    <asp:Button ID="btnStudent" runat="server" Text="Student" CssClass="active"
                        CausesValidation="false" OnClick="btnStudent_Click" />
                    <asp:Button ID="btnOwner" runat="server" Text="Owner"
                        CausesValidation="false" OnClick="btnOwner_Click" />
                </div>

                <label>
                    Email Address
                    <asp:TextBox ID="txtEmail" runat="server" placeholder="arjun@ldce.ac.in" />
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                        ControlToValidate="txtEmail"
                        ErrorMessage="Email is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="login" />
                    <asp:RegularExpressionValidator ID="revEmail" runat="server"
                        ControlToValidate="txtEmail"
                        ValidationExpression="\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ErrorMessage="Invalid Email"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="login" />
                </label>

                <label>
                    Password
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter your password" />
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                        ControlToValidate="txtPassword"
                        ErrorMessage="Password is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="login" />
                </label>

                <div class="auth-row">
                    <label>
                        <asp:CheckBox ID="chkRememberMe" runat="server" /> Remember me
                    </label>
                    <asp:LinkButton ID="lnkForgot" runat="server" CssClass="forgot-link"
                        CausesValidation="false" OnClick="lnkForgot_Click">Forgot Password?</asp:LinkButton>
                </div>

                <asp:Button ID="btnSignIn" runat="server" Text="Sign In as Student" CssClass="submit"
                    ValidationGroup="login" OnClick="btnSignIn_Click" />
                <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

                <div class="or">OR</div>

                <asp:Button ID="btnDemo" runat="server" Text="Use Demo Account (student)" CssClass="demo"
                    CausesValidation="false" OnClick="btnDemo_Click" />

                <p>Don't have an account? <a href="Register.aspx">Create Account</a></p>
                <a href="../Admin/Login.aspx" class="admin-link">Admin Login →</a>
            </div>
        </main>
    </div>
</asp:Content>
