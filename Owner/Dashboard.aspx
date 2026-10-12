<%@ Page Title="Owner Dashboard" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="AVASTHANAM.Owner.Dashboard" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Good evening, Rameshbhai Patel</h1>
            <p>Manage your properties and accommodation requests.</p>
        </div>
        <a class="btn primary" href="AddProperty.aspx">＋ Add Property</a>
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
                <a href="BookingRequests.aspx">View All →</a>
            </div>
            <asp:Repeater ID="rptRequests" runat="server" OnItemCommand="rptRequests_ItemCommand">
                <ItemTemplate>
                    <div class="request-item">
                        <div class="request-avatar"><%# Eval("Initial") %></div>
                        <div class="request-info">
                            <b><%# Eval("StudentName") %></b>
                            <p><%# Eval("StudentCollege") %> · <%# Eval("StudentCourse") %></p>
                            <small><%# Eval("PropertyName") %> — <%# Eval("RoomType") %></small>
                            <small>Move-in: <%# Eval("MoveInText") %></small>
                        </div>
                        <div class="request-actions">
                            <span class='<%# "status " + Eval("StatusClass") %>'><%# Eval("Status") %></span>
                            <div>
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
            <div class="property-item">
                <img src="../Images/properties/r1.jpg" alt="Shree Residency" />
                <div class="property-info">
                    <b>Shree Residency</b>
                    <p>Ahmedabad · PG</p>
                </div>
                <span class="status active">Active</span>
            </div>
            <div class="property-item">
                <img src="../Images/properties/r2.jpg" alt="Ananya Girls Hostel" />
                <div class="property-info">
                    <b>Ananya Girls Hostel</b>
                    <p>Pune · Hostel</p>
                </div>
                <span class="status active">Active</span>
            </div>
            <div class="property-item">
                <img src="../Images/properties/r3.jpg" alt="Greenview PG" />
                <div class="property-info">
                    <b>Greenview PG</b>
                    <p>Bengaluru · PG</p>
                </div>
                <span class="status active">Active</span>
            </div>
        </section>
    </div>
</asp:Content>
