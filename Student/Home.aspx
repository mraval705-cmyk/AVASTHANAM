<%@ Page Title="Student Home" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="AVASTHANAM.Student.Home" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page">
        <section class="welcome home-hero">
            <h1>Find a place that feels like home.</h1>
            <p>Discover verified hostels and PGs designed for students and working professionals. Trusted, transparent, and close to what matters.</p>
            <div class="hero-actions">
                <a class="primary" href="Explore.aspx">Find Your Stay</a>
                <a class="outline" href="Explore.aspx">Explore properties</a>
            </div>
        </section>

        <!-- Live statistics pulled from the shared SampleData lists. -->
        <section class="account-summary">
            <a href="Explore.aspx">
                <b><asp:Label ID="lblPropertyCount" runat="server" /></b>
                <span>Properties</span>
            </a>
            <a href="Explore.aspx">
                <b><asp:Label ID="lblCityCount" runat="server" /></b>
                <span>Cities</span>
            </a>
            <a href="Explore.aspx">
                <b><asp:Label ID="lblVerifiedCount" runat="server" /></b>
                <span>Verified</span>
            </a>
            <a href="Reviews.aspx">
                <b><asp:Label ID="lblReviewCount" runat="server" /></b>
                <span>Reviews</span>
            </a>
        </section>

        <!-- Top rated properties recommended to the student. -->
        <section style="margin-top: 32px;">
            <div class="page-title">
                <h2>Recommended for you</h2>
                <a href="Explore.aspx">View all &rarr;</a>
            </div>
            <div class="mini-property-grid">
                <asp:Repeater ID="rptRecommended" runat="server">
                    <ItemTemplate>
                        <article>
                            <img class="mp-photo" src="../Images/properties/<%# Eval("ImageClass") %>.jpg" alt="<%# Eval("Name") %>" />
                            <h3><%# Eval("Name") %></h3>
                            <p><%# Eval("City") %> &middot; <%# Eval("Type") %></p>
                            <b><%# Eval("RentText") %>/mo</b>
                            <a href='PropertyDetails.aspx?id=<%# Eval("Id") %>'>View details &rarr;</a>
                        </article>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>
    </main>
</asp:Content>
