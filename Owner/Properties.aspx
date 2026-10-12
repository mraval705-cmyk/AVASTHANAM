<%@ Page Title="My Properties" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Properties.aspx.cs" Inherits="AVASTHANAM.Owner.Properties" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>My Properties</h1>
            <p>Manage all your listed accommodations.</p>
        </div>
    </div>
    <div class="list-bar">
        <span><asp:Label ID="lblCount" runat="server" /></span>
        <a class="btn primary" href="AddProperty.aspx">＋ Add Property</a>
    </div>
    <div class="panel">
        <asp:Repeater ID="rptProperties" runat="server" OnItemCommand="rptProperties_ItemCommand">
            <ItemTemplate>
                <div class="property-row">
                    <img class="property-thumb" src="../Images/properties/<%# Eval("ImageClass") %>.jpg" alt="<%# Eval("Name") %>" />
                    <div style="flex:1">
                        <h3><%# Eval("Name") %></h3>
                        <p><%# Eval("Address") %></p>
                        <div class="property-meta">
                            <span><%# Eval("RentText") %> / month</span>
                            <span>Deposit <%# Eval("DepositText") %></span>
                            <span><%# Eval("Type") %></span>
                            <span><%# Eval("Gender") %></span>
                            <span>★ <%# Eval("RatingText") %> (<%# Eval("ReviewCount") %>)</span>
                        </div>
                    </div>
                    <span class='<%# Convert.ToBoolean(Eval("IsActive")) ? "status active" : "status full" %>'><%# Eval("StatusText") %></span>
                    <div class="row-actions">
                        <asp:LinkButton runat="server" Text="View" CommandName="view" CommandArgument='<%# Eval("Id") %>' CssClass="btn small" />
                        <asp:LinkButton runat="server" Text="Edit" CommandName="edit" CommandArgument='<%# Eval("Id") %>' CssClass="btn small" />
                        <asp:LinkButton runat="server" Text="Delete" CommandName="delete" CommandArgument='<%# Eval("Id") %>' CssClass="btn small danger" />
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
