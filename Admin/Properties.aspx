<%@ Page Title="Manage Properties" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Properties.aspx.cs" Inherits="AVASTHANAM.Admin.Properties" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <header class="a-head">
        <h1>Manage Properties</h1>
        <p>Review, approve, and manage property listings.</p>
    </header>
    <div class="a-content">
        <div class="a-panel">
            <div class="toolbar">
                <b><asp:Literal ID="litCount" runat="server" /> properties total</b>
                <span>
                    <asp:DropDownList ID="ddlCity" runat="server" />
                    <asp:DropDownList ID="ddlStatus" runat="server">
                        <asp:ListItem Text="All Status" Value="" />
                        <asp:ListItem Text="Active" Value="Active" />
                        <asp:ListItem Text="Deactivated" Value="Deactivated" />
                    </asp:DropDownList>
                    <asp:Button ID="btnFilter" runat="server" Text="Filter" OnClick="btnFilter_Click" CssClass="btn primary" />
                    <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" CssClass="btn" />
                </span>
            </div>
            <asp:Repeater ID="rptProperties" runat="server" OnItemCommand="rptProperties_ItemCommand">
                <HeaderTemplate>
                    <table class="a-table">
                        <thead>
                            <tr>
                                <th>Property</th>
                                <th>Owner</th>
                                <th>City</th>
                                <th>Type</th>
                                <th>Rent</th>
                                <th>Verification</th>
                                <th>Availability</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td>
                            <div class="person">
                                <i class="circle"><%# Eval("Name").ToString().Substring(0, 1) %></i>
                                <div>
                                    <b><%# Eval("Name") %></b>
                                    <small><%# Eval("Address") %></small>
                                </div>
                            </div>
                        </td>
                        <td><%# Eval("OwnerName") %></td>
                        <td><%# Eval("City") %></td>
                        <td><%# Eval("Type") %></td>
                        <td><%# Eval("RentText") %></td>
                        <td><span class='badge <%# (bool)Eval("IsVerified") ? "verified" : "pending" %>'><%# (bool)Eval("IsVerified") ? "Verified" : "Pending" %></span></td>
                        <td><span class='badge <%# (bool)Eval("IsActive") ? "active" : "blocked" %>'><%# (bool)Eval("IsActive") ? "Available" : "Unavailable" %></span></td>
                        <td>
                            <div class="actions">
                                <a class="btn small" href='PropertyDetails.aspx?id=<%# Eval("Id") %>'>View</a>
                                <asp:LinkButton runat="server" Text="Approve" Enabled='<%# !(bool)Eval("IsVerified") %>' CommandName="approve" CommandArgument='<%# Eval("Id") %>' CssClass="btn small" />
                                <asp:LinkButton runat="server" Text='<%# (bool)Eval("IsActive") ? "Deactivate" : "Activate" %>' CommandName="toggle" CommandArgument='<%# Eval("Id") %>' CssClass="btn small" />
                                <asp:LinkButton runat="server" Text="Delete" CommandName="delete" CommandArgument='<%# Eval("Id") %>' CssClass="btn small danger" OnClientClick="return confirm('Delete this property?');" />
                            </div>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
