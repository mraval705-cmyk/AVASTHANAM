<%@ Page Title="Create Account" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="AVASTHANAM.Guest.Register" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="register-page">
        <div class="register-wrap">
            <div class="auth-logo-center"><span class="brand-mark">⌂</span> <b>अवस्थानम्</b> <small>AVASTHANAM</small></div>
            <h1>Create Account</h1>
            <p>Join thousands finding their perfect stay</p>

            <%-- Role cards. Choosing a role swaps the extra fields below
                 (Student: college/course, Owner: business/property name). --%>
            <div class="account-types">
                <asp:LinkButton ID="btnStudent" runat="server" CssClass="active" CausesValidation="false" OnClick="btnStudent_Click">
                    <b>Student</b><small>Find accommodation</small>
                </asp:LinkButton>
                <asp:LinkButton ID="btnOwner" runat="server" CausesValidation="false" OnClick="btnOwner_Click">
                    <b>Owner</b><small>List your property</small>
                </asp:LinkButton>
            </div>

            <div class="register-card">
                <label class="full">
                    Full Name *
                    <asp:TextBox ID="txtFullName" runat="server" placeholder="Your full name" />
                    <asp:RequiredFieldValidator ID="rfvFullName" runat="server"
                        ControlToValidate="txtFullName"
                        ErrorMessage="Name is required"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="reg" />
                </label>

                <div class="form-row">
                    <label>
                        Email *
                        <asp:TextBox ID="txtEmail" runat="server" placeholder="email@example.com" />
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Email is required"
                            ForeColor="Red" Display="Dynamic" ValidationGroup="reg" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ValidationExpression="\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                            ErrorMessage="Invalid Email"
                            ForeColor="Red" Display="Dynamic" ValidationGroup="reg" />
                    </label>
                    <label>
                        Phone *
                        <asp:TextBox ID="txtPhone" runat="server" placeholder="10-digit number" />
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                            ControlToValidate="txtPhone"
                            ErrorMessage="Phone is required"
                            ForeColor="Red" Display="Dynamic" ValidationGroup="reg" />
                        <asp:RegularExpressionValidator ID="revPhone" runat="server"
                            ControlToValidate="txtPhone"
                            ValidationExpression="^\d{10}$"
                            ErrorMessage="Enter 10 digit Mobile Number"
                            ForeColor="Red" Display="Dynamic" ValidationGroup="reg" />
                    </label>
                </div>

                <div class="form-row">
                    <label>
                        Password *
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Min 8 characters" />
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                            ControlToValidate="txtPassword"
                            ErrorMessage="Password is required"
                            ForeColor="Red" Display="Dynamic" ValidationGroup="reg" />
                    </label>
                    <label>
                        Confirm Password *
                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" placeholder="Repeat password" />
                        <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server"
                            ControlToValidate="txtConfirmPassword"
                            ErrorMessage="Confirm Password is required"
                            ForeColor="Red" Display="Dynamic" ValidationGroup="reg" />
                        <asp:CompareValidator ID="cvPassword" runat="server"
                            ControlToValidate="txtConfirmPassword"
                            ControlToCompare="txtPassword"
                            ErrorMessage="Password does not match"
                            ForeColor="Red" Display="Dynamic" ValidationGroup="reg" />
                    </label>
                </div>

                <%-- Student-only fields --%>
                <asp:Panel ID="pnlStudent" runat="server">
                    <div class="form-row">
                        <label>
                            College
                            <asp:TextBox ID="txtCollege" runat="server" placeholder="Your college name" />
                        </label>
                        <label>
                            Course
                            <asp:TextBox ID="txtCourse" runat="server" placeholder="e.g. B.Tech IT" />
                        </label>
                    </div>
                    <label class="full">
                        City
                        <asp:DropDownList ID="ddlStudentCity" runat="server">
                            <asp:ListItem Text="Select your city" Value="" />
                            <asp:ListItem Text="Ahmedabad" Value="Ahmedabad" />
                            <asp:ListItem Text="Rajkot" Value="Rajkot" />
                            <asp:ListItem Text="Vadodara" Value="Vadodara" />
                            <asp:ListItem Text="Pune" Value="Pune" />
                            <asp:ListItem Text="Bengaluru" Value="Bengaluru" />
                        </asp:DropDownList>
                    </label>
                </asp:Panel>

                <%-- Owner-only fields --%>
                <asp:Panel ID="pnlOwner" runat="server" Visible="false">
                    <label class="full">
                        Business / Property Name
                        <asp:TextBox ID="txtBusiness" runat="server" placeholder="Your hostel or PG name" />
                    </label>
                    <label class="full">
                        City
                        <asp:DropDownList ID="ddlOwnerCity" runat="server">
                            <asp:ListItem Text="Select your city" Value="" />
                            <asp:ListItem Text="Ahmedabad" Value="Ahmedabad" />
                            <asp:ListItem Text="Rajkot" Value="Rajkot" />
                            <asp:ListItem Text="Vadodara" Value="Vadodara" />
                            <asp:ListItem Text="Pune" Value="Pune" />
                            <asp:ListItem Text="Bengaluru" Value="Bengaluru" />
                        </asp:DropDownList>
                    </label>
                </asp:Panel>

                <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="submit full"
                    ValidationGroup="reg" OnClick="btnRegister_Click" />
                <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
            </div>

            <p>Already have an account? <a href="Login.aspx">Sign In</a></p>
        </div>
    </main>
</asp:Content>
