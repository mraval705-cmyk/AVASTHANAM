<%@ Page Title="Booking Requests" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="BookingRequests.aspx.cs" Inherits="AVASTHANAM.Owner.BookingRequests" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Booking Requests</h1>
            <p>Review and respond to accommodation requests from students.</p>
        </div>
        <div>
            <asp:DropDownList ID="ddlStatus" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged" CssClass="form-control" style="width: auto; min-width: 160px;">
                <asp:ListItem Text="All Requests" Value="" />
                <asp:ListItem Text="Pending" Value="Pending" />
                <asp:ListItem Text="Accepted" Value="Accepted" />
                <asp:ListItem Text="Rejected" Value="Rejected" />
                <asp:ListItem Text="Cancelled" Value="Cancelled" />
            </asp:DropDownList>
        </div>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

    <asp:Repeater ID="rptRequests" runat="server" OnItemCommand="rptRequests_ItemCommand">
        <ItemTemplate>
            <div class="booking-card">
                <div class="booking-card-head">
                    <div class="booking-student-info">
                        <div class="user-avatar" style="width: 44px; height: 44px; font-size: 16px;"><%# Eval("Initial") %></div>
                        <div class="booking-student-text">
                            <h3>
                                <%# Eval("StudentName") %>
                                <span class='<%# "status " + Eval("StatusClass") %>'><%# Eval("Status") %></span>
                            </h3>
                            <p><%# Eval("StudentCollege") %> &bull; <%# Eval("StudentCourse") %></p>
                        </div>
                    </div>
                    <div class="booking-req-date">
                        Requested
                        <b><%# Eval("RequestDateShort") %></b>
                    </div>
                </div>

                <div class="booking-spec-grid">
                    <div class="booking-spec-item">
                        <small>Property</small>
                        <b><%# Eval("PropertyName") %></b>
                    </div>
                    <div class="booking-spec-item">
                        <small>Room Type</small>
                        <b><%# Eval("RoomType") %></b>
                    </div>
                    <div class="booking-spec-item">
                        <small>Move-in Date</small>
                        <b><%# Eval("MoveInText") %></b>
                    </div>
                    <div class="booking-spec-item">
                        <small>Rent</small>
                        <b><%# Eval("RentText") %>/mo</b>
                    </div>
                </div>

                <div class="booking-message-box">
                    &ldquo;<%# Eval("Message") %>&rdquo;
                </div>

                <div class="booking-card-actions">
                    <asp:PlaceHolder runat="server" Visible='<%# Eval("Status").ToString() == "Pending" %>'>
                        <asp:LinkButton runat="server" Text="Accept" CommandName="accept" CommandArgument='<%# Eval("Id") %>' CssClass="btn-accept" />
                        <asp:LinkButton runat="server" Text="Reject" CommandName="reject" CommandArgument='<%# Eval("Id") %>' CssClass="btn-reject" />
                    </asp:PlaceHolder>
                    <asp:LinkButton runat="server" Text="View Details" CommandName="view" CommandArgument='<%# Eval("Id") %>' CssClass="btn-pill" />
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</asp:Content>
