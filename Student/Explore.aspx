<%@ Page Title="Explore" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="Explore.aspx.cs" Inherits="AVASTHANAM.Student.Explore" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page">
        <section class="welcome">
            <span>EXPLORE</span>
            <h1>Find your place to belong.</h1>
            <p>Discover verified accommodations across India</p>
        </section>

        <div class="explore-layout">
            <!-- Filters: city, type, gender (for), monthly rent and facilities. -->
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
                        <asp:ListItem Text="Pune" Value="Pune" />
                        <asp:ListItem Text="Bengaluru" Value="Bengaluru" />
                        <asp:ListItem Text="Vadodara" Value="Vadodara" />
                    </asp:DropDownList>
                </label>
                <label>
                    Property Type
                    <asp:DropDownList ID="ddlType" runat="server">
                        <asp:ListItem Text="All Types" Value="" />
                        <asp:ListItem Text="PG" Value="PG" />
                        <asp:ListItem Text="Hostel" Value="Hostel" />
                        <asp:ListItem Text="Co-Living" Value="Co-Living" />
                    </asp:DropDownList>
                </label>
                <label>
                    For
                    <asp:DropDownList ID="ddlGender" runat="server">
                        <asp:ListItem Text="Anyone" Value="" />
                        <asp:ListItem Text="Male" Value="Male" />
                        <asp:ListItem Text="Female" Value="Female" />
                        <asp:ListItem Text="Co-ed" Value="Co-ed" />
                    </asp:DropDownList>
                </label>
                <div class="filter-block">
                    <span class="filter-label">MONTHLY RENT (&#8377;)</span>
                    <div class="rent-inputs">
                        <asp:TextBox ID="txtMinRent" runat="server" placeholder="Min" />
                        <asp:TextBox ID="txtMaxRent" runat="server" placeholder="Max" />
                    </div>
                </div>
                <div class="filter-block checks">
                    <span class="filter-label">Facilities</span>
                    <asp:CheckBoxList ID="cblFacilities" runat="server" RepeatLayout="Flow" CssClass="facility-list">
                        <asp:ListItem Text="WiFi" Value="WiFi" />
                        <asp:ListItem Text="Food" Value="Food" />
                        <asp:ListItem Text="Laundry" Value="Laundry" />
                        <asp:ListItem Text="Power Backup" Value="Power Backup" />
                        <asp:ListItem Text="CCTV" Value="CCTV" />
                        <asp:ListItem Text="Parking" Value="Parking" />
                    </asp:CheckBoxList>
                </div>
                <asp:Button ID="btnApply" runat="server" Text="Apply Filters" CssClass="primary" OnClick="btnApply_Click" style="margin-top: 16px;" />
                <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
            </aside>

            <section class="explore-results">
                <p class="results-count"><asp:Label ID="lblCount" runat="server" /></p>
                <asp:Repeater ID="rptProperties" runat="server">
                    <ItemTemplate>
                        <article class="result-card">
                            <div class='result-image <%# Eval("ImageClass") %>'>
                                <b><%# VerifiedBadge(Eval("IsVerified")) %></b>
                                <em><%# Eval("Gender") %></em>
                            </div>
                            <div class="result-info">
                                <h3><%# Eval("Name") %> <span>&#9733; <%# Eval("RatingText") %> <small>(<%# Eval("ReviewCount") %>)</small></span></h3>
                                <p>&#8982; <%# Eval("Address") %></p>
                                <p class="distance">&#9678; <%# Eval("Distance") %></p>
                                <div class="result-price">
                                    <strong><%# Eval("RentText") %> <small>/ month</small></strong>
                                    <small>Deposit: <%# Eval("DepositText") %></small>
                                </div>
                                <p class="amenities"><%# Eval("FacilityText") %></p>
                                <i><%# Eval("Type") %></i>
                                <div class="result-actions">
                                    <a href='PropertyDetails.aspx?id=<%# Eval("Id") %>'>View Details</a>
                                </div>
                            </div>
                        </article>
                    </ItemTemplate>
                </asp:Repeater>
            </section>
        </div>
    </main>
</asp:Content>
