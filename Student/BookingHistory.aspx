<%@ Page Title="Booking History" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="BookingHistory.aspx.cs" Inherits="AVASTHANAM.Student.BookingHistory" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page narrow">
        <nav class="crumbs"><a href="Home.aspx">Home</a> / <a href="Profile.aspx">Account</a> / Booking History</nav>
        <header class="acct-head" style="margin-bottom: 22px;">
            <h1>Booking History</h1>
            <p>All your past and current accommodation requests</p>
        </header>

        <!-- Booking counters from the shared collection. -->
        <section class="account-summary" style="margin-top: 0; margin-bottom: 28px;">
            <a href="BookingHistory.aspx"><b><asp:Label ID="lblTotal" runat="server" /></b><span>Total</span></a>
            <a href="Requests.aspx"><b><asp:Label ID="lblPending" runat="server" /></b><span>Pending</span></a>
            <a href="BookingHistory.aspx"><b><asp:Label ID="lblAccepted" runat="server" /></b><span>Accepted</span></a>
            <a href="BookingHistory.aspx"><b><asp:Label ID="lblCancelled" runat="server" /></b><span>Cancelled</span></a>
        </section>

        <div class="notification-list">
            <asp:Repeater ID="rptBookings" runat="server">
                <ItemTemplate>
                    <div class="notification-item">
                        <div>
                            <b><%# Eval("PropertyName") %></b>
                            <p><%# Eval("RoomType") %> &middot; <%# Eval("RentText") %>/month</p>
                            <small>Code: <%# Eval("Code") %> &middot; Requested: <%# Eval("RequestDateText") %></small>
                        </div>
                        <div style="text-align: right;">
                            <b class='status-<%# Eval("StatusClass") %>'><%# Eval("Status") %></b>
                            <br />
                            <a href='BookingDetails.aspx?id=<%# Eval("Id") %>' class="outline" style="margin-top: 8px; display: inline-block;">Details</a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </main>
</asp:Content>
