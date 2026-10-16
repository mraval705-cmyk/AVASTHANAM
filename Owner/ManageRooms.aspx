<%@ Page Title="Manage Rooms" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="ManageRooms.aspx.cs" Inherits="AVASTHANAM.Owner.ManageRooms" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Manage Rooms</h1>
            <p>Track room availability and occupancy across your properties.</p>
        </div>
    </div>

    <div class="rooms-toolbar">
        <div class="rooms-filters">
            <asp:DropDownList ID="ddlProperty" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" CssClass="form-control" style="width: auto; min-width: 220px;" />
            <div class="legend-row">
                <span class="legend-item"><span class="dot available"></span> Available</span>
                <span class="legend-item"><span class="dot partial"></span> Partial</span>
                <span class="legend-item"><span class="dot full"></span> Full</span>
                <span class="legend-item"><span class="dot maint"></span> Maintenance</span>
            </div>
        </div>
        <a class="btn primary" href="AddRoom.aspx">+ Add Room</a>
    </div>

    <div class="panel" style="padding: 8px 16px;">
        <asp:Repeater ID="rptRooms" runat="server" OnItemCommand="rptRooms_ItemCommand">
            <HeaderTemplate>
                <table class="owner-table">
                    <thead>
                        <tr>
                            <th>ROOM NO.</th>
                            <th>TYPE</th>
                            <th>CAPACITY</th>
                            <th>OCCUPIED</th>
                            <th>AVAILABLE</th>
                            <th>STATUS</th>
                            <th>ACTIONS</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><b>Room <%# Eval("Number") %></b></td>
                    <td><%# Eval("Type") %></td>
                    <td><%# Eval("Capacity") %></td>
                    <td><%# Eval("Occupied") %></td>
                    <td><span class='<%# Convert.ToInt32(Eval("Available")) > 0 ? "available-count" : "" %>'><%# Eval("Available") %></span></td>
                    <td><span class='<%# "status " + Eval("StatusClass") %>'><%# Eval("Status").ToString() == "Partial" ? "Partially Occupied" : Eval("Status") %></span></td>
                    <td class="table-actions">
                        <asp:LinkButton runat="server" Text="Edit" CommandName="edit" CommandArgument='<%# Eval("Id") %>' />
                        <asp:LinkButton runat="server" Text="Delete" CommandName="delete" CommandArgument='<%# Eval("Id") %>' CssClass="action-delete" OnClientClick="return confirm('Are you sure you want to delete this room?');" />
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
