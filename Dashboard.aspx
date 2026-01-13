<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Smart_Tech.Dashboard" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="headContent" runat="server">
    <style>
        /* ---------------- Advertisement / Carousel Section ---------------- */
        .adv-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            background: #f2f2f2;
            padding: 40px 0;
        }

        .adv-card-container {
            width: 90%;
            max-width: 1000px;
            background: #eaeaea;
            border-radius: 14px;
            padding: 20px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }

        .adv-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .carousel-item img {
            width: 100%;
            height: 400px; /* Uniform height */
            object-fit: cover;
            display: block;
            border-radius: 10px;
        }

        /* Single caption container at bottom */
        .carousel-caption {
            position: absolute;
            bottom: 20px;
            left: 50%;
            transform: translateX(-50%);
            max-width: 90%;
            background: rgba(0, 0, 0, 0.6);
            padding: 15px 25px;
            border-radius: 10px;
            color: #fff;
            text-align: center;
        }

        .carousel-caption h3 {
            font-size: 1.6rem;
            font-weight: bold;
            margin-bottom: 5px;
        }

        .carousel-caption p {
            font-size: 1rem;
            margin: 0;
        }

        .carousel-control-prev-icon,
        .carousel-control-next-icon {
            background-size: 40px 40px;
        }

        /* ---------------- Product Cards ---------------- */
        .product-card { 
            transition: transform 0.4s ease, box-shadow 0.4s ease; 
            cursor: pointer;
            background: #fff;
            border-radius: 10px;
            padding: 15px;
        }

        .product-card:hover { 
            transform: translateY(-10px) scale(1.03); 
            box-shadow: 0 8px 25px rgba(0,0,0,0.25); 
        }

        .product-card img { 
            height: 200px; 
            width: 100%; 
            object-fit: contain; 
            background: #fff; 
            border-radius: 8px; 
            padding: 10px;
        }

        .product-card h6 { 
            font-family: 'Roboto', sans-serif; 
            font-weight: 500; 
        }

        .product-card p { 
            font-family: 'Roboto', sans-serif; 
            font-size: 0.9rem; 
            color: #555; 
        }

        .btn-view { 
            transition: background-color 0.3s ease, transform 0.3s ease; 
        }

        .btn-view:hover { 
            background-color: #0056b3; 
            transform: scale(1.05); 
        }
    </style>
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">

    <!-- ---------------- Advertisement Carousel ---------------- -->
    <div class="adv-wrapper">
        <div class="adv-card-container">
            <div class="adv-card">
                <div id="heroCarousel" class="carousel slide" data-bs-ride="carousel" data-bs-interval="4000">
                    <div class="carousel-indicators">
                        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active"></button>
                        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1"></button>
                        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2"></button>
                    </div>
                    <div class="carousel-inner text-center">
                        <div class="carousel-item active">
                            <img src="images/advh.png" alt="Smartphone Sale">
                           
                        </div>
                        <div class="carousel-item">
                            <img src="images/adv.png" alt="Bluetooth Speaker">
                        </div>
                        <div class="carousel-item">
                            <img src="images/advp.png" alt="Wireless Headphones">
                           
                        </div>
                    </div>
                    <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
                        <span class="carousel-control-prev-icon"></span>
                    </button>
                    <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
                        <span class="carousel-control-next-icon"></span>
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- ---------------- Featured Products ---------------- -->
    <div class="container mt-5 mb-5">
        <h3 class="mb-4 text-center">Featured Products</h3>
        <div class="row g-4">
            <asp:Repeater ID="rptProducts" runat="server">
                <ItemTemplate>
                    <div class="col-md-3">
                        <div class="card product-card shadow-sm h-100">
                            <img src='<%# Eval("ImageUrl") %>' class="card-img-top" alt='<%# Eval("ProductName") %>' />
                            <div class="card-body text-center">
                                <h6 class="card-title"><%# Eval("ProductName") %></h6>
                                <p class="text-muted mb-2">₹<%# Eval("Price") %></p>
                                <a href='ProductDetails.aspx?id=<%# Eval("ProductID") %>' class="btn btn-primary btn-sm btn-view">View</a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>

</asp:Content>
