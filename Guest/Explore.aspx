<%@ Page Title="Explore" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Explore.aspx.cs" Inherits="AVASTHANAM.Guest.Explore" %>
<asp:Content ID="ExploreContent" ContentPlaceHolderID="MainContent" runat="server">
    <main class="explore-page">
        <div class="explore-wrap">
            <header class="explore-heading">
                <h1>Find your place to belong.</h1>
                <p>Discover verified accommodations across India</p>
            </header>
            <div class="explore-layout">
                <aside class="filter-panel">
                    <div class="filter-title">
                        <h3>Filters</h3>
                        <asp:Button ID="btnClear" runat="server" Text="Clear All" OnClick="btnClear_Click" />
                    </div>
                    <label>
                        City
                        <asp:DropDownList ID="ddlCity" runat="server">
                            <asp:ListItem Text="All Cities" Value="" />
                            <asp:ListItem Text="Ahmedabad" Value="Ahmedabad" />
                            <asp:ListItem Text="Rajkot" Value="Rajkot" />
                            <asp:ListItem Text="Vadodara" Value="Vadodara" />
                            <asp:ListItem Text="Pune" Value="Pune" />
                            <asp:ListItem Text="Bengaluru" Value="Bengaluru" />
                        </asp:DropDownList>
                    </label>
                    <label>
                        Property Type
                        <asp:DropDownList ID="ddlType" runat="server">
                            <asp:ListItem Text="All Types" Value="" />
                            <asp:ListItem Text="Hostel" Value="Hostel" />
                            <asp:ListItem Text="PG" Value="PG" />
                            <asp:ListItem Text="Co-Living" Value="Co-Living" />
                        </asp:DropDownList>
                    </label>
                    <fieldset>
                        <legend>For</legend>
                        <div class="filter-pills">
                            <asp:Button ID="btnAll" runat="server" Text="All" CssClass="selected" OnClick="btnAll_Click" />
                            <asp:Button ID="btnMale" runat="server" Text="Male" OnClick="btnMale_Click" />
                            <asp:Button ID="btnFemale" runat="server" Text="Female" OnClick="btnFemale_Click" />
                            <asp:Button ID="btnCoEd" runat="server" Text="Co-ed" OnClick="btnCoEd_Click" />
                        </div>
                    </fieldset>
                    <fieldset>
                        <legend>Monthly Rent (₹)</legend>
                        <div class="rent-inputs">
                            <asp:TextBox ID="txtMinRent" runat="server" placeholder="Min" />
                            <asp:TextBox ID="txtMaxRent" runat="server" placeholder="Max" />
                        </div>
                    </fieldset>
                    <fieldset class="checks">
                        <legend>Amenities</legend>
                        <label>
                            <asp:CheckBox ID="chkWiFi" runat="server" /> WiFi
                        </label>
                        <label>
                            <asp:CheckBox ID="chkFood" runat="server" /> Food Included
                        </label>
                        <label>
                            <asp:CheckBox ID="chkLaundry" runat="server" /> Laundry
                        </label>
                        <label>
                            <asp:CheckBox ID="chkParking" runat="server" /> Parking
                        </label>
                        <label>
                            <asp:CheckBox ID="chkVerified" runat="server" /> Verified Only
                        </label>
                    </fieldset>
                    <asp:Button ID="btnFilter" runat="server" Text="Apply Filters" CssClass="btn primary" OnClick="btnFilter_Click" />
                </aside>
                <section class="explore-results">
                    <asp:Label ID="lblCount" runat="server" CssClass="result-count" />
                    <asp:Repeater ID="rptProperties" runat="server">
                        <ItemTemplate>
                            <article class="result-card">
                                <div class='result-image <%# Eval("ImageClass") %>' style='background-image: url("<%# ResolveUrl(Eval("ImageUrl").ToString()) %>"); background-size: cover; background-position: center;'>
                                    <%# (bool)Eval("IsVerified") ? "<b>★ Verified</b>" : "" %>
                                    <em class='gender-<%# Eval("Gender") != null ? Eval("Gender").ToString().ToLower().Replace("-", "") : "" %>'><%# Eval("Gender") %></em>
                                    <a class="wish" href='PropertyDetails.aspx?id=<%# Eval("Id") %>' title="Save this property">♡</a>
                                </div>
                                <div class="result-info">
                                    <h3><%# Eval("Name") %> <span>★ <%# Eval("RatingText") %> <small>(<%# Eval("ReviewCount") %>)</small></span></h3>
                                    <p>⌖ <%# Eval("Address") %></p>
                                    <p class="distance">⌾ <%# Eval("Distance") %></p>
                                    <div class="result-price">
                                        <strong><%# Eval("RentText") %> <small>/ month</small></strong>
                                        <small>Deposit: <%# Eval("DepositText") %></small>
                                    </div>
                                    <p class="amenities"><%# Eval("FacilityText") %></p>
                                    <i><%# Eval("Type") %></i>
                                    <div class="result-actions">
                                        <a href='Compare.aspx?add=<%# Eval("Id") %>' class='<%# IsInCompare((int)Eval("Id")) ? "in-compare" : "" %>'><%# IsInCompare((int)Eval("Id")) ? "&#10003; In Compare" : "+ Compare" %></a>
                                        <a href='PropertyDetails.aspx?id=<%# Eval("Id") %>'>View Details</a>
                                    </div>
                                </div>
                            </article>
                        </ItemTemplate>
                    </asp:Repeater>
                </section>
            </div>
        </div>
    </main>
</asp:Content>
