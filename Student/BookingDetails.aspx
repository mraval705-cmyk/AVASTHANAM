<%@ Page Title="Booking Details" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="BookingDetails.aspx.cs" Inherits="AVASTHANAM.Student.BookingDetails" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page narrow">
        <nav class="crumbs"><a href="Home.aspx">Home</a> / <a href="Profile.aspx">Account</a> / <a href="BookingHistory.aspx">Booking History</a></nav>
        <header class="acct-head" style="margin-bottom: 22px;">
            <h1>Booking Details</h1>
            <p>Complete information and status for this accommodation request</p>
        </header>

        <section class="panel">
            <div class="page-title"><h2>Booking Details</h2><span><asp:Label ID="lblName" runat="server" Text="Booking" /></span></div>
            <p style="color: #9a7b6e; font-size: 13px; margin: 0 0 14px;"><asp:Label ID="lblSub" runat="server" /></p>
            <div class="info-list">
                <div class="info-item"><small>Status</small><b><asp:Label ID="lblStatus" runat="server" /></b></div>
                <div class="info-item"><small>Booking Code</small><b><asp:Label ID="lblCode" runat="server" /></b></div>
                <div class="info-item"><small>Room Type</small><b><asp:Label ID="lblRoomType" runat="server" /></b></div>
                <div class="info-item"><small>Monthly Rent</small><b><asp:Label ID="lblRent" runat="server" /></b></div>
                <div class="info-item"><small>Owner</small><b><asp:Label ID="lblOwner" runat="server" /></b></div>
                <div class="info-item"><small>Requested On</small><b><asp:Label ID="lblRequestDate" runat="server" /></b></div>
                <div class="info-item"><small>Move-in Date</small><b><asp:Label ID="lblMoveIn" runat="server" /></b></div>
                <div class="info-item"><small>Duration</small><b><asp:Label ID="lblDuration" runat="server" /></b></div>
                <div class="info-item"><small>Guardian</small><b><asp:Label ID="lblGuardian" runat="server" /></b></div>
                <div class="info-item"><small>Message</small><b><asp:Label ID="lblBookingMessage" runat="server" /></b></div>
            </div>
            <a href="BookingHistory.aspx" class="outline" style="margin-top: 16px; display: inline-block;">&larr; Back to history</a>
            <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
        </section>
    </main>
</asp:Content>
