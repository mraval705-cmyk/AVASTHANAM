<%@ Page Title="My Requests" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="Requests.aspx.cs" Inherits="AVASTHANAM.Student.Requests" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page narrow">
        <nav class="crumbs"><a href="Home.aspx">Home</a> / My Requests</nav>
        <header class="acct-head" style="margin-bottom: 16px;">
            <h1>My Requests</h1>
        </header>

        <div class="tabs">
            <asp:Repeater ID="rptTabs" runat="server" OnItemCommand="rptTabs_ItemCommand">
                <ItemTemplate>
                    <asp:LinkButton runat="server" CssClass='<%# Eval("CssClass") %>' CommandName="filter" CommandArgument='<%# Eval("Status") %>'
                        Text='<%# Eval("Status") + " (" + Eval("Count") + ")" %>' />
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

        <div class="notification-list">
            <asp:Repeater ID="rptRequests" runat="server" OnItemCommand="rptRequests_ItemCommand">
                <ItemTemplate>
                    <div class="notification-item">
                        <div>
                            <b><%# Eval("PropertyName") %></b>
                            <p><%# Eval("RoomType") %> &middot; Rent <%# Eval("RentText") %>/mo</p>
                            <small>Requested: <%# Eval("RequestDateText") %></small>
                        </div>
                        <div style="text-align: right;">
                            <b class='status-<%# Eval("StatusClass") %>'><%# Eval("Status") %></b>
                            <br />
                            <asp:LinkButton ID="btnCancel" runat="server" CssClass="outline"
                                Visible='<%# Eval("Status") != null && Eval("Status").ToString() == "Pending" %>'
                                CommandName="Cancel" CommandArgument='<%# Eval("Id") %>' Text="Cancel" />
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </main>
</asp:Content>
