<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="AVASTHANAM.Guest.About" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <section class="about-hero">
        <span>OUR STORY</span>
        <h1>Built for the student<br />who <em>needs to belong.</em></h1>
        <p>Avasthanam — meaning "a place" in Sanskrit — was created because every student deserves to find safe, affordable accommodation without stress, deception, or wasted weekends.</p>
    </section>

    <section class="about-section two-col">
        <div>
            <span>THE ORIGIN</span>
            <h2>Where it all began</h2>
            <p>We were students ourselves once. Moving to a new city for college, we spent weeks searching for safe, clean accommodation. The options were scattered across unreliable sources, prices were opaque, and visiting every place in person was exhausting.</p>
            <p>We asked ourselves: why is there no trustworthy platform built specifically for students finding hostels and PGs in India?</p>
            <p>Avasthanam is the answer. A platform built on verified listings, transparent information, and genuine student reviews — so the next generation of students can focus on their education, not their accommodation search.</p>
        </div>
        <div class="timeline">
            <article><b>2023</b><p>Avasthanam was conceived — born from a simple frustration: finding safe, affordable accommodation as a student in a new city is harder than it should be.</p></article>
            <article><b>2024</b><p>Platform development began. Focus: verified listings, transparent pricing, and a comparison tool designed for students — not travellers.</p></article>
            <article><b>2025</b><p>Launched across Gujarat, Maharashtra, and Karnataka.</p></article>
        </div>
    </section>

    <section class="problem-section">
        <span>WHY WE EXIST</span>
        <h2>The problems we solve</h2>
        <p class="problem-lead">Students and young professionals face real, recurring problems when searching for accommodation. We built Avasthanam to eliminate every one of these.</p>
        <div class="problem-grid">
            <p>× Unreliable listings with false photos and fabricated reviews</p>
            <p>× Hidden charges discovered only after move-in</p>
            <p>× No way to compare multiple options simultaneously</p>
            <p>× Being forced to visit in-person just to get basic information</p>
            <p>× Unsafe accommodations with no accountability</p>
            <p>× No platform designed specifically for the student context</p>
        </div>
    </section>

    <section class="about-section process-section">
        <div class="section-title">
            <span>THE PROCESS</span>
            <h2>How Avasthanam works</h2>
        </div>
        <div class="process-grid">
            <article><b>01</b><h3>Search</h3><p>Enter your city, college, and budget. Our search understands student needs.</p></article>
            <article><b>02</b><h3>Filter &amp; Compare</h3><p>Narrow results by type, gender, facilities, and distance. Compare shortlisted properties side by side.</p></article>
            <article><b>03</b><h3>View Details</h3><p>See photos, room types, facilities, food info, rules, and real student reviews.</p></article>
            <article><b>04</b><h3>Send Request</h3><p>Send an accommodation request directly to the owner. No booking fee. No middlemen.</p></article>
            <article><b>05</b><h3>Move In</h3><p>Owner confirms, you confirm details, and you have your new home.</p></article>
        </div>
    </section>

    <section class="values-section">
        <span>WHAT WE STAND FOR</span>
        <h2>Our core values</h2>
        <div class="values-grid">
            <article><h3>Verified Accommodation</h3><p>Every property on Avasthanam is reviewed before it goes live. No unverified claims. No surprises.</p></article>
            <article><h3>Transparent Pricing</h3><p>Rent, deposit, and food costs are shown clearly. What you see is what you pay.</p></article>
            <article><h3>Easy Comparison</h3><p>Compare up to 4 properties side by side. Make a confident decision, not a desperate one.</p></article>
            <article><h3>Student Friendly</h3><p>Built around academic life — college proximity, budget constraints, and safety at the centre.</p></article>
        </div>
    </section>

    <%-- Live figures taken from the shared SampleData collections. --%>
    <section class="about-stats">
        <div class="stats-grid">
            <article><b><%= StatVerified %></b><small>Verified Properties</small></article>
            <article><b><%= StatStudents %></b><small>Students Served</small></article>
            <article><b><%= StatCities %></b><small>Cities &amp; Growing</small></article>
            <article><b><%= StatRating %><i>★</i></b><small>Average Rating</small></article>
        </div>
    </section>

    <section class="about-cta">
        <h2>Ready to find your place?</h2>
        <p>Join thousands of students who found their home through Avasthanam.</p>
        <div class="cta-actions">
            <a class="btn btn-primary btn-lg" runat="server" href="~/Guest/Explore.aspx">Find Your Stay</a>
            <a class="btn btn-light btn-lg" runat="server" href="~/Guest/Register.aspx">Create Account</a>
        </div>
    </section>
</asp:Content>
