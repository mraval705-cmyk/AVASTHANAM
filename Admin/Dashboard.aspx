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
                    <span class="badge-pending-count"><asp:Literal ID="litPendingCount" runat="server" /> pending</span>
                </div>
                <asp:Repeater ID="rptApprovals" runat="server" OnItemCommand="rptApprovals_ItemCommand">
                    <ItemTemplate>
                        <div class="a-item approval-row">
                            <div class="person">
                                <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>' alt='<%# Eval("Name") %>' class="approval-thumb" />
                                <div>
                                    <b><%# Eval("Name") %></b>
                                    <small><%# Eval("City") %> &bull; <%# Eval("Type") %> &bull; <%# Eval("OwnerName") %></small>
                                </div>
                            </div>
                            <div class="approval-actions">
                                <asp:LinkButton runat="server" Text="Approve" CommandName="approve" CommandArgument='<%# Eval("Id") %>' CssClass="btn-approve" />
                                <asp:LinkButton runat="server" Text="Reject" CommandName="reject" CommandArgument='<%# Eval("Id") %>' CssClass="btn-reject" />
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
                <asp:Label ID="lblNoApprovals" runat="server" CssClass="a-empty" Text="No properties are awaiting approval." Visible="false" />
            </div>

            <div class="a-panel">
                <div class="a-title">
                    <h2>Recent Users</h2>
                    <a href="Students.aspx" class="view-all-link">View All</a>
                </div>
                <asp:Repeater ID="rptUsers" runat="server">
                    <ItemTemplate>
                        <div class="a-item user-row">
                            <div class="person">
                                <i class="circle-avatar"><%# Eval("Initial") %></i>
                                <div>
                                    <b><%# Eval("FullName") %></b>
                                    <small><%# !string.IsNullOrEmpty(Convert.ToString(Eval("College"))) ? Eval("College") : Eval("City") %></small>
                                </div>
                            </div>
                            <div class="user-meta">
                                <span class='role-pill role-<%# Eval("Role").ToString().ToLower() %>'><%# Eval("Role") %></span>
                                <small class="user-date"><%# Convert.ToDateTime(Eval("JoinedOn")).ToString("dd MMM") %></small>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <div class="a-panel" style="margin-top: 24px;">
            <div class="a-title">
                <h2>Recent Booking Requests</h2>
                <a href="Bookings.aspx" class="view-all-link">View All</a>
            </div>
            <table class="a-table">
                <thead>
                    <tr>
                        <th>STUDENT</th>
                        <th>PROPERTY</th>
                        <th>ROOM</th>
                        <th>DATE</th>
                        <th>STATUS</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptBookings" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><b><%# Eval("StudentName") %></b></td>
                                <td><%# Eval("PropertyName") %></td>
                                <td><%# Eval("RoomType") %></td>
                                <td><%# Eval("RequestDateShort") %></td>
                                <td><span class='status-pill status-<%# Eval("StatusClass") %>'><%# Eval("Status") %></span></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>

        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
