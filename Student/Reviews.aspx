<%@ Page Title="My Reviews" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="Reviews.aspx.cs" Inherits="AVASTHANAM.Student.Reviews" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page narrow">
        <nav class="crumbs"><a href="Home.aspx">Home</a> / <a href="Profile.aspx">Account</a> / My Reviews</nav>
        <div class="acct-bar">
            <div class="acct-head">
                <h1>My Reviews</h1>
                <p>Reviews you have written for accommodations</p>
            </div>
            <a class="outline" href="WriteReview.aspx">Write a review &rarr;</a>
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

        <div class="notification-list">
            <asp:Repeater ID="rptReviews" runat="server" OnItemCommand="rptReviews_ItemCommand">
                <ItemTemplate>
                    <div class="notification-item">
                        <div>
                            <b><%# Eval("PropertyName") %> &middot; <%# Eval("Stars") %></b>
                            <p><%# Eval("Comment") %></p>
                            <small><%# Eval("DateText") %></small>
                        </div>
                        <asp:LinkButton ID="btnDelete" runat="server" CssClass="outline"
                            CommandName="Delete" CommandArgument='<%# Eval("Id") %>' Text="Delete" />
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </main>
</asp:Content>
