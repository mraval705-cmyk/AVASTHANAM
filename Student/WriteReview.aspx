<%@ Page Title="Write Review" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="WriteReview.aspx.cs" Inherits="AVASTHANAM.Student.WriteReview" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page narrow">
        <nav class="crumbs"><a href="Home.aspx">Home</a> / <a href="Profile.aspx">Account</a> / <a href="Reviews.aspx">My Reviews</a></nav>
        <header class="acct-head" style="margin-bottom: 22px;">
            <h1>Write a Review</h1>
            <p>Share your authentic experience to help other students choose their accommodation.</p>
        </header>

        <section class="form-card">
            <h2>New review</h2>

            <div class="field">
                <label>Property</label>
                <asp:DropDownList ID="ddlProperty" runat="server" AppendDataBoundItems="true"
                    DataTextField="Name" DataValueField="Id">
                    <asp:ListItem Text="Select a property" Value="" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvProperty" runat="server" ControlToValidate="ddlProperty"
                    InitialValue="" ErrorMessage="Please choose a property." Text="*" ForeColor="Red" ValidationGroup="Review" />
            </div>

            <div class="field">
                <label>Rating</label>
                <asp:DropDownList ID="ddlRating" runat="server">
                    <asp:ListItem Text="Select rating" Value="" />
                    <asp:ListItem Text="5 - Excellent" Value="5" />
                    <asp:ListItem Text="4 - Good" Value="4" />
                    <asp:ListItem Text="3 - Average" Value="3" />
                    <asp:ListItem Text="2 - Poor" Value="2" />
                    <asp:ListItem Text="1 - Very poor" Value="1" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvRating" runat="server" ControlToValidate="ddlRating"
                    InitialValue="" ErrorMessage="Please choose a rating." Text="*" ForeColor="Red" ValidationGroup="Review" />
            </div>

            <div class="field">
                <label>Comment</label>
                <asp:TextBox ID="txtComment" runat="server" TextMode="MultiLine" />
                <asp:RequiredFieldValidator ID="rfvComment" runat="server" ControlToValidate="txtComment"
                    ErrorMessage="Please write a comment." Text="*" ForeColor="Red" ValidationGroup="Review" />
            </div>

            <asp:Button ID="btnSubmit" runat="server" Text="Submit Review" CssClass="primary" OnClick="btnSubmit_Click" ValidationGroup="Review" />
            <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
        </section>
    </main>
</asp:Content>
