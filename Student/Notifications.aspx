<%@ Page Title="Notifications" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="AVASTHANAM.Student.Notifications" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page narrow">
        <nav class="crumbs"><a href="Home.aspx">Home</a> / Notifications</nav>
        <div class="acct-bar">
            <div class="acct-head">
                <h1>Notifications</h1>
                <p><asp:Literal ID="litUnread" runat="server" /> unread notifications</p>
            </div>
            <asp:Button ID="btnMarkAll" runat="server" Text="Mark all as read" CssClass="outline" OnClick="btnMarkAll_Click" />
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

        <div class="notification-list">
            <asp:Repeater ID="rptNotifications" runat="server">
                <ItemTemplate>
                    <div class='notification-item <%# Eval("RowClass") %>'>
                        <div>
                            <b><%# Eval("Title") %></b>
                            <p><%# Eval("Message") %></p>
                        </div>
                        <div style="text-align: right;">
                            <small><%# Eval("TimeAgo") %></small><br />
                            <small><%# Eval("BadgeText") %></small>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </main>
</asp:Content>
