<%@ Page Title="Manage Rooms" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="ManageRooms.aspx.cs" Inherits="AVASTHANAM.Owner.ManageRooms" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Manage Rooms</h1>
            <p>Track room availability and occupancy across your properties.</p>
        </div>
        <a class="btn primary" href="AddRoom.aspx">＋ Add Room</a>
    </div>
    <div class="panel">
        <div class="filterbar">
            <asp:DropDownList ID="ddlProperty" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" />
        </div>
        <asp:Repeater ID="rptRooms" runat="server" OnItemCommand="rptRooms_ItemCommand">
            <HeaderTemplate>
                <table class="room-table">
                    <tr><th>Room</th><th>Property</th><th>Type</th><th>Capacity</th><th>Occupied</th><th>Rent</th><th>Status</th><th>Actions</th></tr>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><%# Eval("Number") %></td>
                    <td><%# Eval("PropertyName") %></td>
                    <td><%# Eval("Type") %></td>
                    <td><%# Eval("Capacity") %></td>
                    <td><%# Eval("Occupied") %></td>
                    <td><%# Eval("RentText") %></td>
                    <td><span class='<%# "status " + Eval("StatusClass") %>'><%# Eval("Status") %></span></td>
                    <td class="row-actions">
                        <asp:LinkButton runat="server" Text="Edit" CommandName="edit" CommandArgument='<%# Eval("Id") %>' CssClass="btn small" />
                        <asp:LinkButton runat="server" Text="Delete" CommandName="delete" CommandArgument='<%# Eval("Id") %>' CssClass="btn small danger" />
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                </table>
            </FooterTemplate>
        </asp:Repeater>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
