<%@ Page Title="Manage Owners" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Owners.aspx.cs" Inherits="AVASTHANAM.Admin.Owners" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <header class="a-head">
        <h1>Manage Owners</h1>
        <p>View and manage registered property owners.</p>
    </header>
    <div class="a-content">
        <div class="a-panel">
            <div class="toolbar">
                <b><asp:Literal ID="litCount" runat="server" /> owners registered</b>
                <span>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search owners..." />
                    <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" CssClass="btn primary" />
                </span>
            </div>
            <asp:Repeater ID="rptOwners" runat="server" OnItemCommand="rptOwners_ItemCommand">
                <HeaderTemplate>
                    <table class="a-table">
                        <thead>
                            <tr>
                                <th>Owner</th>
                                <th>Email</th>
                                <th>Phone</th>
                                <th>Properties</th>
                                <th>City</th>
                                <th>Status</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td>
                            <div class="person">
                                <i class="circle"><%# Eval("Initial") %></i>
                                <div><b><%# Eval("FullName") %></b></div>
                            </div>
                        </td>
                        <td><%# Eval("Email") %></td>
                        <td><%# Eval("Phone") %></td>
                        <td><%# Eval("PropertyCount") %></td>
                        <td><%# Eval("City") %></td>
                        <td><span class='badge <%# Eval("StatusClass") %>'><%# Eval("Status") %></span></td>
                        <td>
                            <div class="actions">
                                <asp:LinkButton runat="server" Text='<%# Eval("Status").ToString() == "Active" ? "Block" : "Unblock" %>' CommandName="toggle" CommandArgument='<%# Eval("Id") %>' CssClass="btn small" />
                                <a class="btn small" href='OwnerDetails.aspx?id=<%# Eval("Id") %>'>Details</a>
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
