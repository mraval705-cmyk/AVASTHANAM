<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="AVASTHANAM.Student.Profile" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page narrow">
        <nav class="crumbs"><a href="Home.aspx">Home</a> / My Profile</nav>

        <section class="form-card">
            <div class="profile-hero">
                <div class="avatar">AM</div>
                <div>
                    <h3><asp:Label ID="lblHeroName" runat="server" /></h3>
                    <p><asp:Label ID="lblHeroCollege" runat="server" /></p>
                </div>
            </div>
            <h2>Personal Information</h2>

            <div class="fields">
                <div class="field">
                    <label>Full Name</label>
                    <asp:TextBox ID="txtFullName" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName"
                        ErrorMessage="Full name is required." Text="*" ForeColor="Red" ValidationGroup="Profile" />
                </div>
                <div class="field">
                    <label>Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                        ErrorMessage="Email is required." Text="*" ForeColor="Red" ValidationGroup="Profile" />
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                        ValidationExpression="\S+@\S+\.\S+" ErrorMessage="Enter a valid email." Text="*" ForeColor="Red" ValidationGroup="Profile" />
                </div>
                <div class="field">
                    <label>Phone</label>
                    <asp:TextBox ID="txtPhone" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone"
                        ErrorMessage="Phone is required." Text="*" ForeColor="Red" ValidationGroup="Profile" />
                    <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone"
                        ValidationExpression="^\+?[0-9\s-]{7,15}$" ErrorMessage="Enter a valid phone number." Text="*" ForeColor="Red" ValidationGroup="Profile" />
                </div>
                <div class="field">
                    <label>City</label>
                    <asp:TextBox ID="txtCity" runat="server" />
                </div>
                <div class="field">
                    <label>College</label>
                    <asp:TextBox ID="txtCollege" runat="server" />
                </div>
                <div class="field">
                    <label>Course</label>
                    <asp:TextBox ID="txtCourse" runat="server" />
                </div>
            </div>

            <asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="primary" OnClick="btnSave_Click" ValidationGroup="Profile" />
            <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
        </section>
    </main>
</asp:Content>
