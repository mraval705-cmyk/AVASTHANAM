<%@ Page Title="Find Your Stay" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="AVASTHANAM.Guest.Home" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <%-- Themed refinements for the Guest Home page only.
         This inline block loads after the shared bundles, so it overrides
         Site.css / Figma.css for this page without affecting any other page. --%>
    <style>
        :root {
            --home-bg: #fff8f2;
            --home-ph: #eadbc8;
            --home-btn: #8b4a47;
            --home-dark: #3d2a22;
            --home-carddark: #47352d;
            --home-beige: #eadbc8;
            --home-border: #e8daca;
            --home-muted: #9a7b6e;
            --home-gold: #c89b3c;
        }

        body { background: var(--home-bg); color: #3d2a22; }

        /* Header, nav and buttons come from the shared Site.css so every Guest page matches. */

        /* Hero — 822px, soft cream panel + left gradient. The design frame's hero
           has no photograph (its right side is a flat cream panel, measured sd≈7), so
           it is intentionally kept neutral. */
        .hero {
            min-height: 822px; height: 822px; padding: 0; background: var(--home-bg);
            position: relative; overflow: hidden;
        }
        .hero-overlay {
            display: block; position: absolute; inset: 0; width: auto; height: auto;
            border-radius: 0; border: 0;
            background: url('../Images/hero-bg.png') right top / auto 100% no-repeat;
        }
        .hero-overlay::after {
            content: ""; position: absolute; left: 0; right: 0; bottom: 0; height: 86px;
            background: radial-gradient(120% 80% at 50% 120%, rgba(234,219,200,.35) 0%, transparent 70%);
            pointer-events: none;
        }
        .hero-content { position: relative; z-index: 1; padding: 80px 0 160px; max-width: 672px; margin-left: max(0px, calc((100% - 1280px) / 2 + 24px)); }
        .hero .eyebrow {
            display: inline-flex; align-items: center; gap: 8px;
            background: #eadbc8; border: 1px solid rgba(200,155,60,.3);
            color: var(--home-btn); font-size: 12px; font-weight: 600; line-height: 16px;
            padding: 6px 16px; border-radius: 999px; margin: 0 0 24px;
        }
        .hero .eyebrow::before { content: ""; width: 6px; height: 6px; border-radius: 50%; background: var(--home-gold); }
        .hero h1 {
            font-family: 'Lora', serif; font-size: 60px; line-height: 75px; font-weight: 700;
            margin: 0; max-width: 672px; color: #3d2a22;
        }
        .hero h1 span { color: #8b4a47; display: block; }
        .hero p { font-size: 18px; line-height: 29.25px; max-width: 512px; margin: 24px 0 0; color: #6b4c40; }
        .hero-actions { display: flex; gap: 16px; flex-wrap: wrap; padding-top: 40px; }
        .hero-actions .btn {
            height: 56px; padding: 14px 28px; font-size: 16px; font-weight: 600; border-radius: 12px;
        }
        .hero-actions .btn-primary {
            background: #8b4a47 !important; color: #ffffff !important; border: 1px solid #8b4a47 !important;
            box-shadow: 0 10px 15px rgba(139,74,71,.2);
        }
        .hero-actions .btn-light {
            background: transparent !important; color: #8b4a47 !important; border: 2px solid #8b4a47 !important;
        }

        /* Search — 1024 wide, overlaps hero by 32px */
        .search-card {
            width: min(1024px, calc(100% - 48px)); max-width: 1024px;
            margin: -32px auto 0; padding: 24px; border-radius: 16px; position: relative; z-index: 2;
            border: 1px solid var(--home-border); background: #fefbf7;
            box-shadow: 0 20px 25px rgba(0,0,0,.10);
        }
        .search-card h2 { font: 400 20px/28px 'Lora', serif; margin: 0; text-align: center; color: #3d2a22; }
        .search-grid { gap: 12px; margin-top: 20px; }
        .search-grid label {
            font-size: 12px; font-weight: 500; letter-spacing: .3px; line-height: 16px;
            margin-bottom: 6px; color: var(--home-muted); text-transform: uppercase;
        }
        .search-grid select, .search-grid input {
            height: 44px; border-radius: 8px; background: #fff8f2; border: 1px solid var(--home-border);
            font-size: 14px; color: #3d2a22;
        }
        .search-button {
            display: block; width: auto; min-width: 295px; height: 48px; margin: 16px auto 0;
            padding: 12px 48px; border-radius: 12px; font-size: 16px; font-weight: 600;
            background: #8b4a47 !important; color: #ffffff !important; border: 1px solid #8b4a47 !important;
            cursor: pointer;
        }
        .search-card .msg { display: block; margin: 8px 0 0; text-align: center; font-size: 12px; color: var(--home-muted); }
        .search-card .msg:empty { display: none; }

        /* Benefits row */
        .features {
            display: grid; grid-template-columns: repeat(4, 1fr); gap: 24px;
            width: min(1152px, calc(100% - 48px)); margin: 0 auto; padding: 96px 0 48px;
            border-bottom: 0; text-align: center;
        }
        .features article > span {
            display: grid; place-items: center; width: 36px; height: 36px; margin: 0 auto 0;
            font-size: 20px; color: var(--home-btn);
        }
        .features h3 { font: 600 14px/20px 'Poppins', sans-serif; margin: 12px 0 4px; color: #3d2a22; }
        .features p { font-size: 12px; line-height: 19.5px; color: var(--home-muted); margin: 0; }

        .ornament {
            display: flex; align-items: center; gap: 16px;
            width: min(1024px, calc(100% - 48px)); margin: 0 auto 16px;
            color: var(--home-gold); font-size: 16px;
        }
        .ornament::before, .ornament::after { content: ""; flex: 1; height: 1px; background: var(--home-border); }

        /* Featured hostels / PGs — 3 columns, 200px photograph (shared .property-image.r*) */
        .properties-section { padding: 64px 0; background: var(--home-bg); }
        .section-heading { margin-bottom: 32px; align-items: flex-end; }
        .section-heading span, .section-title span {
            display: block; color: var(--home-muted); font-size: 14px; font-weight: 500;
            text-transform: none; letter-spacing: 0; margin-bottom: 4px;
        }
        .section-heading h2, .section-title h2 {
            font: 400 30px/36px 'Lora', serif; margin: 0; color: #3d2a22;
        }
        .section-heading a { font-size: 14px; font-weight: 500; color: var(--home-btn); }
        .property-grid { gap: 24px; }
        .properties-section .property-grid,
        .properties-section:not(.pg-section) .property-grid,
        .pg-section .property-grid {
            grid-template-columns: repeat(3, minmax(0, 1fr)); max-width: none; margin-left: auto; margin-right: auto;
        }
        .property-card {
            border: 1px solid var(--home-border); border-radius: 16px; background: #fefbf7;
            box-shadow: 0 1px 3px rgba(0,0,0,.10); overflow: hidden;
        }
        .property-image { height: 200px; aspect-ratio: auto; }
        .property-image .verified {
            z-index: 2; background: rgba(255,255,255,.95); color: var(--home-gold);
            font-size: 12px; font-weight: 600; padding: 4px 8px; border-radius: 999px;
            box-shadow: 0 1px 3px rgba(0,0,0,.10);
        }
        .property-image em {
            z-index: 2; background: #fdf2f8; color: #c6005c; font-size: 12px; font-weight: 500;
            padding: 3px 8px; border-radius: 999px;
        }
        .property-image em.g-Male { background: #e8f1ff; color: #004085; }
        .property-image em.g-Co-ed, .property-image em.g-Coed { background: #f3e8ff; color: #6b21a8; }
        .property-image .wish {
            position: absolute; top: 12px; right: 12px; z-index: 2;
            width: 32px; height: 32px; border-radius: 50%; background: rgba(255,255,255,.95); color: var(--home-btn);
            display: flex; align-items: center; justify-content: center;
            font-size: 15px; line-height: 1; text-decoration: none;
            box-shadow: 0 1px 3px rgba(0,0,0,.10);
        }
        .property-image .wish:hover { background: #fff; }
        .property-body { padding: 16px; display: flex; flex-direction: column; }
        .property-title { margin-bottom: 0; }
        .property-title h3 { font: 600 16px/20px 'Lora', serif; color: #3d2a22; }
        .property-title span { font-size: 14px; font-weight: 600; color: #3d2a22; }
        .property-title span small { font-weight: 400; color: var(--home-muted); font-size: 12px; }
        .property-body p { font-size: 12px; line-height: 16px; color: var(--home-muted); margin: 4px 0 0; }
        .property-body .distance { color: var(--home-gold); font-weight: 500; }
        .price { margin: 12px 0 0; }
        .price strong { font-size: 18px; line-height: 28px; font-weight: 700; color: var(--home-btn); }
        .price strong small { font-size: 12px; font-weight: 400; color: var(--home-muted); }
        .price span { font-size: 12px; color: var(--home-muted); }
        .tags { gap: 6px; margin: 12px 0 0; }
        .tags span { background: #fff8f2; color: #6b4c40; font-size: 12px; padding: 2px 8px; border-radius: 999px; }
        .tags span.more { background: transparent; color: var(--home-muted); padding-left: 8px; }
        .type-badge {
            display: inline-block; margin-top: 16px; background: #eadbc8; color: #6b4c40;
            font-size: 12px; font-weight: 500; padding: 4px 10px; border-radius: 999px;
            align-self: flex-start; width: fit-content;
        }
        .card-actions { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; margin-top: 16px; }
        .card-actions .btn {
            height: 36px; padding: 8px 12px; font-size: 12px; font-weight: 500; border-radius: 8px;
            display: flex; align-items: center; justify-content: center; text-decoration: none; text-align: center;
            white-space: nowrap;
        }
        .compare-button { background: #ffffff !important; color: #6b4c40 !important; border: 1px solid var(--home-border) !important; font-weight: 500; }
        .card-actions .btn-primary { background: #8b4a47 !important; color: #ffffff !important; border: 1px solid #8b4a47 !important; font-weight: 600; }

        /* Popular cities — full-width beige, 192×174 cards, 112px thumbs */
        .cities-section {
            width: 100%; max-width: none; margin: 0; padding: 80px 0 80px;
            background: var(--home-beige); border-radius: 0;
        }
        .cities-section > .section-title, .cities-section > .cities-grid {
            width: min(1280px, calc(100% - 48px)); margin-left: auto; margin-right: auto;
        }
        .cities-section .section-title { text-align: center; margin-bottom: 40px; }
        .cities-grid { display: grid; grid-template-columns: repeat(6, minmax(0, 1fr)); gap: 16px; }
        .cities-grid article {
            background: #fefbf7; border: 1px solid var(--home-border); border-radius: 12px;
            padding: 0; overflow: hidden; text-align: left;
        }
        .cities-grid .city-thumb {
            display: block; height: 112px; aspect-ratio: auto;
            background-color: var(--home-ph);
        }
        .cities-grid .city-text { padding: 12px; }
        .cities-grid b { font: 600 16px/20px 'Lora', serif; margin-bottom: 0; color: #3d2a22; }
        .cities-grid small { font-size: 12px; line-height: 16px; color: var(--home-muted); }

        /* Location-smart */
        .location-section { padding: 80px 0; background: var(--home-bg); }
        .location-inner { gap: 48px; align-items: center; }
        .location-inner > div:first-child span {
            display: block; color: var(--home-muted); font-size: 14px; margin-bottom: 4px;
        }
        .location-inner h2 { font: 400 30px/36px 'Lora', serif; margin: 0 0 16px; }
        .location-inner p { font-size: 16px; line-height: 26px; color: #6b4c40; margin: 0 0 16px; max-width: 592px; }
        .location-inner .btn {
            display: inline-flex; align-items: center; justify-content: center;
            height: 48px; padding: 12px 24px; border-radius: 12px; font-size: 16px; font-weight: 600;
            background: #8b4a47 !important; color: #ffffff !important; border: 1px solid #8b4a47 !important;
            text-decoration: none;
        }
        .mini-list { gap: 12px; }
        .mini-list article {
            padding: 17px; border-radius: 12px; background: #fefbf7; border: 1px solid var(--home-border);
            display: grid; grid-template-columns: 64px 1fr auto; gap: 16px; align-items: center;
        }
        .mini-thumb {
            width: 64px; height: 64px; border-radius: 8px; display: block;
            background-color: var(--home-ph); background-size: cover; background-position: center;
        }
        .mini-thumb.r1 { background-image: url('../Images/properties/r1.jpg'); }
        .mini-thumb.r2 { background-image: url('../Images/properties/r2.jpg'); }
        .mini-thumb.r3 { background-image: url('../Images/properties/r3.jpg'); }
        .mini-list b { font-size: 14px; font-weight: 600; color: #3d2a22; }
        .mini-list .mini-meta { color: var(--home-muted); font-size: 12px; display: block; margin-top: 2px; }
        .mini-list .mini-dist { color: var(--home-gold); font-size: 12px; font-weight: 500; display: block; margin-top: 4px; }
        .mini-list span.mini-price { color: var(--home-btn); font-size: 14px; font-weight: 600; text-align: right; }
        .mini-list span.mini-price small { display: block; color: var(--home-muted); font-weight: 400; font-size: 12px; }

        /* Why Avasthanam */
        .promise-section {
            width: 100%; max-width: none; margin: 0; padding: 80px 0;
            background: var(--home-dark); color: #fff;
        }
        .promise-section > .section-title, .promise-section > .promise-grid {
            width: min(1152px, calc(100% - 48px)); margin-left: auto; margin-right: auto;
        }
        .promise-section .section-title { text-align: center; }
        .promise-section .section-title span { color: #d4c4a8; }
        .promise-section .section-title h2 { color: #fff; }
        .promise-section .section-title p {
            color: #d4c4a8; font-size: 16px; line-height: 26px;
            max-width: 512px; margin: 16px auto 0;
        }
        .promise-grid { gap: 24px; margin-top: 48px; }
        .promise-grid article {
            background: var(--home-carddark); border-radius: 14px; padding: 25px; text-align: left;
        }
        .promise-grid i { font-size: 22px; margin-bottom: 12px; color: var(--home-gold); font-style: normal; display: block; }
        .promise-grid h3 { font: 600 16px/24px 'Poppins', sans-serif; margin: 0 0 8px; color: #fff; }
        .promise-grid p { font-size: 14px; line-height: 23px; color: #d4c4a8; margin: 0; }

        /* Testimonials */
        .testimonials { padding: 80px 0; background: var(--home-bg); }
        .testimonials .section-title { text-align: center; margin-bottom: 40px; }
        .testimonial-grid { gap: 20px; }
        .testimonial-grid article {
            border: 1px solid var(--home-border); border-radius: 16px;
            padding: 25px; background: #fefbf7;
        }
        .student-head b { width: 40px; height: 40px; font-size: 13px; background: var(--home-btn); }
        .student-head strong { font-size: 14px; }
        .student-head small { font-size: 12px; }
        .stars { color: var(--home-gold); font-size: 13px; letter-spacing: 2px; margin: 12px 0 8px; }
        .testimonial-grid p { font-size: 14px; line-height: 23px; color: #6b4c40; margin: 0; }

        /* FAQ — collapsed until opened */
        .faq-section { padding: 0 0 80px; }
        .faq-section .section-title { text-align: center; margin-bottom: 40px; }
        .faq { max-width: 720px; }
        .faq article {
            border: 1px solid var(--home-border); border-radius: 12px;
            margin-bottom: 12px; background: #fefbf7;
        }
        .faq-question { padding: 16px 24px; font-size: 14px; font-weight: 500; color: #3d2a22; }
        .faq-question span { font-size: 18px; color: var(--home-btn); }
        .faq article p { display: none; font-size: 13px; padding: 0 24px 16px; color: var(--home-muted); }
        .faq article.open p { display: block; }

        /* Footer now comes from the shared Site.css so every Guest page matches. */

        @media (max-width: 1200px) {
            .hero { height: auto; min-height: 640px; }
            .hero h1 { font-size: 48px; line-height: 1.2; }
            .hero-content { margin-left: 24px; padding-top: 64px; }
            .cities-grid { grid-template-columns: repeat(3, 1fr); }
        }
        @media (max-width: 980px) {
            .features { grid-template-columns: repeat(2, 1fr); padding: 64px 24px 32px; }
            .search-grid { grid-template-columns: 1fr 1fr; }
            .properties-section .property-grid,
            .properties-section:not(.pg-section) .property-grid,
            .pg-section .property-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
            .promise-grid, .testimonial-grid { grid-template-columns: repeat(2, 1fr); }
            .footer-grid { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 760px) {
            .hero { min-height: 0; height: auto; }
            .hero h1 { font-size: 34px; line-height: 1.2; }
            .hero-content { padding: 48px 0 96px; margin-left: auto; text-align: left; }
            .search-card { margin-top: -28px; }
            .features, .promise-grid, .testimonial-grid,
            .properties-section .property-grid,
            .pg-section .property-grid { grid-template-columns: 1fr; }
            .cities-grid { grid-template-columns: repeat(2, 1fr); }
            .location-inner { grid-template-columns: 1fr; }
            .search-grid { grid-template-columns: 1fr 1fr; }
            .hero-actions .btn { height: 48px; font-size: 14px; }
        }
        @media (max-width: 768px) {
            .menu-toggle { display: block; background: none; border: 0; color: #5f524b;
                font-size: 22px; line-height: 1; cursor: pointer; padding: 6px; }
            .main-nav { display: none; position: absolute; top: 100%; left: 0; right: 0;
                flex-direction: column; gap: 2px; padding: 10px 16px 14px;
                background: #fff8f2; border-bottom: 1px solid var(--home-border);
                box-shadow: 0 10px 24px rgba(0,0,0,.06); }
            .main-nav.open { display: flex; }
            .main-nav a { display: block; padding: 11px 12px; font-size: 14px; }
        }
        @media (max-width: 560px) {
            .search-grid { grid-template-columns: 1fr; }
            .hero h1 { font-size: 30px; }
            .cities-grid { grid-template-columns: 1fr 1fr; }
            .footer-bottom { flex-direction: column; gap: 8px; }
        }
    </style>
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
                        <asp:ListItem Text="Rajkot" Value="Rajkot" />
                        <asp:ListItem Text="Ahmedabad" Value="Ahmedabad" />
                        <asp:ListItem Text="Pune" Value="Pune" />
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
                            <div class='property-image <%# Eval("ImageClass") %>'>
                                <%# (bool)Eval("IsVerified") ? "<span class=\"verified\">★ Verified</span>" : "" %>
                                <a class="wish" href='PropertyDetails.aspx?id=<%# Eval("Id") %>' title="Save this property">♡</a>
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
                                    <a href="Compare.aspx" class="btn compare-button">Compare</a>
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
                            <div class='property-image <%# Eval("ImageClass") %>'>
                                <%# (bool)Eval("IsVerified") ? "<span class=\"verified\">★ Verified</span>" : "" %>
                                <a class="wish" href='PropertyDetails.aspx?id=<%# Eval("Id") %>' title="Save this property">♡</a>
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
                                    <a href="Compare.aspx" class="btn compare-button">Compare</a>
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
