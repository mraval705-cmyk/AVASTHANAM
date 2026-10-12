<%@ Page Title="Compare" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Compare.aspx.cs" Inherits="AVASTHANAM.Guest.Compare" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <section class="page-hero">
        <span>COMPARE PROPERTIES</span>
        <h1>Compare Properties</h1>
        <p>Compare up to 3 properties side by side to find your perfect match.</p>
    </section>
    <section class="compare-section">
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
        <div class="compare-controls">
            <asp:DropDownList ID="ddlProperty" runat="server" />
            <asp:Button ID="btnAdd" runat="server" Text="Add to Compare" CssClass="btn btn-primary" OnClick="btnAdd_Click" />
            <asp:Button ID="btnClear" runat="server" Text="Clear All" CssClass="btn" OnClick="btnClear_Click" />
        </div>

        <asp:Panel ID="pnlEmpty" runat="server" CssClass="compare-empty">
            <h2>Nothing to compare yet</h2>
            <p>Add up to 3 properties from the search results to compare them here.</p>
            <a class="btn btn-primary" href="Explore.aspx">Explore Accommodation</a>
        </asp:Panel>

        <asp:Panel ID="pnlCompare" runat="server">
            <div class="compare-cards">
                <asp:Repeater ID="rptCompareCards" runat="server">
                    <ItemTemplate>
                        <article class="compare-card">
                            <div class='property-image <%# Eval("ImageClass") %>'>
                                <%# (bool)Eval("IsVerified") ? "<span class=\"verified\">★ Verified</span>" : "" %>
                            </div>
                            <div class="compare-card-body">
                                <b><%# Eval("Name") %></b>
                                <small><%# Eval("City") %></small>
                            </div>
                            <div class="compare-card-actions">
                                <a class="btn" href='PropertyDetails.aspx?id=<%# Eval("Id") %>'>View</a>
                                <a class="btn btn-primary" href='PropertyDetails.aspx?id=<%# Eval("Id") %>'>Request</a>
                            </div>
                        </article>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <div class="compare-table-wrap">
                <asp:Repeater ID="rptCompare" runat="server" OnItemCommand="rptCompare_ItemCommand">
                    <HeaderTemplate>
                        <table class="compare-table">
                            <thead>
                                <tr>
                                    <th>Property</th>
                                    <th>City</th>
                                    <th>Area</th>
                                    <th>Type</th>
                                    <th>For</th>
                                    <th>Rent / month</th>
                                    <th>Deposit</th>
                                    <th>Rating</th>
                                    <th>Verified</th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("Name") %></td>
                            <td><%# Eval("City") %></td>
                            <td><%# Eval("Area") %></td>
                            <td><%# Eval("Type") %></td>
                            <td><%# Eval("Gender") %></td>
                            <td><%# Eval("RentText") %></td>
                            <td><%# Eval("DepositText") %></td>
                            <td>★ <%# Eval("RatingText") %></td>
                            <td><%# (bool)Eval("IsVerified") ? "Yes" : "No" %></td>
                            <td>
                                <asp:LinkButton ID="lnkRemove" runat="server" Text="Remove" CommandName="Remove"
                                    CommandArgument='<%# Eval("Id") %>' CausesValidation="false" />
                            </td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                            </tbody>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>
            </div>
        </asp:Panel>
    </section>
</asp:Content>
