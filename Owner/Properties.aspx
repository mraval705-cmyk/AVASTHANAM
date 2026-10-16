<%@ Page Title="My Properties" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="Properties.aspx.cs" Inherits="AVASTHANAM.Owner.Properties" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>My Properties</h1>
            <p>Manage all your listed accommodations.</p>
        </div>
    </div>

    <div class="list-bar">
        <span class="list-count"><asp:Label ID="lblCount" runat="server" /></span>
        <a class="btn primary" href="AddProperty.aspx">+ Add Property</a>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

    <asp:Repeater ID="rptProperties" runat="server" OnItemCommand="rptProperties_ItemCommand">
        <ItemTemplate>
            <div class="property-card-wide">
                <img class="property-thumb-lg" src='<%# ResolveUrl("~/Images/properties/" + Eval("ImageClass") + ".jpg") %>' alt='<%# Eval("Name") %>' />
                <div class="property-wide-body">
                    <div class="property-wide-head">
                        <h3><%# Eval("Name") %></h3>
                        <%# Convert.ToBoolean(Eval("IsVerified")) ? "<span class='verified-badge'>&#10003; Verified</span>" : "" %>
                    </div>
                    <p class="property-wide-address"><%# Eval("Address") %></p>
                    <div class="property-wide-meta">
                        <span><%# Eval("Type") %></span>
                        <span>&bull;</span>
                        <span><%# Eval("RentText") %>/month</span>
                        <span>&bull;</span>
                        <span><%# Eval("Gender") %></span>
                        <span>&bull;</span>
                        <span>&#9733; <%# Eval("RatingText") %></span>
                    </div>
                    <div class="property-wide-actions">
                        <asp:LinkButton runat="server" Text="View" CommandName="view" CommandArgument='<%# Eval("Id") %>' CssClass="btn-pill" />
                        <asp:LinkButton runat="server" Text="Edit" CommandName="edit" CommandArgument='<%# Eval("Id") %>' CssClass="btn-pill" />
                        <asp:LinkButton runat="server" Text="Manage Rooms" CommandName="manage_rooms" CommandArgument='<%# Eval("Id") %>' CssClass="btn-pill" />
                        <asp:LinkButton runat="server" Text="Delete" CommandName="delete" CommandArgument='<%# Eval("Id") %>' CssClass="btn-pill danger" OnClientClick="return confirm('Are you sure you want to delete this property?');" />
                    </div>
                </div>
                <div class="property-wide-status">
                    <span class='<%# Convert.ToBoolean(Eval("IsActive")) ? "status active" : "status full" %>'><%# Eval("StatusText") %></span>
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</asp:Content>
