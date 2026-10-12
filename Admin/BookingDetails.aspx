<%@ Page Title="Booking Details" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="BookingDetails.aspx.cs" Inherits="AVASTHANAM.Admin.BookingDetails" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <header class="a-head">
        <h1>Booking Details</h1>
        <p>Accommodation request information.</p>
    </header>
    <div class="a-content">
        <div class="a-grid">
            <div class="a-panel">
                <div class="a-title">
                    <h2><asp:Literal ID="litCode" runat="server" /></h2>
                    <asp:Label ID="lblStatus" runat="server" CssClass="badge" />
                </div>
                <div class="a-item"><b>Property</b><span><asp:Label ID="lblProperty" runat="server" /></span></div>
                <div class="a-item"><b>Owner</b><span><asp:Label ID="lblOwner" runat="server" /></span></div>
                <div class="a-item"><b>Room Type</b><span><asp:Label ID="lblRoomType" runat="server" /></span></div>
                <div class="a-item"><b>Rent</b><span><asp:Label ID="lblRent" runat="server" /></span></div>
                <div class="a-item"><b>Duration</b><span><asp:Label ID="lblDuration" runat="server" /></span></div>
                <div class="a-item"><b>Request Date</b><span><asp:Label ID="lblRequestDate" runat="server" /></span></div>
                <div class="a-item"><b>Move-in Date</b><span><asp:Label ID="lblMoveIn" runat="server" /></span></div>
            </div>
            <div class="a-panel">
                <div class="a-title"><h2>Student</h2></div>
                <div class="a-item"><b>Name</b><span><asp:Label ID="lblStudentName" runat="server" /></span></div>
                <div class="a-item"><b>Email</b><span><asp:Label ID="lblStudentEmail" runat="server" /></span></div>
                <div class="a-item"><b>Phone</b><span><asp:Label ID="lblStudentPhone" runat="server" /></span></div>
                <div class="a-item"><b>College</b><span><asp:Label ID="lblCollege" runat="server" /></span></div>
                <div class="a-item"><b>Course</b><span><asp:Label ID="lblCourse" runat="server" /></span></div>
                <div class="a-item"><b>Guardian</b><span><asp:Label ID="lblGuardian" runat="server" /></span></div>
                <div class="a-title"><h2>Message</h2></div>
                <p><asp:Label ID="lblMessageText" runat="server" /></p>
            </div>
        </div>
        <p><a class="btn" href="Bookings.aspx">Back to Bookings</a></p>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
