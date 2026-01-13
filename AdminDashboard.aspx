    <%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs"
    Inherits="Smart_Tech.AdminDashboard" MasterPageFile="~/Admin.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet" />

    <style>
        h2 {
            font-weight: 700;
            color: #2c3e50;
        }

        /* Dashboard Cards */
        .stat-card {
            border-radius: 18px;
            transition: all 0.3s ease;
            cursor: pointer;
            color: #fff;
            padding: 25px;
        }

        .stat-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
        }

        .stat-icon {
            font-size: 48px;
            opacity: 0.8;
        }

        .stat-value {
            font-size: 32px;
            font-weight: bold;
        }

        .stat-title {
            font-size: 18px;
            opacity: 0.9;
        }
    </style>

    <div class="container py-4">
        <h2 class="mb-4">Admin Dashboard</h2>
        <p class="text-muted">Quick overview of your SmartTech store performance.</p>

        <div class="row g-4 mt-3">

            <!-- PRODUCTS CARD -->
            <div class="col-md-3">
                <a href="ManageProducts.aspx" style="text-decoration:none;">
                    <div class="stat-card bg-primary">
                        <div class="d-flex justify-content-between">
                            <div>
                                <div class="stat-title">Total Products</div>
                                <asp:Label ID="lblTotalProducts" runat="server" CssClass="stat-value"></asp:Label>
                            </div>
                            <i class="bi bi-box-seam stat-icon"></i>
                        </div>
                    </div>
                </a>
            </div>

            <!-- ORDERS CARD -->
            <div class="col-md-3">
                <a href="ViewOrders.aspx" style="text-decoration:none;">
                    <div class="stat-card bg-success">
                        <div class="d-flex justify-content-between">
                            <div>
                                <div class="stat-title">Total Orders</div>
                                <asp:Label ID="lblTotalOrders" runat="server" CssClass="stat-value"></asp:Label>
                            </div>
                            <i class="bi bi-cart-check stat-icon"></i>
                        </div>
                    </div>
                </a>
            </div>

            <!-- USERS CARD -->
            <div class="col-md-3">
                <a href="ManageUsers.aspx" style="text-decoration:none;">
                    <div class="stat-card bg-warning">
                        <div class="d-flex justify-content-between">
                            <div>
                                <div class="stat-title">Total Users</div>
                                <asp:Label ID="lblTotalUsers" runat="server" CssClass="stat-value"></asp:Label>
                            </div>
                            <i class="bi bi-people stat-icon"></i>
                        </div>
                    </div>
                </a>
            </div>

            <!-- REVENUE CARD -->
            <div class="col-md-3">
                <div class="stat-card bg-danger">
                    <div class="d-flex justify-content-between">
                        <div>
                            <div class="stat-title">Total Revenue</div>
                            <asp:Label ID="lblRevenue" runat="server" CssClass="stat-value"></asp:Label>
                        </div>
                        <i class="bi bi-currency-rupee stat-icon"></i>
                    </div>
                </div>
            </div>

        </div>
    </div>

</asp:Content>
