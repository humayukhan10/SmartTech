<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="Smart_Tech.ManageUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        h2 { color: #2c3e50; font-weight: 700; }
        .table th { background-color: #2c3e50; color: white; }
        .table tr:hover { background-color: #f8f9fa; }
        .container { max-width: 1000px; margin-top: 40px; }
        .btn { margin-right: 5px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <h2 class="text-center mb-4">👥 Manage Users</h2>

        <asp:GridView ID="gvUsers" runat="server" CssClass="table table-bordered table-hover table-striped"
            AutoGenerateColumns="False" DataKeyNames="Id"
            OnRowCommand="gvUsers_RowCommand">
            <Columns>
                <asp:BoundField DataField="Id" HeaderText="User ID" ReadOnly="True" />
                <asp:BoundField DataField="Username" HeaderText="Username" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="Role" HeaderText="Role" />

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnMakeAdmin" runat="server" Text="Make Admin"
                            CssClass="btn btn-sm btn-success"
                            CommandName="MakeAdmin" CommandArgument='<%# Eval("Id") %>'
                            Visible='<%# Eval("Role").ToString() != "Admin" %>' />

                        <asp:Button ID="btnDelete" runat="server" Text="Delete"
                            CssClass="btn btn-sm btn-danger"
                            CommandName="DeleteUser" CommandArgument='<%# Eval("Id") %>'
                            OnClientClick="return confirm('Are you sure you want to delete this user?');" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <asp:Label ID="lblMessage" runat="server" CssClass="text-success fw-bold mt-2 d-block"></asp:Label>
    </div>
</asp:Content>
