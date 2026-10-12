<%@ Page Title="Compare" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="Compare.aspx.cs" Inherits="AVASTHANAM.Student.Compare" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page">
        <section class="welcome">
            <span>COMPARE</span>
            <h1>Compare Properties</h1>
            <p>Compare up to 4 properties side by side.</p>
        </section>

        <section class="panel" style="margin-bottom: 24px;">
            <div class="panel-header">
                <h2>Select properties to compare</h2>
            </div>
            <asp:CheckBoxList ID="cblProperties" runat="server" RepeatColumns="2" DataTextField="Name" DataValueField="Id" />
            <asp:Button ID="btnCompare" runat="server" Text="Compare Selected" CssClass="primary" OnClick="btnCompare_Click" style="margin-top: 16px;" />
            <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
        </section>

        <div class="mini-property-grid">
            <asp:Repeater ID="rptCompare" runat="server">
                <ItemTemplate>
                    <article>
                        <h3><%# Eval("Name") %></h3>
                        <p><%# Eval("City") %> &middot; <%# Eval("Type") %></p>
                        <div class="info-list">
                            <div class="info-item"><small>Rent</small><b><%# Eval("RentText") %></b></div>
                            <div class="info-item"><small>Deposit</small><b><%# Eval("DepositText") %></b></div>
                            <div class="info-item"><small>For</small><b><%# Eval("Gender") %></b></div>
                            <div class="info-item"><small>Rating</small><b><%# Eval("RatingText") %></b></div>
                            <div class="info-item"><small>Distance</small><b><%# Eval("Distance") %></b></div>
                            <div class="info-item"><small>Facilities</small><b><%# Eval("FacilityText") %></b></div>
                        </div>
                        <a href='PropertyDetails.aspx?id=<%# Eval("Id") %>' class="primary" style="margin-top: 12px;">View Details</a>
                    </article>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </main>
</asp:Content>
