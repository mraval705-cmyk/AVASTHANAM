<%@ Page Title="Reviews" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Reviews.aspx.cs" Inherits="AVASTHANAM.Owner.Reviews" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Reviews</h1>
            <p>Read and respond to student reviews of your properties.</p>
        </div>
    </div>

    <div class="stats" style="grid-template-columns: repeat(3, 1fr); margin-bottom: 28px;">
        <div class="stat-card">
            <strong><asp:Literal ID="litTotal" runat="server" /></strong>
            <span>Total Reviews</span>
        </div>
        <div class="stat-card">
            <strong><asp:Literal ID="litAverage" runat="server" /> &#9733;</strong>
            <span>Average Rating</span>
        </div>
        <div class="stat-card">
            <strong><asp:Literal ID="litReplied" runat="server" /></strong>
            <span>Awaiting Reply</span>
        </div>
    </div>

    <asp:Repeater ID="rptReviews" runat="server">
        <ItemTemplate>
            <div class="review-card">
                <div class="review-card-head">
                    <div class="review-student-info">
                        <div class="user-avatar" style="width: 42px; height: 42px; font-size: 15px;"><%# Eval("Initial") %></div>
                        <div class="review-student-text">
                            <h3><%# Eval("StudentName") %></h3>
                            <p><%# Eval("College") %></p>
                        </div>
                    </div>
                    <div class="review-prop-date">
                        <b><%# Eval("PropertyName") %></b>
                        <%# Eval("DateText") %>
                    </div>
                </div>

                <div class="review-stars-row">
                    <span><%# Eval("Stars") %></span>
                    <span><%# Eval("Rating") %>/5</span>
                </div>

                <div class="review-comment">
                    <%# Eval("Comment") %>
                </div>

                <asp:PlaceHolder runat="server" Visible='<%# !string.IsNullOrEmpty(Eval("OwnerReply") as string) %>'>
                    <div class="review-reply-box">
                        <b>Your Response</b>
                        <p><%# Eval("OwnerReply") %></p>
                    </div>
                </asp:PlaceHolder>

                <asp:PlaceHolder runat="server" Visible='<%# string.IsNullOrEmpty(Eval("OwnerReply") as string) %>'>
                    <a class="reply-link" href='ReviewDetails.aspx?id=<%# Eval("Id") %>'>Reply to this review &rarr;</a>
                </asp:PlaceHolder>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</asp:Content>
