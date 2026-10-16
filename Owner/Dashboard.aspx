<%@ Page Title="Owner Dashboard" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="AVASTHANAM.Owner.Dashboard" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1><asp:Label ID="lblGreeting" runat="server" Text="Good evening, Rameshbhai Patel" /></h1>
            <p>Manage your properties and accommodation requests.</p>
        </div>
    </div>

    <section class="stats">
        <div class="stat-card">
            <strong><asp:Label ID="lblTotalProperties" runat="server" /></strong>
            <span>Total Properties</span>
        </div>
        <div class="stat-card">
            <strong><asp:Label ID="lblAvailableRooms" runat="server" /></strong>
            <span>Available Rooms</span>
        </div>
        <div class="stat-card">
            <strong><asp:Label ID="lblOccupiedRooms" runat="server" /></strong>
            <span>Occupied Rooms</span>
        </div>
        <div class="stat-card">
            <strong><asp:Label ID="lblPendingRequests" runat="server" /></strong>
            <span>Pending Requests</span>
        </div>
    </section>

    <div class="owner-grid">
        <section class="panel">
            <div class="panel-title">
                <h2>Recent Booking Requests</h2>
                <a href="BookingRequests.aspx">View All</a>
            </div>
            <asp:Repeater ID="rptRequests" runat="server" OnItemCommand="rptRequests_ItemCommand">
                <ItemTemplate>
                    <div class="request-item">
                        <div class="request-avatar"><%# Eval("Initial") %></div>
                        <div class="request-info">
                            <b><%# Eval("StudentName") %></b>
                            <p><%# Eval("StudentCollege") %> &bull; <%# Eval("StudentCourse") %></p>
                            <small><%# Eval("PropertyName") %> &mdash; <%# Eval("RoomType") %></small>
                            <small>Move-in: <%# Eval("MoveInText") %></small>
                        </div>
                        <div class="request-actions">
                            <span class='<%# "status " + Eval("StatusClass") %>'><%# Eval("Status") %></span>
                            <div class="request-actions-row">
                                <asp:LinkButton runat="server" Text="Accept" CommandName="accept" CommandArgument='<%# Eval("Id") %>' CssClass="btn-accept" />
                                <asp:LinkButton runat="server" Text="Reject" CommandName="reject" CommandArgument='<%# Eval("Id") %>' CssClass="btn-reject" />
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
        </section>

        <section class="panel">
            <div class="panel-title">
                <h2>My Properties</h2>
                <a href="Properties.aspx">View All</a>
            </div>
            <asp:Repeater ID="rptProperties" runat="server">
                <ItemTemplate>
                    <div class="property-item">
                        <img src='<%# ResolveUrl("~/Images/properties/" + Eval("ImageClass") + ".jpg") %>' class="property-thumb-sm" alt='<%# Eval("Name") %>' />
                        <div class="property-info">
                            <b><%# Eval("Name") %></b>
                            <p><%# Eval("City") %> &bull; <%# Eval("Type") %></p>
                        </div>
                        <span class="status active">Active</span>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </section>
    </div>
</asp:Content>
