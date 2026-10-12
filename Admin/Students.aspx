<%@ Page Title="Manage Students" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Students.aspx.cs" Inherits="AVASTHANAM.Admin.Students" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <header class="a-head">
        <h1>Manage Students</h1>
        <p>View and manage registered student accounts.</p>
    </header>
    <div class="a-content">
        <div class="a-panel">
            <div class="toolbar">
                <b><asp:Literal ID="litCount" runat="server" /> students registered</b>
                <span>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search students..." />
                    <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" CssClass="btn primary" />
                </span>
            </div>
            <asp:Repeater ID="rptStudents" runat="server" OnItemCommand="rptStudents_ItemCommand">
                <HeaderTemplate>
                    <table class="a-table">
                        <thead>
                            <tr>
                                <th>Student</th>
                                <th>Email</th>
                                <th>Phone</th>
                                <th>College</th>
                                <th>City</th>
                                <th>Status</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td>
                            <div class="person">
                                <i class="circle"><%# Eval("Initial") %></i>
                                <div><b><%# Eval("FullName") %></b></div>
                            </div>
                        </td>
                        <td><%# Eval("Email") %></td>
                        <td><%# Eval("Phone") %></td>
                        <td><%# Eval("College") %></td>
                        <td><%# Eval("City") %></td>
                        <td><span class='badge <%# Eval("StatusClass") %>'><%# Eval("Status") %></span></td>
                        <td>
                            <div class="actions">
                                <asp:LinkButton runat="server" Text='<%# Eval("Status").ToString() == "Active" ? "Block" : "Unblock" %>' CommandName="toggle" CommandArgument='<%# Eval("Id") %>' CssClass="btn small" />
                                <a class="btn small" href='StudentDetails.aspx?id=<%# Eval("Id") %>'>Details</a>
                            </div>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="msg" />
    </div>
</asp:Content>
