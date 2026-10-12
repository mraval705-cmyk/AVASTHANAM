<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="AVASTHANAM.Guest.Contact" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <section class="page-hero contact-hero">
        <span>GET IN TOUCH</span>
        <h1>Contact Us</h1>
        <p>Have a question, found an issue, or want to list your property? We are here to help.</p>
    </section>
    <section class="contact-layout">
        <div class="form-card">
            <h2>Send us a message</h2>
            <div class="form-grid">
                <label>
                    Full Name *
                    <asp:TextBox ID="txtName" runat="server" placeholder="Your name" />
                    <asp:RequiredFieldValidator ID="rfvName" runat="server"
                        ControlToValidate="txtName"
                        ErrorMessage="Name is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="contact" />
                </label>
                <label>
                    Email Address *
                    <asp:TextBox ID="txtEmail" runat="server" placeholder="email@example.com" />
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                        ControlToValidate="txtEmail"
                        ErrorMessage="Email is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="contact" />
                    <asp:RegularExpressionValidator ID="revEmail" runat="server"
                        ControlToValidate="txtEmail"
                        ValidationExpression="\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ErrorMessage="Invalid Email"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="contact" />
                </label>
                <label>
                    Phone Number
                    <asp:TextBox ID="txtPhone" runat="server" placeholder="+91 XXXXX XXXXX" />
                </label>
                <label>
                    Subject *
                    <asp:DropDownList ID="ddlSubject" runat="server">
                        <asp:ListItem Text="Select a subject" Value="" />
                        <asp:ListItem Text="General Query" Value="General" />
                        <asp:ListItem Text="Property Listing" Value="Listing" />
                        <asp:ListItem Text="Support" Value="Support" />
                        <asp:ListItem Text="Feedback" Value="Feedback" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvSubject" runat="server"
                        ControlToValidate="ddlSubject"
                        ErrorMessage="Subject is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="contact" />
                </label>
                <label class="full">
                    Message *
                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5"
                        placeholder="Describe your query in detail. The more information you provide, the faster we can help." />
                    <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                        ControlToValidate="txtMessage"
                        ErrorMessage="Message is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="contact" />
                </label>
            </div>
            <asp:Button ID="btnSend" runat="server" Text="Send Message" CssClass="btn btn-primary"
                ValidationGroup="contact" OnClick="btnSend_Click" />
            <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
        </div>
        <aside class="contact-info">
            <article>
                <small>EMAIL US</small>
                <b>support@avasthanam.in</b>
                <p>We respond within 1–2 business days</p>
            </article>
            <article>
                <small>CALL US</small>
                <b>+91 79 4567 8901</b>
                <p>Mon–Sat, 9 AM – 6 PM IST</p>
            </article>
            <article>
                <small>SUPPORT HOURS</small>
                <b>Mon – Sat</b>
                <p>9:00 AM – 6:00 PM IST</p>
            </article>
            <article>
                <small>OFFICE</small>
                <b>Ahmedabad, Gujarat</b>
                <p>India — 380015</p>
            </article>
        </aside>
    </section>
</asp:Content>
