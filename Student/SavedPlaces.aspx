<%@ Page Title="Saved Places" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="SavedPlaces.aspx.cs" Inherits="AVASTHANAM.Student.SavedPlaces" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page">
        <header class="acct-head" style="margin-bottom: 24px;">
            <h1>My Saved Places</h1>
            <p><asp:Label ID="lblCount" runat="server" /> places saved</p>
        </header>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

        <div class="saved-places-list">
            <asp:Repeater ID="rptSaved" runat="server" OnItemCommand="rptSaved_ItemCommand">
                <ItemTemplate>
                    <article class="saved-place-card">
                        <div class="saved-place-thumb" style='background-image: url("<%# ResolveUrl(Eval("ImageUrl").ToString()) %>");'></div>
                        <div class="saved-place-info">
                            <div class="saved-place-title-row">
                                <h3><%# Eval("Name") %></h3>
                                <span class="badge-verified">&#10003; Verified</span>
                            </div>
                            <p class="saved-place-sub"><%# Eval("City") %> &bull; <%# Eval("Distance") %></p>
                            <div class="saved-place-badges">
                                <span class="badge-pill"><%# Eval("Type") %></span>
                                <span class="badge-pill"><%# Eval("Gender") %></span>
                                <span class="badge-pill"><span class="stars">&#9733;</span> <%# Eval("RatingText") %></span>
                            </div>
                            <div class="saved-place-actions">
                                <a href='PropertyDetails.aspx?id=<%# Eval("Id") %>' class="btn-primary-sm">View Details</a>
                                <a href='Compare.aspx?add=<%# Eval("Id") %>' class="btn-outline-sm">Compare</a>
                            </div>
                        </div>
                        <div class="saved-place-pricing">
                            <div class="saved-place-rent">
                                <strong><%# Eval("RentText") %></strong><small>/mo</small>
                            </div>
                            <div class="saved-place-deposit">Deposit: <%# Eval("DepositText") %></div>
                            <asp:LinkButton ID="btnRemove" runat="server" CssClass="btn-remove"
                                CommandName="Remove" CommandArgument='<%# Eval("Id") %>' Text="Remove" />
                        </div>
                    </article>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </main>
</asp:Content>
