<%@ Page Title="Request Details" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="BookingRequestDetails.aspx.cs" Inherits="AVASTHANAM.Owner.BookingRequestDetails" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <a href="BookingRequests.aspx">← Booking Requests</a>
            <h1><asp:Label ID="lblTitle" runat="server" /></h1>
            <p>Request #<asp:Label ID="lblCode" runat="server" /></p>
        </div>
    </div>
    <div class="request-card">
        <div class="request-top">
            <div class="request-person">
                <div class="avatar"><asp:Label ID="lblInitial" runat="server" /></div>
                <div>
                    <h3><asp:Label ID="lblStudentName" runat="server" /></h3>
                    <p id="pStudentMeta" runat="server"><asp:Label ID="lblStudentMeta" runat="server" /></p>
                </div>
            </div>
            <asp:Label ID="lblStatus" runat="server" CssClass="status pending" />
        </div>
        <div class="detail-cards">
            <div id="cardEmail" runat="server" class="detail-card"><small>EMAIL</small><b><asp:Label ID="lblEmail" runat="server" /></b></div>
            <div id="cardPhone" runat="server" class="detail-card"><small>PHONE</small><b><asp:Label ID="lblPhone" runat="server" /></b></div>
            <div id="cardProperty" runat="server" class="detail-card"><small>PROPERTY</small><b><asp:Label ID="lblProperty" runat="server" /></b></div>
            <div id="cardRoomType" runat="server" class="detail-card"><small>ROOM TYPE</small><b><asp:Label ID="lblRoomType" runat="server" /></b></div>
            <div id="cardRent" runat="server" class="detail-card"><small>RENT</small><b><asp:Label ID="lblRent" runat="server" /></b></div>
            <div id="cardMoveIn" runat="server" class="detail-card"><small>MOVE-IN</small><b><asp:Label ID="lblMoveIn" runat="server" /></b></div>
            <div id="cardDuration" runat="server" class="detail-card"><small>DURATION</small><b><asp:Label ID="lblDuration" runat="server" /></b></div>
            <div id="cardRequestDate" runat="server" class="detail-card"><small>REQUESTED ON</small><b><asp:Label ID="lblRequestDate" runat="server" /></b></div>
        </div>
        <p id="pMessage" runat="server" class="message">"<asp:Label ID="lblRequestMessage" runat="server" />"</p>
        <div class="modal-foot">
            <asp:Button ID="btnAccept" runat="server" Text="Accept Request" CssClass="btn primary" OnClick="btnAccept_Click" />
            <asp:Button ID="btnReject" runat="server" Text="Reject Request" CssClass="btn" OnClick="btnReject_Click" />
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
