<%@ Page Title="Find Your Stay" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="AVASTHANAM.Student.Home" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main>
        <!-- Hero Section -->
        <section class="hero">
            <div class="hero-overlay"></div>
            <div class="hero-content container-wide">
                <span class="eyebrow">एक स्थान, जहाँ अपनापन मिले</span>
                <h1>Find a place that <span>feels like home.</span></h1>
                <p>Discover verified hostels and PGs designed for students and working professionals. Trusted, transparent, and close to what matters.</p>
                <div class="hero-actions">
                    <a class="btn btn-primary btn-lg" href="#search">Find Your Stay</a>
                    <a class="btn btn-light btn-lg" href="#properties">Explore Properties</a>
                </div>
            </div>
        </section>

        <!-- Search Section -->
        <section class="search-card" id="search">
            <h2>Where would you like to stay?</h2>
            <div class="search-grid">
                <label>
                    City
                    <asp:DropDownList ID="ddlCity" runat="server">
                        <asp:ListItem Text="Select City" Value="" />
                        <asp:ListItem Text="Ahmedabad" Value="Ahmedabad" />
                        <asp:ListItem Text="Pune" Value="Pune" />
                        <asp:ListItem Text="Bengaluru" Value="Bengaluru" />
                        <asp:ListItem Text="Vadodara" Value="Vadodara" />
                    </asp:DropDownList>
                </label>
                <label>
                    College
                    <asp:TextBox ID="txtCollege" runat="server" placeholder="e.g. LDCE, NIT" />
                </label>
                <label>
                    Budget
                    <asp:DropDownList ID="ddlBudget" runat="server">
                        <asp:ListItem Text="Any Budget" Value="" />
                        <asp:ListItem Text="Below ₹6,000" Value="6000" />
                        <asp:ListItem Text="₹6,000 - ₹10,000" Value="10000" />
                    </asp:DropDownList>
                </label>
                <label>
                    Type
                    <asp:DropDownList ID="ddlType" runat="server">
                        <asp:ListItem Text="Any Type" Value="" />
                        <asp:ListItem Text="Hostel" Value="Hostel" />
                        <asp:ListItem Text="PG" Value="PG" />
                        <asp:ListItem Text="Co-Living" Value="Co-Living" />
                    </asp:DropDownList>
                </label>
            </div>
            <asp:Button ID="btnSearch" runat="server" Text="Search Accommodation" CssClass="btn btn-primary search-button" OnClick="btnSearch_Click" />
            <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
        </section>

        <!-- Features Section -->
        <section class="features container-wide" id="about">
            <article>
                <span>✓</span>
                <h3>Verified Properties</h3>
                <p>Every listed property is reviewed for authenticity and trust.</p>
            </article>
            <article>
                <span>₹</span>
                <h3>Transparent Pricing</h3>
                <p>See rent, deposit, and all charges clearly — no hidden surprises.</p>
            </article>
            <article>
                <span>⇄</span>
                <h3>Easy Comparison</h3>
                <p>Compare multiple properties side by side to make a confident choice.</p>
            </article>
            <article>
                <span>♡</span>
                <h3>Student Friendly</h3>
                <p>Designed for students and young professionals — practical, safe, simple.</p>
            </article>
        </section>
        <div class="ornament" aria-hidden="true">❈</div>

        <!-- Featured Hostels -->
        <section class="properties-section" id="properties">
            <div class="section-heading container-wide">
                <div>
                    <span>Handpicked</span>
                    <h2>Featured Hostels</h2>
                </div>
                <a href="Explore.aspx">View All →</a>
            </div>
            <div class="property-grid container-wide">
                <asp:Repeater ID="rptFeatured" runat="server">
                    <ItemTemplate>
                        <article class="property-card">
                            <div class='property-image <%# Eval("ImageClass") %>' style='background-image: url("<%# ResolveUrl(Eval("ImageUrl").ToString()) %>"); background-size: cover; background-position: center;'>
                                <%# (bool)Eval("IsVerified") ? "<span class=\"verified\">★ Verified</span>" : "" %>
                                <a class="wish" href='SavedPlaces.aspx?add=<%# Eval("Id") %>' title="Save this property">♡</a>
                                <em class="g-<%# Eval("Gender") %>"><%# Eval("Gender") %></em>
                            </div>
                            <div class="property-body">
                                <div class="property-title">
                                    <h3><%# Eval("Name") %></h3>
                                    <span>★ <%# Eval("RatingText") %> <small>(<%# Eval("ReviewCount") %>)</small></span>
                                </div>
                                <p>⌖ <%# Eval("Address") %></p>
                                <p class="distance">⌾ <%# Eval("Distance") %></p>
                                <div class="price">
                                    <strong><%# Eval("RentText") %> <small>/ month</small></strong>
                                    <span>Deposit: <%# Eval("DepositText") %></span>
                                </div>
                                <div class="tags">
                                    <%# FacilityTags(Eval("Facilities")) %>
                                </div>
                                <span class="type-badge"><%# Eval("Type") %></span>
                                <div class="card-actions">
                                    <a href='Compare.aspx?add=<%# Eval("Id") %>' class="btn compare-button">Compare</a>
                                    <a href='PropertyDetails.aspx?id=<%# Eval("Id") %>' class="btn btn-primary">View Details</a>
                                </div>
                            </div>
                        </article>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>

        <!-- Featured PGs -->
        <section class="properties-section pg-section">
            <div class="section-heading container-wide">
                <div>
                    <span>Handpicked</span>
                    <h2>Featured PGs</h2>
                </div>
                <a href="Explore.aspx">View All →</a>
            </div>
            <div class="property-grid container-wide">
                <asp:Repeater ID="rptFeaturedPGs" runat="server">
                    <ItemTemplate>
                        <article class="property-card">
                            <div class='property-image <%# Eval("ImageClass") %>' style='background-image: url("<%# ResolveUrl(Eval("ImageUrl").ToString()) %>"); background-size: cover; background-position: center;'>
                                <%# (bool)Eval("IsVerified") ? "<span class=\"verified\">★ Verified</span>" : "" %>
                                <a class="wish" href='SavedPlaces.aspx?add=<%# Eval("Id") %>' title="Save this property">♡</a>
                                <em class="g-<%# Eval("Gender") %>"><%# Eval("Gender") %></em>
                            </div>
                            <div class="property-body">
                                <div class="property-title">
                                    <h3><%# Eval("Name") %></h3>
                                    <span>★ <%# Eval("RatingText") %> <small>(<%# Eval("ReviewCount") %>)</small></span>
                                </div>
                                <p>⌖ <%# Eval("Address") %></p>
                                <p class="distance">⌾ <%# Eval("Distance") %></p>
                                <div class="price">
                                    <strong><%# Eval("RentText") %> <small>/ month</small></strong>
                                    <span>Deposit: <%# Eval("DepositText") %></span>
                                </div>
                                <div class="tags">
                                    <%# FacilityTags(Eval("Facilities")) %>
                                </div>
                                <span class="type-badge"><%# Eval("Type") %></span>
                                <div class="card-actions">
                                    <a href='Compare.aspx?add=<%# Eval("Id") %>' class="btn compare-button">Compare</a>
                                    <a href='PropertyDetails.aspx?id=<%# Eval("Id") %>' class="btn btn-primary">View Details</a>
                                </div>
                            </div>
                        </article>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>

        <!-- Popular Cities -->
        <section class="cities-section">
            <div class="section-title">
                <span>Explore by Location</span>
                <h2>Popular Cities</h2>
            </div>
            <div class="cities-grid">
                <article><span class="city-thumb c1"></span><div class="city-text"><b>Ahmedabad</b><small>842 properties</small></div></article>
                <article><span class="city-thumb c2"></span><div class="city-text"><b>Rajkot</b><small>314 properties</small></div></article>
                <article><span class="city-thumb c3"></span><div class="city-text"><b>Vadodara</b><small>428 properties</small></div></article>
                <article><span class="city-thumb c4"></span><div class="city-text"><b>Surat</b><small>571 properties</small></div></article>
                <article><span class="city-thumb c5"></span><div class="city-text"><b>Pune</b><small>1,203 properties</small></div></article>
                <article><span class="city-thumb c6"></span><div class="city-text"><b>Bengaluru</b><small>1,897 properties</small></div></article>
            </div>
        </section>

        <!-- Location Smart -->
        <section class="location-section">
            <div class="location-inner container-wide">
                <div>
                    <span>Location-Smart</span>
                    <h2>Stay closer to what matters.</h2>
                    <p>Filter accommodations by distance from your college. Find places within walking distance, save commute time, and focus on what you came here for — your education.</p>
                    <a class="btn btn-primary" href="Explore.aspx">Find Near My College</a>
                </div>
                <div class="mini-list">
                    <article>
                        <span class="mini-thumb r1" aria-hidden="true"></span>
                        <div>
                            <b>Shree Residency</b>
                            <span class="mini-meta">Ahmedabad</span>
                            <span class="mini-dist">1.8 km from LDCE</span>
                        </div>
                        <span class="mini-price">₹8,500 <small>/month</small></span>
                    </article>
                    <article>
                        <span class="mini-thumb r2" aria-hidden="true"></span>
                        <div>
                            <b>Ananya Girls Hostel</b>
                            <span class="mini-meta">Pune</span>
                            <span class="mini-dist">2.1 km from MIT Pune</span>
                        </div>
                        <span class="mini-price">₹7,200 <small>/month</small></span>
                    </article>
                    <article>
                        <span class="mini-thumb r3" aria-hidden="true"></span>
                        <div>
                            <b>Greenview PG</b>
                            <span class="mini-meta">Bengaluru</span>
                            <span class="mini-dist">800 m from RV College</span>
                        </div>
                        <span class="mini-price">₹9,800 <small>/month</small></span>
                    </article>
                </div>
            </div>
        </section>

        <!-- Why Avasthanam -->
        <section class="promise-section container-wide" id="compare">
            <div class="section-title">
                <span>Our Promise</span>
                <h2>Why Avasthanam?</h2>
                <p>We built Avasthanam because students deserve a trustworthy way to find accommodation — not a stressful one.</p>
            </div>
            <div class="promise-grid">
                <article>
                    <i>✓</i>
                    <h3>Verified Accommodation</h3>
                    <p>All listings undergo a verification process so you can trust what you see.</p>
                </article>
                <article>
                    <i>₹</i>
                    <h3>Transparent Pricing</h3>
                    <p>Monthly rent, deposit, and food charges — shown clearly, always.</p>
                </article>
                <article>
                    <i>⇄</i>
                    <h3>Easy Comparison</h3>
                    <p>Our comparison table lets you weigh your options without confusion.</p>
                </article>
                <article>
                    <i>◉</i>
                    <h3>Direct Owner Connection</h3>
                    <p>Send accommodation requests directly to owners. No middlemen.</p>
                </article>
            </div>
        </section>

        <!-- Testimonials -->
        <section class="testimonials">
            <div class="section-title">
                <span>Student Voices</span>
                <h2>What students say</h2>
            </div>
            <div class="testimonial-grid container-wide">
                <article>
                    <div class="student-head">
                        <b>VN</b>
                        <span><strong>Vikram Nair</strong><small>NIT Surat</small></span>
                    </div>
                    <div class="stars">★★★★★</div>
                    <p>"Finding a good PG was always stressful until I found Avasthanam. The verified listings, transparent pricing, and comparison feature made it so easy."</p>
                </article>
                <article>
                    <div class="student-head">
                        <b>AM</b>
                        <span><strong>Ankita Mishra</strong><small>MSU Baroda</small></span>
                    </div>
                    <div class="stars">★★★★★</div>
                    <p>"As a girl moving to a new city for college, safety was my top concern. Found my perfect PG in 2 days!"</p>
                </article>
                <article>
                    <div class="student-head">
                        <b>RK</b>
                        <span><strong>Rohan Kapoor</strong><small>LDCE Ahmedabad</small></span>
                    </div>
                    <div class="stars">★★★★★</div>
                    <p>"The nearby college filter is brilliant. I found a hostel just 800 m from my campus."</p>
                </article>
                <article>
                    <div class="student-head">
                        <b>DS</b>
                        <span><strong>Divya Sharma</strong><small>Symbiosis Pune</small></span>
                    </div>
                    <div class="stars">★★★★★</div>
                    <p>"I compared 4 PGs side by side and the differences were immediately clear. Decided within an hour."</p>
                </article>
            </div>
        </section>

        <!-- FAQ -->
        <section class="faq-section container-small">
            <div class="section-title">
                <span>Common Questions</span>
                <h2>Frequently Asked</h2>
            </div>
            <div class="faq">
                <article>
                    <button type="button" class="faq-question">How do I find a hostel or PG?<span>+</span></button>
                    <p>Select city, college, budget and type, then browse matching properties.</p>
                </article>
                <article>
                    <button type="button" class="faq-question">Are all properties verified?<span>+</span></button>
                    <p>Listings marked Verified have been reviewed by the administrator.</p>
                </article>
                <article>
                    <button type="button" class="faq-question">Can I compare properties before deciding?<span>+</span></button>
                    <p>Yes, compare price, location, facilities and ratings side by side.</p>
                </article>
                <article>
                    <button type="button" class="faq-question">How do I send a booking request?<span>+</span></button>
                    <p>Open property details and select Send Accommodation Request.</p>
                </article>
                <article>
                    <button type="button" class="faq-question">Can property owners list their accommodation?<span>+</span></button>
                    <p>Yes. Owners can register and submit a property for administrator verification.</p>
                </article>
            </div>
        </section>
    </main>
</asp:Content>
