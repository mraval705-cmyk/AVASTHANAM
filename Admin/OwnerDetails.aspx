<%@ Page Title="Owner Details" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="OwnerDetails.aspx.cs" Inherits="AVASTHANAM.Admin.OwnerDetails" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <header class="a-head">
        <h1>Owner Details</h1>
        <p>Owner identity and listed properties.</p>
    </header>
    <div class="a-content">
        <div class="a-grid">
            <div class="a-panel">
                <div class="a-title">
                    <h2><asp:Literal ID="litName" runat="server" /></h2>
                    <asp:Label ID="lblStatus" runat="server" CssClass="badge" />
                </div>
                <div class="a-item"><b>Email</b><span><asp:Label ID="lblEmail" runat="server" /></span></div>
                <div class="a-item"><b>Phone</b><span><asp:Label ID="lblPhone" runat="server" /></span></div>
                <div class="a-item"><b>Business</b><span><asp:Label ID="lblBusiness" runat="server" /></span></div>
                <div class="a-item"><b>City</b><span><asp:Label ID="lblCity" runat="server" /></span></div>
                <div class="a-item"><b>Listings</b><span><asp:Label ID="lblPropertyCount" runat="server" /></span></div>
                <div class="a-item"><b>Joined On</b><span><asp:Label ID="lblJoined" runat="server" /></span></div>
            </div>
        </div>
        <p>
            <asp:Button ID="btnToggle" runat="server" CssClass="btn primary" OnClick="btnToggle_Click" />
            <a class="btn" href="Owners.aspx">Back to Owners</a>
        </p>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
