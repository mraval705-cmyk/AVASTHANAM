<%@ Page Title="Manage Bookings" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Bookings.aspx.cs" Inherits="AVASTHANAM.Admin.Bookings" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <header class="a-head">
        <h1>Manage Bookings</h1>
        <p>Overview of all accommodation requests across the platform.</p>
    </header>
    <div class="a-content">
        <div class="a-panel">
            <div class="toolbar">
                <b><asp:Literal ID="litCount" runat="server" /> bookings</b>
                <span>
                    <asp:DropDownList ID="ddlStatus" runat="server">
                        <asp:ListItem Text="All Status" Value="" />
                        <asp:ListItem Text="Pending" Value="Pending" />
                        <asp:ListItem Text="Accepted" Value="Accepted" />
                        <asp:ListItem Text="Rejected" Value="Rejected" />
                        <asp:ListItem Text="Cancelled" Value="Cancelled" />
                    </asp:DropDownList>
                    <asp:Button ID="btnFilter" runat="server" Text="Filter" OnClick="btnFilter_Click" CssClass="btn primary" />
                </span>
            </div>
            <table class="a-table">
                <thead>
                    <tr>
                        <th>Student</th>
                        <th>Property</th>
                        <th>Owner</th>
                        <th>Room</th>
                        <th>Request Date</th>
                        <th>Status</th>
                        <th></th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptBookings" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <div class="person">
                                        <i class="circle"><%# Eval("Initial") %></i>
                                        <div>
                                            <b><%# Eval("StudentName") %></b>
                                            <small><%# Eval("StudentCollege") %></small>
                                        </div>
                                    </div>
                                </td>
                                <td><%# Eval("PropertyName") %></td>
                                <td><%# Eval("OwnerName") %></td>
                                <td><%# Eval("RoomType") %></td>
                                <td><%# Eval("RequestDateText") %></td>
                                <td><span class='badge <%# Eval("StatusClass") %>'><%# Eval("Status") %></span></td>
                                <td><a class="btn small" href='BookingDetails.aspx?id=<%# Eval("Id") %>'>View</a></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
