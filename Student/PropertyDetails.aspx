<%@ Page Title="Property Details" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="PropertyDetails.aspx.cs" Inherits="AVASTHANAM.Student.PropertyDetails" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page">
        <nav class="crumbs"><a href="Explore.aspx">&larr; Back to Explore</a></nav>
        <header class="acct-bar" style="align-items: flex-start; margin-bottom: 20px;">
            <div class="acct-head">
                <h1><asp:Label ID="lblName" runat="server" Text="Property" /></h1>
                <p><asp:Label ID="lblSummary" runat="server" /></p>
            </div>
            <div class="detail-actions">
                <a class="outline" href='<%= PropertyId > 0 ? "SavedPlaces.aspx?add=" + PropertyId : "SavedPlaces.aspx" %>'>&#9825; Save</a>
                <a class='<%= IsInCompare ? "outline btn-beige" : "outline" %>' href='<%= PropertyId > 0 ? "Compare.aspx?add=" + PropertyId : "Compare.aspx" %>'><%= IsInCompare ? "&#10003; In Compare" : "+ Add to Compare" %></a>
                <asp:Button ID="btnRequest" runat="server" Text="Send Request" CssClass="primary" OnClick="btnRequest_Click" />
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

        <div class="gallery-thumbs" style="margin-bottom: 24px;">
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

        <section class="panel">
            <div class="page-title"><h2>Property Summary</h2></div>
            <div class="info-list">
                <div class="info-item"><small>Type</small><b><asp:Label ID="lblType" runat="server" /></b></div>
                <div class="info-item"><small>For</small><b><asp:Label ID="lblGender" runat="server" /></b></div>
                <div class="info-item"><small>Monthly Rent</small><b><asp:Label ID="lblRent" runat="server" /></b></div>
                <div class="info-item"><small>Deposit</small><b><asp:Label ID="lblDeposit" runat="server" /></b></div>
                <div class="info-item"><small>Distance</small><b><asp:Label ID="lblDistance" runat="server" /></b></div>
                <div class="info-item"><small>Rating</small><b><asp:Label ID="lblRating" runat="server" /></b></div>
                <div class="info-item"><small>Facilities</small><b><asp:Label ID="lblFacilities" runat="server" /></b></div>
            </div>
            <div class="page-title" style="margin-top: 22px;"><h2>About</h2></div>
            <p style="color: #6b4c40; font-size: 14px;"><asp:Label ID="lblDescription" runat="server" /></p>
        </section>

        <section style="margin-top: 28px;">
            <div class="page-title">
                <h2>Rooms</h2>
            </div>
            <div class="mini-property-grid">
                <asp:Repeater ID="rptRooms" runat="server">
                    <ItemTemplate>
                        <article>
                            <h3>Room <%# Eval("Number") %></h3>
                            <p><%# Eval("Type") %> &middot; <%# Eval("Available") %> of <%# Eval("Capacity") %> free</p>
                            <b><%# Eval("RentText") %>/mo</b>
                            <p><%# Eval("Status") %></p>
                        </article>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>

        <section style="margin-top: 28px;">
            <div class="page-title">
                <h2>Reviews</h2>
                <a href='<%= PropertyId > 0 ? "WriteReview.aspx?propertyId=" + PropertyId : "WriteReview.aspx" %>'>Write a review &rarr;</a>
            </div>
            <div class="notification-list">
                <asp:Repeater ID="rptReviews" runat="server">
                    <ItemTemplate>
                        <div class="notification-item">
                            <div>
                                <b><%# Eval("StudentName") %> &middot; <%# Eval("Stars") %></b>
                                <p><%# Eval("Comment") %></p>
                            </div>
                            <small><%# Eval("DateText") %></small>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>
    </main>
</asp:Content>
