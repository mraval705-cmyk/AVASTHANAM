<%@ Page Title="Review Details" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="ReviewDetails.aspx.cs" Inherits="AVASTHANAM.Owner.ReviewDetails" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <a href="Reviews.aspx">← Reviews</a>
            <h1><asp:Label ID="lblTitle" runat="server" /></h1>
            <p><asp:Label ID="lblProperty" runat="server" /></p>
        </div>
    </div>
    <div class="request-card">
        <div class="request-top">
            <div class="request-person">
                <div class="avatar"><asp:Label ID="lblInitial" runat="server" /></div>
                <div>
                    <h3><asp:Label ID="lblStudentName" runat="server" /></h3>
                    <p><asp:Label ID="lblCollege" runat="server" /> · <asp:Label ID="lblDate" runat="server" /></p>
                </div>
            </div>
            <asp:Label ID="lblStars" runat="server" />
        </div>
        <p class="message">"<asp:Label ID="lblComment" runat="server" />"</p>
        <div class="field full">
            <label>Your reply</label>
            <asp:TextBox ID="txtReply" runat="server" TextMode="MultiLine" />
            <asp:RequiredFieldValidator ID="rfvReply" runat="server" ControlToValidate="txtReply" ErrorMessage="Please write a reply before sending." CssClass="msg" Display="Dynamic" />
        </div>
        <div class="form-actions">
            <asp:Button ID="btnSend" runat="server" Text="Send reply" CssClass="btn primary" OnClick="btnSend_Click" />
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
