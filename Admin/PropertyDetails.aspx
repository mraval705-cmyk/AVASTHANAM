<%@ Page Title="Property Details" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="PropertyDetails.aspx.cs" Inherits="AVASTHANAM.Admin.PropertyDetails" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <header class="a-head">
        <h1>Property Details</h1>
        <p>Verification information for this listing.</p>
    </header>
    <div class="a-content">
        <div class="a-grid">
            <div class="a-panel">
                <div class="a-title">
                    <h2><asp:Literal ID="litName" runat="server" /></h2>
                    <asp:Label ID="lblStatus" runat="server" CssClass="badge" />
                </div>
                <div class="a-item"><b>City</b><span><asp:Label ID="lblCity" runat="server" /></span></div>
                <div class="a-item"><b>Area</b><span><asp:Label ID="lblArea" runat="server" /></span></div>
                <div class="a-item"><b>Address</b><span><asp:Label ID="lblAddress" runat="server" /></span></div>
                <div class="a-item"><b>Type</b><span><asp:Label ID="lblType" runat="server" /></span></div>
                <div class="a-item"><b>Gender</b><span><asp:Label ID="lblGender" runat="server" /></span></div>
                <div class="a-item"><b>Rent</b><span><asp:Label ID="lblRent" runat="server" /></span></div>
                <div class="a-item"><b>Deposit</b><span><asp:Label ID="lblDeposit" runat="server" /></span></div>
                <div class="a-item"><b>Owner</b><span><asp:Label ID="lblOwner" runat="server" /></span></div>
                <div class="a-item"><b>Rating</b><span><asp:Label ID="lblRating" runat="server" /></span></div>
                <div class="a-item"><b>Verification</b><span><asp:Label ID="lblVerified" runat="server" /></span></div>
            </div>
            <div class="a-panel">
                <div class="a-title"><h2>Description</h2></div>
                <p><asp:Label ID="lblDescription" runat="server" /></p>
                <div class="a-title"><h2>Facilities</h2></div>
                <p><asp:Label ID="lblFacilities" runat="server" /></p>
            </div>
        </div>
        <p>
            <asp:Button ID="btnApprove" runat="server" Text="Approve" CssClass="btn primary" OnClick="btnApprove_Click" />
            <asp:Button ID="btnDeactivate" runat="server" Text="Deactivate" CssClass="btn danger" OnClick="btnDeactivate_Click" />
            <a class="btn" href="Properties.aspx">Back to Properties</a>
        </p>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
