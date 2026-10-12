<%@ Page Title="Review Details" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ReviewDetails.aspx.cs" Inherits="AVASTHANAM.Admin.ReviewDetails" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <header class="a-head">
        <h1>Review Details</h1>
        <p>Moderation view for a student review.</p>
    </header>
    <div class="a-content">
        <div class="a-grid">
            <div class="a-panel">
                <div class="a-title">
                    <h2><asp:Literal ID="litStudent" runat="server" /></h2>
                    <asp:Label ID="lblStars" runat="server" CssClass="badge" />
                </div>
                <div class="a-item"><b>Property</b><span><asp:Label ID="lblProperty" runat="server" /></span></div>
                <div class="a-item"><b>College</b><span><asp:Label ID="lblCollege" runat="server" /></span></div>
                <div class="a-item"><b>Rating</b><span><asp:Label ID="lblRating" runat="server" /></span></div>
                <div class="a-item"><b>Date</b><span><asp:Label ID="lblDate" runat="server" /></span></div>
            </div>
            <div class="a-panel">
                <div class="a-title"><h2>Comment</h2></div>
                <p><asp:Label ID="lblComment" runat="server" /></p>
                <div class="a-title"><h2>Owner Reply</h2></div>
                <p><asp:Label ID="lblOwnerReply" runat="server" /></p>
            </div>
        </div>
        <p>
            <asp:Button ID="btnRemove" runat="server" Text="Remove Review" CssClass="btn danger" OnClick="btnRemove_Click" />
            <a class="btn" href="Reviews.aspx">Back to Reviews</a>
        </p>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
