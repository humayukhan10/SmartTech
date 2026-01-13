<%@ Page Title="View Orders" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ViewOrders.aspx.cs" Inherits="Smart_Tech.ViewOrders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        h2 {
            color: #2c3e50;
            font-weight: 700;
        }

        .table th {
            background-color: #2c3e50;
            color: white;
        }

        .table tr:hover {
            background-color: #f8f9fa;
        }

        .container {
            max-width: 1100px;
            margin-top: 40px;
        }

        .search-bar {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 25px;
        }

        .btn {
            margin-right: 5px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <h2 class="text-center mb-4">📦 Admin – View Orders</h2>

        <!-- Date Filter Section -->
        <div class="search-bar">
            <div class="row align-items-end">
                <div class="col-md-4">
                    <label for="txtFromDate" class="form-label fw-semibold">From Date:</label>
                    <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                </div>
                <div class="col-md-4">
                    <label for="txtToDate" class="form-label fw-semibold">To Date:</label>
                    <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                </div>
                <div class="col-md-4 d-flex gap-2">
                    <asp:Button ID="btnFilter" runat="server" Text="🔍 Filter" CssClass="btn btn-primary mt-3 w-50" OnClick="btnFilter_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="❌ Clear" CssClass="btn btn-secondary mt-3 w-50" OnClick="btnClear_Click" />
                </div>
            </div>
        </div>

        <!-- Order Details Section -->
        <asp:Panel ID="pnlOrderDetails" runat="server" Visible="false" CssClass="mb-4">
            <h4 class="mb-3">🧾 Order Details</h4>
            <asp:GridView ID="gvOrderDetails" runat="server" CssClass="table table-bordered table-striped" AutoGenerateColumns="False">
                <Columns>
                    <asp:BoundField DataField="ProductName" HeaderText="Product" />
                    <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                    <asp:BoundField DataField="Price" HeaderText="Price (₹)" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="Total" HeaderText="Total (₹)" DataFormatString="{0:N2}" />
                </Columns>
            </asp:GridView>
        </asp:Panel>

        <!-- Orders Table -->
        <asp:GridView ID="gvOrders" runat="server" CssClass="table table-bordered table-striped table-hover"
            AutoGenerateColumns="False" AllowPaging="True" PageSize="10"
            OnPageIndexChanging="gvOrders_PageIndexChanging"
            OnRowCommand="gvOrders_RowCommand">

            <Columns>
                <asp:BoundField DataField="OrderID" HeaderText="Order ID" ReadOnly="True" />
                <asp:BoundField DataField="OrderDate" HeaderText="Order Date" DataFormatString="{0:dd-MM-yyyy HH:mm}" />
                <asp:BoundField DataField="TotalAmount" HeaderText="Total (₹)" DataFormatString="{0:N2}" />

                <asp:TemplateField HeaderText="Confirmed">
                    <ItemTemplate>
                        <%# Convert.ToBoolean(Eval("IsConfirmed")) ? "✅ Yes" : "❌ No" %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Completed">
                    <ItemTemplate>
                        <%# Convert.ToBoolean(Eval("IsCompleted")) ? "🏁 Yes" : "❌ No" %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnConfirm" runat="server" Text="Confirm"
                            CommandName="ConfirmOrder" CommandArgument='<%# Eval("OrderID") %>'
                            CssClass="btn btn-success btn-sm"
                            Visible='<%# !Convert.ToBoolean(Eval("IsConfirmed")) %>' />

                        <asp:Button ID="btnComplete" runat="server" Text="Mark Completed"
                            CommandName="CompleteOrder" CommandArgument='<%# Eval("OrderID") %>'
                            CssClass="btn btn-warning btn-sm"
                            Visible='<%# Convert.ToBoolean(Eval("IsConfirmed")) && !Convert.ToBoolean(Eval("IsCompleted")) %>' />

                        <asp:Button ID="btnView" runat="server" Text="View Details"
                            CommandName="ViewDetails" CommandArgument='<%# Eval("OrderID") %>'
                            CssClass="btn btn-info btn-sm" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>

            <PagerStyle CssClass="pagination-ys" />
        </asp:GridView>

        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger fw-bold"></asp:Label>
    </div>
</asp:Content>
