<%@ Page Title="Notifications" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="AVASTHANAM.Owner.Notifications" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Notifications</h1>
            <p><asp:Literal ID="litUnread" runat="server" /> unread notifications</p>
        </div>
        <asp:Button ID="btnMarkAll" runat="server" Text="Mark all as read" CssClass="btn" OnClick="btnMarkAll_Click" />
    </div>
    <asp:Repeater ID="rptNotifications" runat="server">
        <ItemTemplate>
            <div class='request-card <%# Eval("RowClass") %>'>
                <div class="request-top">
                    <div>
                        <h3><%# Eval("Title") %></h3>
                        <p><%# Eval("Message") %></p>
                    </div>
                    <span class="status pending"><%# Eval("BadgeText") %></span>
                </div>
                <small><%# Eval("TimeAgo") %></small>
            </div>
        </ItemTemplate>
    </asp:Repeater>
    <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
</asp:Content>
