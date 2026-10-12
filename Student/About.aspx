<%@ Page Title="About" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="AVASTHANAM.Student.About" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page">
        <section class="welcome">
            <span>Our Story</span>
            <h1>Built for the student who needs to belong.</h1>
            <p>Avasthanam &ndash; meaning &ldquo;a place&rdquo; in Sanskrit &ndash; was created because every student deserves to find safe, affordable accommodation without stress, deception, or wasted weekends.</p>
        </section>

        <section class="panel" style="margin-bottom: 24px;">
            <h2>Our mission</h2>
            <p style="color: #6b4c40; font-size: 14px;">
                Avasthanam (&#2309;&#2357;&#2360;&#2381;&#2341;&#2366;&#2344;&#2350; &ndash; &ldquo;A Place to Belong&rdquo;) helps students
                find safe, verified and affordable accommodation close to their college. Everything you see is
                transparent: rent, deposit, distance and facilities.
            </p>
        </section>

        <!-- Live statistics from the shared SampleData lists. -->
        <section class="account-summary">
            <a href="Explore.aspx"><b><asp:Label ID="lblProperties" runat="server" /></b><span>Properties</span></a>
            <a href="Explore.aspx"><b><asp:Label ID="lblCities" runat="server" /></b><span>Cities</span></a>
            <a href="Reviews.aspx"><b><asp:Label ID="lblReviews" runat="server" /></b><span>Reviews</span></a>
            <a href="BookingHistory.aspx"><b><asp:Label ID="lblBookings" runat="server" /></b><span>Bookings</span></a>
        </section>

        <section style="margin-top: 32px;">
            <div class="page-title">
                <h2>Listings by type</h2>
            </div>
            <div class="mini-property-grid">
                <asp:Repeater ID="rptTypeStats" runat="server">
                    <ItemTemplate>
                        <article>
                            <h3><%# Eval("Key") %></h3>
                            <b><%# Eval("Value") %> listings</b>
                        </article>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>
    </main>
</asp:Content>
