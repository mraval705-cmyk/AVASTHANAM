<%@ Page Title="Reports" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="AVASTHANAM.Admin.Reports" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <header class="a-head">
        <h1>Reports</h1>
        <p>Simple summary reports for platform management.</p>
    </header>
    <div class="a-content">
        <div class="a-grid">
            <div class="a-panel report-section">
                <div class="a-title"><h2>Property Verification Status</h2></div>
                <asp:Repeater ID="rptVerified" runat="server">
                    <ItemTemplate>
                        <div class="a-item"><b><%# Eval("Key") %></b><span><%# Eval("Value") %></span></div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <div class="a-panel report-section">
                <div class="a-title"><h2>Booking Requests by Status</h2></div>
                <asp:Repeater ID="rptByStatus" runat="server">
                    <ItemTemplate>
                        <div class="a-item"><b><%# Eval("Key") %></b><span><%# Eval("Value") %></span></div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
        <div class="a-grid">
            <div class="a-panel report-section">
                <div class="a-title"><h2>Properties by City</h2></div>
                <asp:Repeater ID="rptByCity" runat="server">
                    <ItemTemplate>
                        <div class="a-item"><b><%# Eval("Key") %></b><span><%# Eval("Value") %></span></div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <div class="a-panel report-section">
                <div class="a-title"><h2>Properties by Type</h2></div>
                <asp:Repeater ID="rptByType" runat="server">
                    <ItemTemplate>
                        <div class="a-item"><b><%# Eval("Key") %></b><span><%# Eval("Value") %></span></div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </div>
</asp:Content>
