<%@ Page Title="Property Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PropertyDetails.aspx.cs" Inherits="AVASTHANAM.Guest.PropertyDetails" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="details-page">
        <a href="Explore.aspx" class="back-link">← Back to Explore</a>
        <header class="details-head">
            <div>
                <h1><asp:Label ID="lblName" runat="server" /> <small><asp:Literal ID="litRating" runat="server" /></small></h1>
                <p><asp:Literal ID="litAddress" runat="server" /></p>
            </div>
            <div class="details-actions">
                <asp:Button ID="btnSave" runat="server" Text="♡ Save" OnClick="btnSave_Click" />
                <asp:Button ID="btnCompare" runat="server" Text="⇄ In Compare" OnClick="btnCompare_Click" />
                <asp:Button ID="btnSendRequest" runat="server" Text="Send Request" CssClass="btn-primary" OnClick="btnSendRequest_Click" />
            </div>
        </header>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
        <div class="gallery">
            <div class="g-main"></div>
            <div class="g2"></div>
            <div class="g3"></div>
            <div class="g4"></div>
            <div class="g5"></div>
        </div>
        <div class="details-layout">
            <section class="details-main">
                <h2>Property Summary</h2>
                <div class="summary-grid">
                    <p><small>TYPE</small><b><asp:Literal ID="litType" runat="server" /></b></p>
                    <p><small>FOR</small><b><asp:Literal ID="litGender" runat="server" /></b></p>
                    <p><small>STARTING RENT</small><b><asp:Literal ID="litRent" runat="server" /></b></p>
                    <p><small>DEPOSIT</small><b><asp:Literal ID="litDeposit" runat="server" /></b></p>
                    <p><small>AVAILABILITY</small><b><asp:Literal ID="litAvailability" runat="server" /></b></p>
                    <p><small>DISTANCE</small><b><asp:Literal ID="litDistance" runat="server" /></b></p>
                </div>
                <h2>About this place</h2>
                <p><asp:Literal ID="litDescription" runat="server" /></p>
                <h2>Available Rooms</h2>
                <div class="room-grid">
                    <asp:Repeater ID="rptRooms" runat="server" OnItemCommand="rptRooms_ItemCommand">
                        <ItemTemplate>
                            <article>
                                <b><%# Eval("Type") %></b>
                                <strong><%# Eval("RentText") %>/month</strong>
                                <small>Room <%# Eval("Number") %> · Capacity: <%# Eval("Capacity") %></small>
                                <p>Available: <%# Eval("Available") %> · <%# Eval("Status") %></p>
                                <asp:Button ID="btnBookRoom" runat="server" Text="Send Accommodation Request"
                                    CommandName="Book" CommandArgument='<%# Eval("Type") %>' CausesValidation="false" />
                            </article>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                <h2>Facilities</h2>
                <div class="summary-grid">
                    <asp:Repeater ID="rptFacilities" runat="server">
                        <ItemTemplate>
                            <p><%# Container.DataItem %></p>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                <h2>Food & Meals</h2>
                <div class="info-box">
                    <p>Vegetarian Available</p>
                    <p>Breakfast　 Lunch　 Dinner</p>
                    <small>Breakfast: 7-9 AM | Lunch: 12-2 PM | Dinner: 7-9 PM</small>
                </div>
                <h2>House Rules</h2>
                <div class="info-box">
                    <p>Visitors allowed until 8 PM</p>
                    <p>No smoking on premises</p>
                    <p>Quiet hours after 10 PM</p>
                    <p>Valid ID required for check-in</p>
                    <p>Monthly rent due by 5th</p>
                    <p>No pets allowed</p>
                </div>
                <h2>Nearby Colleges</h2>
                <div class="info-box">
                    <p>LDCE (LD College of Engineering) — 1.8 km</p>
                    <p>CEPT University — 2.4 km</p>
                    <p>Nirma University — 4.1 km</p>
                </div>
                <h2>Nearby Essentials</h2>
                <div class="summary-grid">
                    <p>Bus Stop — 200 m</p>
                    <p>Grocery Store — 400 m</p>
                    <p>Hospital — 1.2 km</p>
                    <p>Pharmacy — 500 m</p>
                </div>
                <h2>Reviews</h2>
                <div class="reviews-summary">
                    <b><%= ReviewAverage %></b>
                    <span><%= ReviewCount %> reviews</span>
                </div>
                <asp:Repeater ID="rptReviews" runat="server">
                    <ItemTemplate>
                        <div class="review">
                            <div class="review-head">
                                <b><%# Eval("StudentName") %></b>
                                <span><%# Eval("Stars") %></span>
                                <em><%# Eval("DateText") %></em>
                            </div>
                            <small class="review-college"><%# Eval("College") %></small>
                            <p><%# Eval("Comment") %></p>
                            <div class="review-reply" runat="server" Visible='<%# Eval("OwnerReply") != null %>'>
                                <strong>Owner Response</strong>
                                <span><%# Eval("OwnerReply") %></span>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </section>
            <aside class="booking-card">
                <h2><asp:Literal ID="litBookingRent" runat="server" /> <small>starting per month</small></h2>
                <div class="booking-row">
                    <span>Deposit</span>
                    <b><asp:Literal ID="litBookingDeposit" runat="server" /></b>
                </div>
                <div class="booking-row">
                    <span>Type</span>
                    <b><asp:Literal ID="litBookingType" runat="server" /></b>
                </div>
                <div class="booking-row">
                    <span>For</span>
                    <b><asp:Literal ID="litBookingGender" runat="server" /></b>
                </div>
                <div class="booking-row">
                    <span>Owner</span>
                    <b><asp:Literal ID="litBookingOwner" runat="server" /></b>
                </div>
                <asp:Button ID="btnBooking" runat="server" Text="Send Accommodation Request" CssClass="btn-primary full" OnClick="btnBooking_Click" />
                <small>This is a request to the owner. Final confirmation depends on owner approval.</small>
            </aside>
        </div>
    </main>
</asp:Content>
