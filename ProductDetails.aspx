<%@ Page Title="Product Details" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" 
    CodeBehind="ProductDetails.aspx.cs" Inherits="Smart_Tech.ProductDetails" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="headContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />

    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f8f9fa; }

        .product-card { 
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border-radius: 12px; padding: 20px;
            background-color: #fff; box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .product-card:hover { transform: translateY(-10px); box-shadow: 0 15px 25px rgba(0,0,0,0.25); }

        .img-magnifier-container { display: inline-block; cursor: pointer; }
        .img-magnifier-container img { border-radius: 12px; max-width: 100%; }

        #btnAddToCart { transition: all 0.3s ease; border-radius: 8px; font-weight: 600; padding: 10px 20px; }
        #btnAddToCart:hover { background-color: #004aad; box-shadow: 0 5px 15px rgba(0,0,0,0.3); }

        h3 { font-weight: 600; margin-bottom: 15px; }
        p { font-weight: 400; color: #555; }

        .product-price {
            display: inline-block;
            background: linear-gradient(90deg, #ff7e5f, #feb47b);
            color: #fff; font-weight: 700; font-size: 1.5rem;
            padding: 10px 20px; border-radius: 8px; box-shadow: 0 5px 10px rgba(0,0,0,0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .product-price:hover { transform: translateY(-3px); box-shadow: 0 8px 15px rgba(0,0,0,0.3); }

        /* Modal styling */
        .modal-content { background-color: #111; border-radius: 12px; border: none; }
        .modal-body { display: flex; justify-content: center; align-items: center; padding: 20px; }
        .modal-body img { max-width: 100%; border-radius: 12px; display: block; }
    </style>
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-10">
                <div class="row g-4 product-card">
                    <!-- Left: Product image -->
                    <div class="col-md-6 d-flex flex-column align-items-center">
                        <div class="img-magnifier-container">
                            <asp:Image ID="imgProduct" runat="server" CssClass="img-fluid" 
                                OnClick="imgProduct_Click" data-bs-toggle="modal" data-bs-target="#zoomModal" />
                        </div>
                    </div>

                    <!-- Right: Product info -->
                    <div class="col-md-6 d-flex flex-column justify-content-center">
                        <h3><asp:Label ID="lblProductName" runat="server" /></h3>
                        <p><asp:Label ID="lblDescription" runat="server" /></p>
                        <h5>Price: <span class="product-price">₹<asp:Label ID="lblPrice" runat="server" /></span></h5>
                        <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" 
                            CssClass="btn btn-primary mt-3" OnClick="btnAddToCart_Click" />
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal for zoom -->
    <div class="modal fade" id="zoomModal" tabindex="-1" aria-labelledby="zoomModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-body">
                    <img id="imgZoomModal" src="" alt="Product Zoom" />
                </div>
                <div class="modal-footer border-0 justify-content-center">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        // On clicking product image, open modal and show same image
        const imgProduct = document.getElementById('<%= imgProduct.ClientID %>');
        const imgZoomModal = document.getElementById('imgZoomModal');

        imgProduct.addEventListener('click', () => {
            imgZoomModal.src = imgProduct.src;
        });
    </script>
</asp:Content>
