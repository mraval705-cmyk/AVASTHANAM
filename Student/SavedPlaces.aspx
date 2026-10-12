<%@ Page Title="Saved Places" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="SavedPlaces.aspx.cs" Inherits="AVASTHANAM.Student.SavedPlaces" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page narrow">
        <header class="acct-head" style="margin-bottom: 22px;">
            <h1>My Saved Places</h1>
            <p><asp:Label ID="lblCount" runat="server" /> places saved</p>
        </header>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

        <div class="mini-property-grid">
            <asp:Repeater ID="rptSaved" runat="server" OnItemCommand="rptSaved_ItemCommand">
                <ItemTemplate>
                    <article>
                        <img class="mp-photo" src="../Images/properties/<%# Eval("ImageClass") %>.jpg" alt="<%# Eval("Name") %>" />
                        <h3><%# Eval("Name") %></h3>
                        <p><%# Eval("City") %> &middot; <%# Eval("Distance") %></p>
                        <b><%# Eval("RentText") %>/mo</b>
                        <div style="display: flex; gap: 8px; margin-top: 12px;">
                            <a href='PropertyDetails.aspx?id=<%# Eval("Id") %>' class="outline">View</a>
                            <a href='Compare.aspx' class="outline">Compare</a>
                            <asp:LinkButton ID="btnRemove" runat="server" CssClass="outline"
                                CommandName="Remove" CommandArgument='<%# Eval("Id") %>' Text="Remove" />
                        </div>
                    </article>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </main>
</asp:Content>
