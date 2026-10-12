<%@ Page Title="Reviews" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Reviews.aspx.cs" Inherits="AVASTHANAM.Owner.Reviews" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Reviews</h1>
            <p>Read and respond to student reviews of your properties.</p>
        </div>
    </div>
    <div class="stats">
        <div class="stat-card"><strong><asp:Literal ID="litAverage" runat="server" /></strong><span>Average rating</span></div>
        <div class="stat-card"><strong><asp:Literal ID="litTotal" runat="server" /></strong><span>Total reviews</span></div>
        <div class="stat-card"><strong><asp:Literal ID="litReplied" runat="server" /></strong><span>Replied</span></div>
    </div>
    <asp:Repeater ID="rptReviews" runat="server">
        <ItemTemplate>
            <div class="request-card">
                <div class="request-top">
                    <div class="request-person">
                        <div class="avatar"><%# Eval("Initial") %></div>
                        <div>
                            <h3><%# Eval("StudentName") %></h3>
                            <p><%# Eval("College") %> · <%# Eval("PropertyName") %></p>
                        </div>
                    </div>
                    <span><%# Eval("Stars") %></span>
                </div>
                <p class="message">"<%# Eval("Comment") %>"</p>
                <p><small><%# Eval("DateText") %></small></p>
                <div class="row-actions">
                    <a class="btn small" href='ReviewDetails.aspx?id=<%# Eval("Id") %>'>View / Reply</a>
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</asp:Content>
