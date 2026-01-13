<%@ Page Title="Products" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="Smart_Tech.Products" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="headContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />

    <style>
        /* Page title */
        h2 { 
            font-family: 'Orbitron', sans-serif; 
            color: #007bff; 
            text-align: center; 
            margin-bottom: 30px;
            text-shadow: 0 0 10px #00cfff, 0 0 20px #00f0ff;
        }

        /* Search bar */
        .search-bar .form-control {
            border-radius: 30px 0 0 30px;
            border: 2px solid #00cfff;
        }
        .search-bar .btn {
            border-radius: 0 30px 30px 0;
            background: linear-gradient(45deg, #00cfff, #007bff, #00f0ff);
            color: #fff;
            font-weight: 700;
            transition: 0.3s ease;
        }
        .search-bar .btn:hover {
            transform: scale(1.05);
            box-shadow: 0 5px 20px #00cfff50, 0 0 20px #00f0ff30;
        }

        /* Product card */
        .product-card {
            position: relative;
            border-radius: 15px;
            overflow: hidden;
            cursor: pointer;
            background: rgba(255,255,255,0.05);
            box-shadow: 0 0 20px #00cfff20, 0 0 40px #00f0ff10;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            height: 100%;
        }
        .product-card:hover {
            transform: translateY(-5px) scale(1.03);
            box-shadow: 0 0 40px #00cfff70, 0 0 80px #00f0ff50;
        }

        /* Product image wrapper */
        .product-image-wrapper {
            position: relative;
            overflow: hidden;
            border-radius: 15px;
        }

        .product-image-wrapper::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 10%;
            width: 80%;
            height: 15px;
            background: radial-gradient(ellipse at center, rgba(0, 204, 255, 0.4) 0%, rgba(0, 204, 255, 0) 70%);
            opacity: 0;
            transform: scale(0.8);
            transition: opacity 0.4s ease, transform 0.4s ease;
            filter: blur(4px);
        }

        .product-card:hover .product-image-wrapper::after {
            opacity: 1;
            transform: scale(1);
        }

        /* Image floating up effect */
        .product-image-wrapper img {
            width: 100%;
            height: 220px;
            object-fit: contain;
            transition: transform 0.5s ease, filter 0.5s ease, box-shadow 0.5s ease;
        }

        .product-card:hover .product-image-wrapper img {
            transform: translateY(-20px) scale(1.07);
            filter: brightness(0.95);
            box-shadow: 0 15px 25px rgba(0, 204, 255, 0.3);
        }

        .product-card h6 {
            font-family: 'Orbitron', sans-serif;
            color: #00cfff;
            margin-top: 10px;
            font-weight: 700;
        }
        .product-card p {
            color: #004a99;
            font-weight: 500;
        }

        /* Glowing ripple button */
        .btn-ripple {
            background: linear-gradient(45deg, #00cfff, #007bff, #00f0ff);
            color: #fff !important;
            font-weight: 700;
            border-radius: 30px;
            border: none;
            transition: 0.3s ease, box-shadow 0.3s ease, transform 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        .btn-ripple:hover {
            transform: scale(1.05);
            box-shadow: 0 5px 20px #00cfff80, 0 0 40px #00f0ff60;
        }

        /* Quick View button */
        .quick-view-btn {
            background: #ff6b6b;
            color: #fff !important;
            border: none;
            box-shadow: 0 0 10px #ff6b6b50, 0 0 20px #ff878750;
            transition: 0.3s ease, box-shadow 0.3s ease, transform 0.3s ease;
        }
        .quick-view-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 0 20px #ff6b6b80, 0 0 40px #ff8787a0;
        }

        /* Add to Cart button */
        .btn-success {
            background: linear-gradient(45deg, #28a745, #198754);
            color: #fff;
            border: none;
            box-shadow: 0 0 10px #28a74550, 0 0 20px #19875450;
            transition: 0.3s ease, box-shadow 0.3s ease, transform 0.3s ease;
        }
        .btn-success:hover {
            transform: scale(1.05);
            box-shadow: 0 0 20px #28a74580, 0 0 40px #198754a0;
        }

        /* Details button inside modal */
        #btnModalDetails {
            background: linear-gradient(45deg, #ff5722, #ff9800);
            color: #fff;
            border-radius: 30px;
            font-weight: 700;
            border: none;
            box-shadow: 0 0 10px #ff572250, 0 0 20px #ff980050;
            transition: 0.3s ease, box-shadow 0.3s ease, transform 0.3s ease;
        }
        #btnModalDetails:hover {
            transform: scale(1.05);
            box-shadow: 0 0 20px #ff572280, 0 0 40px #ff980080;
        }

        /* No products message */
        #divMessage .card {
            background: rgba(255,255,255,0.05);
            border: 2px solid #00cfff;
            color: #004a99;
            text-align: center;
        }

        /* Quick View Modal */
        .modal-content {
            border-radius: 15px;
            background: rgba(255,255,255,0.05);
            box-shadow: 0 0 30px #00cfff40, 0 0 60px #00f0ff20;
            color: #004a99;
        }
        .modal-header {
            border-bottom: 1px solid #00cfff;
        }
        #modalName { color: #007bff; font-weight: 700; }
        #modalPrice { font-size: 1.2rem; color: #28a745; }
        #modalDescription { font-size: 0.95rem; color: #004a99; }
    </style>
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Products</h2>

    <!-- Search bar -->
    <div class="search-bar input-group mb-4">
        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" Placeholder="Search products..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
        <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-ripple" Text="Search" OnClick="btnSearch_Click" />
    </div>

    <!-- No products message -->
    <div id="divMessage" runat="server" class="text-center my-5" style="display:none;">
        <div class="card border-warning mx-auto" style="max-width: 400px;">
            <div class="card-body">
                <h5 class="card-title text-warning">No products found</h5>
                <p class="card-text">Sorry, the product you are looking for does not exist. Try another search.</p>
                <asp:Button ID="btnShowAll" runat="server" CssClass="btn btn-ripple btn-warning btn-sm" Text="Show All Products" OnClick="btnShowAll_Click" />
            </div>
        </div>
    </div>

    <!-- Products grid -->
    <div class="row g-4">
        <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
            <ItemTemplate>
                <div class="col-md-3 col-sm-6">
                    <div class="card product-card h-100 text-center position-relative ripple">
                        <div class="product-image-wrapper">
                            <a href='ProductDetails.aspx?id=<%# Eval("ProductID") %>'>
                                <img src='<%# Eval("ImageUrl") %>' class="card-img-top" alt='<%# Eval("ProductName") %>' />
                            </a>
                        </div>
                        <div class="card-body">
                            <h6><%# Eval("ProductName") %></h6>
                            <p class="mb-2">₹<%# Eval("Price") %></p>
                            <div class="d-flex justify-content-center gap-2">
                                <button type="button" class="btn quick-view-btn btn-sm" data-id='<%# Eval("ProductID") %>'>
                                    Quick View
                                </button>
                                <asp:Button ID="btnAddToCart" runat="server" CommandName="AddToCart" CommandArgument='<%# Eval("ProductID") %>' 
                                            Text="Add to Cart" CssClass="btn btn-success btn-sm" />
                            </div>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <!-- Quick View Modal -->
    <div class="modal fade" id="quickViewModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Product Quick View</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-5 text-center">
                            <img id="modalImage" src="" class="img-fluid rounded modal-img" />
                        </div>
                        <div class="col-md-7">
                            <h5 id="modalName"></h5>
                            <p id="modalPrice"></p>
                            <p id="modalDescription"></p>
                            <a id="btnModalDetails" class="btn w-100" href="#">Details</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.querySelectorAll('.quick-view-btn').forEach(button => {
            button.addEventListener('click', function () {
                const productId = this.getAttribute('data-id');
                const detailsBtn = document.getElementById('btnModalDetails');
                detailsBtn.href = 'ProductDetails.aspx?id=' + productId;

                fetch('GetProductDetails.ashx?id=' + productId)
                    .then(res => res.json())
                    .then(data => {
                        document.getElementById('modalImage').src = data.ImageUrl;
                        document.getElementById('modalName').innerText = data.ProductName;
                        document.getElementById('modalPrice').innerText = '₹' + data.Price;
                        document.getElementById('modalDescription').innerText = data.Description;

                        const modal = new bootstrap.Modal(document.getElementById('quickViewModal'));
                        modal.show();
                    });
            });
        });
    </script>
</asp:Content>
