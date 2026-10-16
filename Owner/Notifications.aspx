<%@ Page Title="Notifications" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="AVASTHANAM.Owner.Notifications" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Notifications</h1>
            <p><asp:Literal ID="litUnread" runat="server" /> unread notifications</p>
        </div>
        <asp:Button ID="btnMarkAll" runat="server" Text="Mark all as read" CssClass="btn" OnClick="btnMarkAll_Click" />
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

    <asp:Repeater ID="rptNotifications" runat="server">
        <ItemTemplate>
            <div class='notif-card <%# Convert.ToBoolean(Eval("IsRead")) ? "read" : "unread" %>'>
                <div class="notif-head">
                    <span class="notif-title"><%# Eval("Title") %></span>
                    <%# Convert.ToBoolean(Eval("IsRead")) ? "" : "<span class='notif-unread-dot'></span>" %>
                </div>
                <div class="notif-message"><%# Eval("Message") %></div>
                <div class="notif-time"><%# Eval("TimeAgo") %></div>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</asp:Content>
