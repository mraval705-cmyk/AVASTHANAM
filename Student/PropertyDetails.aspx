<%@ Page Title="Property Details" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="PropertyDetails.aspx.cs" Inherits="AVASTHANAM.Student.PropertyDetails" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="details-page">
        <a href="Explore.aspx" class="back-link">&#8592; Back to Explore</a>

        <header class="details-head">
            <div>
                <h1 class="details-title">
                    <asp:Label ID="lblName" runat="server" />
                    <span id="spnVerified" runat="server" class="badge-verified">&#10003; Verified</span>
                </h1>
                <div class="details-sub">
                    <span class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</span>
                    <strong><asp:Literal ID="litRating" runat="server" /></strong> &nbsp;&bull;&nbsp;
                    <span>&#128205; <asp:Literal ID="litAddress" runat="server" /></span>
                </div>
            </div>
            <div class="details-actions">
                <asp:Button ID="btnSave" runat="server" Text="&#9825; Save" CssClass="btn-outline" OnClick="btnSave_Click" CausesValidation="false" />
                <asp:Button ID="btnCompare" runat="server" Text="+ Add to Compare" CssClass="btn-outline" OnClick="btnCompare_Click" CausesValidation="false" />
                <asp:Button ID="btnSendRequest" runat="server" Text="Send Request" CssClass="btn-primary" OnClick="btnSendRequest_Click" CausesValidation="false" />
            </div>
        </header>

        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

        <div class="gallery">
            <div id="studentMainGalleryImg" class="g-main" style='background-image: url("<%= GetGalleryImageUrl(0) %>"); background-size: cover; background-position: center;'></div>
            <div class="g2" style='background-image: url("<%= GetGalleryImageUrl(1) %>"); background-size: cover; background-position: center;'></div>
            <div class="g3" style='background-image: url("<%= GetGalleryImageUrl(2) %>"); background-size: cover; background-position: center;'></div>
            <div class="g4" style='background-image: url("<%= GetGalleryImageUrl(3) %>"); background-size: cover; background-position: center;'></div>
            <div class="g5" style='background-image: url("<%= GetGalleryImageUrl(4) %>"); background-size: cover; background-position: center;'></div>
        </div>

        <div class="gallery-thumbs">
            <asp:Repeater ID="rptGalleryThumbs" runat="server">
                <ItemTemplate>
                    <div class='<%# Container.ItemIndex == 0 ? "thumb active" : "thumb" %>'
                         style='background-image: url("<%# ResolveUrl(Container.DataItem.ToString()) %>");'
                         onclick="switchStudentGalleryImage(this, '<%# ResolveUrl(Container.DataItem.ToString()) %>');"></div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <script>
            function switchStudentGalleryImage(thumbElem, imgUrl) {
                var main = document.getElementById('studentMainGalleryImg');
                if (main) {
                    main.style.backgroundImage = "url('" + imgUrl + "')";
                }
                var thumbs = document.querySelectorAll('.gallery-thumbs .thumb');
                thumbs.forEach(function (t) { t.classList.remove('active'); });
                thumbElem.classList.add('active');
            }
        </script>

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
                <p class="details-desc"><asp:Literal ID="litDescription" runat="server" /></p>

                <h2>Available Rooms</h2>
                <div class="room-grid">
                    <asp:Repeater ID="rptRooms" runat="server" OnItemCommand="rptRooms_ItemCommand">
                        <ItemTemplate>
                            <article class="room-card">
                                <div class="room-card-head">
                                    <span class="room-name"><%# Eval("Type") %></span>
                                    <span class="room-avail-badge"><%# Eval("Available") %> Available</span>
                                </div>
                                <div class="room-price">
                                    <strong><%# Eval("RentText") %></strong><small>/month</small>
                                </div>
                                <div class="room-capacity">Capacity: <%# Eval("Capacity") %> <%# Convert.ToInt32(Eval("Capacity")) == 1 ? "person" : "persons" %></div>
                                <div class="room-amenities">
                                    <span class="amenity-pill">WiFi</span>
                                    <span class="amenity-pill">Wardrobe</span>
                                    <span class="amenity-pill">Study Table</span>
                                </div>
                                <asp:Button ID="btnBookRoom" runat="server" Text="Send Accommodation Request" CssClass="btn-room-req"
                                    CommandName="Book" CommandArgument='<%# Eval("Type") %>' CausesValidation="false" />
                            </article>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <h2>Facilities</h2>
                <div class="facilities-grid">
                    <asp:Repeater ID="rptFacilities" runat="server">
                        <ItemTemplate>
                            <div class="facility-pill-card"><%# Container.DataItem %></div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <h2>Food &amp; Meals</h2>
                <div class="food-meals-box">
                    <span class="veg-badge">&#10003; Vegetarian Available</span>
                    <div class="meal-pills">
                        <span class="meal-pill">Breakfast</span>
                        <span class="meal-pill">Lunch</span>
                        <span class="meal-pill">Dinner</span>
                    </div>
                    <div class="meal-timing">
                        &#128338; Breakfast: 7&#8211;9 AM &nbsp;|&nbsp; Lunch: 12&#8211;2 PM &nbsp;|&nbsp; Dinner: 7&#8211;9 PM
                    </div>
                </div>

                <h2>House Rules</h2>
                <div class="house-rules-box">
                    <ul class="house-rules-list">
                        <li>Visitors allowed until 8 PM</li>
                        <li>No smoking on premises</li>
                        <li>Quiet hours after 10 PM</li>
                        <li>Valid ID required for check-in</li>
                        <li>Monthly rent due by 5th</li>
                        <li>No pets allowed</li>
                    </ul>
                </div>

                <h2>Nearby Colleges</h2>
                <div class="nearby-colleges-list">
                    <div class="college-item">
                        <span class="college-name">LDCE (LD College of Engineering)</span>
                        <span class="dist-pill">1.8 km</span>
                    </div>
                    <div class="college-item">
                        <span class="college-name">CEPT University</span>
                        <span class="dist-pill">2.4 km</span>
                    </div>
                    <div class="college-item">
                        <span class="college-name">Nirma University</span>
                        <span class="dist-pill">4.1 km</span>
                    </div>
                </div>

                <h2>Nearby Essentials</h2>
                <div class="essentials-grid">
                    <div class="essential-card">
                        <span class="ess-label">Bus Stop</span>
                        <span class="ess-val">200 m</span>
                    </div>
                    <div class="essential-card">
                        <span class="ess-label">Grocery Store</span>
                        <span class="ess-val">400 m</span>
                    </div>
                    <div class="essential-card">
                        <span class="ess-label">Hospital</span>
                        <span class="ess-val">1.2 km</span>
                    </div>
                    <div class="essential-card">
                        <span class="ess-label">Pharmacy</span>
                        <span class="ess-val">350 m</span>
                    </div>
                </div>

                <div class="reviews-header-row">
                    <h2>Reviews</h2>
                    <div style="display: flex; align-items: center; gap: 16px;">
                        <a href='<%= PropertyId > 0 ? "WriteReview.aspx?propertyId=" + PropertyId : "WriteReview.aspx" %>' style="color: #874845; font-size: 13.5px; font-weight: 500; text-decoration: none;">Write a review &rarr;</a>
                        <div class="reviews-rating-tag">
                            <b><%= ReviewAverage %></b>
                            <span class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</span>
                            <small>(<%= ReviewCount %> reviews)</small>
                        </div>
                    </div>
                </div>

                <div class="reviews-list">
                    <asp:Repeater ID="rptReviews" runat="server">
                        <ItemTemplate>
                            <div class="review-card">
                                <div class="review-card-head">
                                    <div class="review-author-info">
                                        <div class="author-avatar"><%# Eval("StudentName").ToString().Substring(0, 1) %></div>
                                        <div class="author-meta">
                                            <b><%# Eval("StudentName") %></b>
                                            <small><%# Eval("College") %></small>
                                        </div>
                                    </div>
                                    <span class="review-date"><%# Eval("DateText") %></span>
                                </div>
                                <div class="review-stars"><%# Eval("Stars") %></div>
                                <p class="review-comment"><%# Eval("Comment") %></p>
                                <div class="review-owner-reply" runat="server" visible='<%# Eval("OwnerReply") != null && !string.IsNullOrEmpty(Eval("OwnerReply").ToString()) %>'>
                                    <strong>Owner Response</strong>
                                    <p><%# Eval("OwnerReply") %></p>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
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
                <asp:Button ID="btnBooking" runat="server" Text="Send Accommodation Request" CssClass="btn-primary full" OnClick="btnBooking_Click" CausesValidation="false" />
                <small>This is a request to the owner. Final confirmation depends on owner approval.</small>
            </aside>
        </div>
    </main>
</asp:Content>
