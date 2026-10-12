<%@ Page Title="Manage Reviews" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Reviews.aspx.cs" Inherits="AVASTHANAM.Admin.Reviews" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <header class="a-head">
        <h1>Manage Reviews</h1>
        <p>Moderate student reviews across all properties.</p>
    </header>
    <div class="a-content">
        <div class="a-panel">
            <div class="a-title">
                <asp:DropDownList ID="ddlProperty" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" CssClass="a-select" />
                <span><asp:Literal ID="litCount" runat="server" /> reviews</span>
            </div>
            <asp:Repeater ID="rptReviews" runat="server" OnItemCommand="rptReviews_ItemCommand">
                <ItemTemplate>
                    <div class="review">
                        <div class="a-item">
                            <div class="person">
                                <i class="circle"><%# Eval("Initial") %></i>
                                <div>
                                    <b><%# Eval("StudentName") %></b>
                                    <small><%# Eval("PropertyName") %> &middot; <%# Eval("DateText") %></small>
                                </div>
                            </div>
                            <div>
                                <span class="badge"><%# Eval("Stars") %></span>
                                <asp:LinkButton runat="server" Text="Remove" CommandName="remove" CommandArgument='<%# Eval("Id") %>' CssClass="btn small danger" OnClientClick="return confirm('Remove this review?');" />
                                <a class="btn small" href='ReviewDetails.aspx?id=<%# Eval("Id") %>'>Details</a>
                            </div>
                        </div>
                        <p><%# Eval("Comment") %></p>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
