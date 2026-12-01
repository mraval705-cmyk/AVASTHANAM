<%@ Page Title="Notifications" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="AVASTHANAM.Owner.Notifications" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Notifications</h1>
            <p>Recent updates and activity on your properties</p>
        </div>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

    <asp:Repeater ID="rptNotifications" runat="server">
        <ItemTemplate>
            <div class="notif-card read">
                <div class="notif-head">
                    <span class="notif-title"><%# Eval("Title") %></span>
                </div>
                <div class="notif-message"><%# Eval("Message") %></div>
                <div class="notif-time"><%# Eval("TimeAgo") %></div>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</asp:Content>
