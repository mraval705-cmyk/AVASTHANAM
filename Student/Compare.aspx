<%@ Page Title="Compare Properties" Language="C#" MasterPageFile="~/Student.Master" AutoEventWireup="true" CodeBehind="Compare.aspx.cs" Inherits="AVASTHANAM.Student.Compare" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <main class="student-page">
        <!-- Empty State (user compare 1.png) -->
        <asp:Panel ID="pnlEmpty" runat="server" CssClass="compare-empty">
            <h1 style="font-family: 'Lora', serif; font-size: 32px; margin-bottom: 12px; color: #3d2a22;">Nothing to compare yet</h1>
            <p style="color: #9a7b6e; font-size: 15px; margin-bottom: 28px;">Add up to 4 properties from the search results to compare them here.</p>
            <a class="btn-student-primary" href="Explore.aspx">Explore Accommodation</a>
        </asp:Panel>

        <!-- Populated State (User compare 2.png) -->
        <asp:Panel ID="pnlCompare" runat="server">
            <div class="acct-bar" style="margin-bottom: 24px;">
                <div class="acct-head">
                    <h1>Compare Properties</h1>
                    <p>Comparing <asp:Label ID="lblCount" runat="server" /> accommodations</p>
                </div>
                <div style="display: flex; gap: 12px;">
                    <asp:Button ID="btnClearAll" runat="server" Text="Clear All" CssClass="btn-student-outline" OnClick="btnClearAll_Click" />
                    <a class="btn-student-primary" href="Explore.aspx">Add More</a>
                </div>
            </div>

            <!-- Property Cards Grid Header -->
            <div class="compare-matrix-wrap" style="overflow-x: auto;">
                <table class="compare-matrix-table" style="width: 100%; border-collapse: collapse; min-width: 800px;">
                    <thead>
                        <tr>
                            <th style="width: 180px; padding: 16px; text-align: left; font-size: 11px; text-transform: uppercase; color: #9a7b6e; vertical-align: bottom;">PROPERTY</th>
                            <asp:Repeater ID="rptPropertyHeaders" runat="server" OnItemCommand="rptPropertyHeaders_ItemCommand">
                                <ItemTemplate>
                                    <th style="padding: 12px; text-align: center; vertical-align: top; width: 220px;">
                                        <div style="background: #ffffff; border: 1px solid #eadbc8; border-radius: 12px; overflow: hidden; position: relative; text-align: left;">
                                            <div style="position: relative; height: 130px; background-size: cover; background-position: center; background-image: url('<%# ResolveUrl(Eval("ImageUrl").ToString()) %>');" class='<%# Eval("ImageClass") %>'>
                                                <%# (bool)Eval("IsVerified") ? "<span style=\"position: absolute; top: 8px; left: 8px; background: rgba(255,255,255,0.9); color: #c89b3c; font-size: 10px; font-weight: 600; padding: 2px 6px; border-radius: 10px;\">★ Verified</span>" : "" %>
                                                <asp:LinkButton ID="btnRemove" runat="server" CommandName="Remove" CommandArgument='<%# Eval("Id") %>'
                                                    style="position: absolute; top: 8px; right: 8px; background: rgba(255,255,255,0.9); color: #3d2a22; width: 24px; height: 24px; border-radius: 50%; display: flex; align-items: center; justify-content: center; text-decoration: none; font-size: 14px; font-weight: bold;">✕</asp:LinkButton>
                                            </div>
                                            <div style="padding: 12px;">
                                                <strong style="display: block; font-family: 'Lora', serif; font-size: 15px; color: #3d2a22;"><%# Eval("Name") %></strong>
                                                <small style="color: #9a7b6e; font-size: 12px;"><%# Eval("City") %></small>
                                                <div style="display: flex; gap: 6px; margin-top: 10px;">
                                                    <a href='PropertyDetails.aspx?id=<%# Eval("Id") %>' class="btn-student-outline" style="flex: 1; text-align: center; padding: 6px 4px; font-size: 12px;">View</a>
                                                    <a href='PropertyDetails.aspx?id=<%# Eval("Id") %>#request' class="btn-student-primary" style="flex: 1; text-align: center; padding: 6px 4px; font-size: 12px;">Request</a>
                                                </div>
                                            </div>
                                        </div>
                                    </th>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Literal ID="litMatrixRows" runat="server" />
                    </tbody>
                </table>
            </div>

            <div style="margin-top: 16px; font-size: 13px; color: #9a7b6e;">
                <span style="color: #2b7a3e; font-weight: 600;">Green rent</span> = Lowest price &nbsp;&nbsp;|&nbsp;&nbsp;
                <span style="color: #c89b3c; font-weight: 600;">Gold rating</span> = Highest rated
            </div>
        </asp:Panel>
    </main>
</asp:Content>
