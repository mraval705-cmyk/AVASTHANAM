<%@ Page Title="Property Details" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="PropertyDetails.aspx.cs" Inherits="AVASTHANAM.Owner.PropertyDetails" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
<div class="page-head">
<div>
<a href="Properties.aspx">← My Properties</a>
<h1><asp:Label ID="lblName" runat="server" /></h1>
<p>Complete property information and performance</p>
</div>
<div>
<asp:HyperLink ID="lnkEdit" runat="server" CssClass="btn" Text="Edit Property" />
<asp:HyperLink ID="lnkManageRooms" runat="server" CssClass="btn primary" Text="Manage Rooms" />
</div>
</div>
<section class="stats">
<div class="stat">
<span>Total Rooms</span>
<strong><asp:Label ID="lblTotalRooms" runat="server" /></strong>
<small><asp:Label ID="lblOccupiedRooms" runat="server" /> occupied</small>
</div>
<div class="stat">
<span>Occupancy</span>
<strong><asp:Label ID="lblOccupancy" runat="server" /></strong>
<small>Good performance</small>
</div>
<div class="stat">
<span>Monthly Rent</span>
<strong><asp:Label ID="lblRent" runat="server" /></strong>
<small>Deposit <asp:Label ID="lblDeposit" runat="server" /></small>
</div>
<div class="stat">
<span>Rating</span>
<strong><asp:Label ID="lblRating" runat="server" /></strong>
<small><asp:Label ID="lblReviews" runat="server" /> reviews</small>
</div>
</section>
<div class="owner-grid">
<section class="panel">
<div class="property-photo" style="height:260px; overflow:hidden; border-radius:12px; position:relative; padding:0;">
    <img id="imgPropertyMain" runat="server" src="~/Images/properties/r1.jpg" alt="Property Photo" style="width:100%; height:100%; object-fit:cover; display:block;" />
    <span style="position:absolute; bottom:12px; left:12px; background:rgba(46,31,24,0.75); color:#fff; padding:4px 12px; border-radius:8px; font-size:13px; font-weight:500;">
        <asp:Label ID="lblPhotoName" runat="server" />
    </span>
</div>
<h2>About the property</h2>
<p><asp:Label ID="lblDescription" runat="server" /></p>
<div class="fields">
<div class="info">
<small>PROPERTY TYPE</small>
<b><asp:Label ID="lblTypeGender" runat="server" /></b>
</div>
<div class="info">
<small>ADDRESS</small>
<b><asp:Label ID="lblAddress" runat="server" /></b>
</div>
<div class="info">
<small>DISTANCE</small>
<b><asp:Label ID="lblDistance" runat="server" /></b>
</div>
<div class="info">
<small>STATUS</small>
<asp:Label ID="lblStatus" runat="server" CssClass="status active" />
</div>
</div>
</section>
<section class="panel">
<div class="panel-title">
<h2>Facilities</h2>
</div>
<p><asp:Label ID="lblFacilities" runat="server" /></p>
<hr/>
<h2>House Rules</h2>
<p>No smoking · Entry before 11 PM · Visitors in common area only</p>
</section>
</div>
<section class="panel" style="margin-top:20px">
<div class="panel-title">
<h2>Rooms</h2>
</div>
<asp:Repeater ID="rptRooms" runat="server">
<HeaderTemplate>
<table class="room-table">
<tr><th>Room</th><th>Type</th><th>Capacity</th><th>Occupied</th><th>Rent</th><th>Status</th></tr>
</HeaderTemplate>
<ItemTemplate>
<tr>
<td><%# Eval("Number") %></td>
<td><%# Eval("Type") %></td>
<td><%# Eval("Capacity") %></td>
<td><%# Eval("Occupied") %></td>
<td><%# Eval("RentText") %></td>
<td><span class='<%# "status " + Eval("StatusClass") %>'><%# Eval("Status") %></span></td>
</tr>
</ItemTemplate>
<FooterTemplate>
</table>
</FooterTemplate>
</asp:Repeater>
</section>
</asp:Content>
