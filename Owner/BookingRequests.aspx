<%@ Page Title="Booking Requests" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="BookingRequests.aspx.cs" Inherits="AVASTHANAM.Owner.BookingRequests" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Booking Requests</h1>
            <p>Review and respond to accommodation requests from students.</p>
        </div>
    </div>
    <div class="filterbar">
        <asp:DropDownList ID="ddlStatus" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
            <asp:ListItem Text="All Status" Value="" />
            <asp:ListItem Text="Pending" Value="Pending" />
            <asp:ListItem Text="Accepted" Value="Accepted" />
            <asp:ListItem Text="Rejected" Value="Rejected" />
            <asp:ListItem Text="Cancelled" Value="Cancelled" />
        </asp:DropDownList>
    </div>
    <asp:Repeater ID="rptRequests" runat="server" OnItemCommand="rptRequests_ItemCommand">
        <ItemTemplate>
            <div class="request-card">
                <div class="request-top">
                    <div class="request-person">
                        <div class="avatar"><%# Eval("Initial") %></div>
                        <div>
                            <h3><%# Eval("StudentName") %></h3>
                            <p><%# Eval("StudentCollege") %> · <%# Eval("StudentCourse") %></p>
                        </div>
                    </div>
                    <span class='<%# "status " + Eval("StatusClass") %>'><%# Eval("Status") %></span>
                </div>
                <div class="request-data">
                    <div><small>Property</small><b><%# Eval("PropertyName") %></b></div>
                    <div><small>Room Type</small><b><%# Eval("RoomType") %></b></div>
                    <div><small>Rent</small><b><%# Eval("RentText") %></b></div>
                    <div><small>Move-in</small><b><%# Eval("MoveInText") %></b></div>
                </div>
                <p class="message"><%# Eval("Message") %></p>
                <div class="row-actions">
                    <asp:LinkButton runat="server" Text="View" CommandName="view" CommandArgument='<%# Eval("Id") %>' CssClass="btn small" />
                    <asp:LinkButton runat="server" Text="Accept" CommandName="accept" CommandArgument='<%# Eval("Id") %>' CssClass="btn small primary" />
                    <asp:LinkButton runat="server" Text="Reject" CommandName="reject" CommandArgument='<%# Eval("Id") %>' CssClass="btn small" />
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>
    <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
</asp:Content>
