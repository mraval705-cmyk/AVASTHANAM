<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="AVASTHANAM.Student.Contact" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page">
        <section class="welcome">
            <span>CONTACT</span>
            <h1>Contact Us</h1>
            <p>Have a question, found an issue, or want to list your property? We are here to help.</p>
        </section>

        <section class="form-card">
            <h2>Send us a message</h2>

            <div class="fields">
                <div class="field">
                    <label>Your Name</label>
                    <asp:TextBox ID="txtName" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                        ErrorMessage="Name is required." Text="*" ForeColor="Red" ValidationGroup="Contact" />
                </div>
                <div class="field">
                    <label>Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                        ErrorMessage="Email is required." Text="*" ForeColor="Red" ValidationGroup="Contact" />
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                        ValidationExpression="\S+@\S+\.\S+" ErrorMessage="Enter a valid email." Text="*" ForeColor="Red" ValidationGroup="Contact" />
                </div>
                <div class="field full">
                    <label>Subject</label>
                    <asp:TextBox ID="txtSubject" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ControlToValidate="txtSubject"
                        ErrorMessage="Subject is required." Text="*" ForeColor="Red" ValidationGroup="Contact" />
                </div>
                <div class="field full">
                    <label>Message</label>
                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" />
                    <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="txtMessage"
                        ErrorMessage="Message is required." Text="*" ForeColor="Red" ValidationGroup="Contact" />
                </div>
            </div>

            <asp:Button ID="btnSend" runat="server" Text="Send Message" CssClass="primary" OnClick="btnSend_Click" ValidationGroup="Contact" />
            <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
        </section>
    </main>
</asp:Content>
