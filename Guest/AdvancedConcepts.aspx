<%@ Page Title="Advanced Concepts" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdvancedConcepts.aspx.cs" Inherits="AVASTHANAM.Guest.AdvancedConcepts" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page">
        <section class="welcome">
            <span>ADVANCED C# CONCEPTS</span>
            <h1>Advanced Concepts Demo</h1>
            <p>Interfaces, Events, Indexers, Lambda, LINQ, Threading, Collections</p>
        </section>

        <!-- Interfaces -->
        <section>
            <div class="page-title">
                <h2>1. Interfaces</h2>
            </div>
            <div class="panel">
                <p><b>ISearchable Interface:</b> Defines search functionality</p>
                <p><b>IComparable Interface:</b> Defines comparison functionality</p>
                <p><b>IDisplayable Interface:</b> Defines display functionality</p>
                <asp:Button ID="btnInterface" runat="server" Text="Test Interfaces" CssClass="btn primary" OnClick="btnInterface_Click" />
                <asp:Label ID="lblInterface" runat="server" />
            </div>
        </section>

        <!-- Events -->
        <section>
            <div class="page-title">
                <h2>2. Events</h2>
            </div>
            <div class="panel">
                <p><b>BookingRequest Event:</b> Triggered when booking request is received</p>
                <asp:Button ID="btnEvent" runat="server" Text="Trigger Event" CssClass="btn primary" OnClick="btnEvent_Click" />
                <asp:Label ID="lblEvent" runat="server" />
            </div>
        </section>

        <!-- Indexer -->
        <section>
            <div class="page-title">
                <h2>3. Indexer</h2>
            </div>
            <div class="panel">
                <p><b>PropertyCollection Indexer:</b> Access properties by index</p>
                <asp:Button ID="btnIndexer" runat="server" Text="Test Indexer" CssClass="btn primary" OnClick="btnIndexer_Click" />
                <asp:Label ID="lblIndexer" runat="server" />
            </div>
        </section>

        <!-- Lambda Expressions -->
        <section>
            <div class="page-title">
                <h2>4. Lambda Expressions</h2>
            </div>
            <div class="panel">
                <p><b>Lambda:</b> Filter properties using lambda expressions</p>
                <asp:Button ID="btnLambda" runat="server" Text="Test Lambda" CssClass="btn primary" OnClick="btnLambda_Click" />
                <asp:Label ID="lblLambda" runat="server" />
            </div>
        </section>

        <!-- Regular Expressions -->
        <section>
            <div class="page-title">
                <h2>5. Regular Expressions</h2>
            </div>
            <div class="panel">
                <p><b>Email Validation:</b> Using Regex to validate email</p>
                <asp:TextBox ID="txtEmail" runat="server" placeholder="Enter email" />
                <asp:Button ID="btnRegex" runat="server" Text="Validate Email" CssClass="btn primary" OnClick="btnRegex_Click" />
                <asp:Label ID="lblRegex" runat="server" />
            </div>
        </section>

        <!-- Multi Threading -->
        <section>
            <div class="page-title">
                <h2>6. Multi Threading</h2>
            </div>
            <div class="panel">
                <p><b>Thread:</b> Process multiple tasks simultaneously</p>
                <asp:Button ID="btnThread" runat="server" Text="Test Threading" CssClass="btn primary" OnClick="btnThread_Click" />
                <asp:Label ID="lblThread" runat="server" />
            </div>
        </section>

        <!-- Generic & Non-Generic Collections -->
        <section>
            <div class="page-title">
                <h2>7. Generic & Non-Generic Collections</h2>
            </div>
            <div class="panel">
                <p><b>Generic:</b> List&lt;T&gt;, Dictionary&lt;TKey, TValue&gt;</p>
                <p><b>Non-Generic:</b> ArrayList, Hashtable, Stack, Queue</p>
                <asp:Button ID="btnCollections" runat="server" Text="Test Collections" CssClass="btn primary" OnClick="btnCollections_Click" />
                <asp:Label ID="lblCollections" runat="server" />
            </div>
        </section>

        <!-- LINQ -->
        <section>
            <div class="page-title">
                <h2>8. LINQ</h2>
            </div>
            <div class="panel">
                <p><b>LINQ:</b> Query collections using LINQ</p>
                <asp:Button ID="btnLINQ" runat="server" Text="Test LINQ" CssClass="btn primary" OnClick="btnLINQ_Click" />
                <asp:Label ID="lblLINQ" runat="server" />
            </div>
        </section>
    </main>
</asp:Content>