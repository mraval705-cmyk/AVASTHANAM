<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="AVASTHANAM.Admin.Dashboard" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <header class="a-head">
        <h1>Admin Dashboard</h1>
        <p>Platform overview and management.</p>
    </header>
    <div class="a-content">
        <div class="a-stats">
            <div class="a-stat"><strong><asp:Literal ID="litStudents" runat="server" /></strong><span>Students</span></div>
            <div class="a-stat"><strong><asp:Literal ID="litOwners" runat="server" /></strong><span>Owners</span></div>
            <div class="a-stat"><strong><asp:Literal ID="litProperties" runat="server" /></strong><span>Properties</span></div>
            <div class="a-stat"><strong><asp:Literal ID="litPending" runat="server" /></strong><span>Pending</span></div>
            <div class="a-stat"><strong><asp:Literal ID="litBookings" runat="server" /></strong><span>Bookings</span></div>
            <div class="a-stat"><strong><asp:Literal ID="litReviews" runat="server" /></strong><span>Reviews</span></div>
        </div>

        <div class="a-grid">
            <div class="a-panel">
                <div class="a-title">
                    <h2>Pending Approvals</h2>
                    <span><asp:Literal ID="litPendingCount" runat="server" /> pending</span>
                </div>
                <asp:Repeater ID="rptApprovals" runat="server" OnItemCommand="rptApprovals_ItemCommand">
                    <ItemTemplate>
                        <div class="a-item">
                            <div class="person">
                                <i class="circle"><%# Eval("Name").ToString().Substring(0, 1) %></i>
                                <div>
                                    <b><%# Eval("Name") %></b>
                                    <small><%# Eval("City") %> &middot; <%# Eval("Type") %> &middot; <%# Eval("OwnerName") %></small>
                                </div>
                            </div>
                            <div>
                                <asp:LinkButton runat="server" Text="Approve" CommandName="approve" CommandArgument='<%# Eval("Id") %>' CssClass="btn small" />
                                <asp:LinkButton runat="server" Text="Reject" CommandName="reject" CommandArgument='<%# Eval("Id") %>' CssClass="btn small danger" />
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
                <asp:Label ID="lblNoApprovals" runat="server" CssClass="a-empty" Text="No properties are awaiting approval." Visible="false" />
            </div>

            <div class="a-panel">
                <div class="a-title">
                    <h2>Recent Users</h2>
                    <a href="Students.aspx">View all</a>
                </div>
                <asp:Repeater ID="rptUsers" runat="server">
                    <ItemTemplate>
                        <div class="a-item">
                            <div class="person">
                                <i class="circle"><%# Eval("Initial") %></i>
                                <div>
                                    <b><%# Eval("FullName") %></b>
                                    <small><%# Eval("Role") %> &middot; <%# Eval("City") %></small>
                                </div>
                            </div>
                            <span class='badge <%# Eval("StatusClass") %>'><%# Eval("Status") %></span>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <div class="a-panel">
            <div class="a-title">
                <h2>Recent Booking Requests</h2>
                <a href="Bookings.aspx">View all</a>
            </div>
            <table class="a-table">
                <thead>
                    <tr>
                        <th>Student</th>
                        <th>Property</th>
                        <th>Room</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptBookings" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("StudentName") %></td>
                                <td><%# Eval("PropertyName") %></td>
                                <td><%# Eval("RoomType") %></td>
                                <td><span class='badge <%# Eval("StatusClass") %>'><%# Eval("Status") %></span></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>

        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
