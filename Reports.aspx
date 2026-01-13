<%@ Page Title="Sales Reports" Language="C#" MasterPageFile="~/Admin.Master"
    AutoEventWireup="true" CodeBehind="Reports.aspx.cs"
    Inherits="Smart_Tech.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        .report-container {
            padding: 20px;
        }
        .report-box {
            background: #ffffff;
            padding: 20px;
            margin-bottom: 25px;
            border-radius: 8px;
            box-shadow: 0 0 5px rgba(0,0,0,0.1);
        }
        h2, h3 {
            text-align: center;
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="report-container">

        <h2>Sales Report Dashboard</h2>

        <!-- REPORT TYPE FILTER -->
        <div class="report-box">
            <h3>Select Report Type</h3>

            <asp:DropDownList ID="ddlReportType" runat="server"
                AutoPostBack="true"
                OnSelectedIndexChanged="ddlReportType_SelectedIndexChanged">
                <asp:ListItem Text="Daily Sales" Value="Daily" />
                <asp:ListItem Text="Monthly Sales" Value="Monthly" />
                <asp:ListItem Text="Yearly Sales" Value="Yearly" />
            </asp:DropDownList>
        </div>

        <!-- CHART -->
        <div class="report-box">
            <h3>Sales Graph</h3>
            <canvas id="salesChart"></canvas>
        </div>

    </div>

</asp:Content>
