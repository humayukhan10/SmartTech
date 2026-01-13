<%@ Page Title="Cart" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="Smart_Tech.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>

    <style>
        /* Page light background */
        body {
            background-color: #f8f9fa; /* Light gray/white */
            font-family: 'Poppins', sans-serif;
        }

        h2 {
            font-weight: 700;
            color: #2c3e50; /* Dark gray for title */
            margin-bottom: 30px;
            text-align: center;
        }

        /* Container */
        .cart-container {
            max-width: 1100px;
            margin: 40px auto;
            background: #ffffff; /* White card background */
            border-radius: 20px;
            box-shadow: 0 0 25px rgba(0,0,0,0.1);
            padding: 30px;
        }

        /* Table styling */
        .table {
            color: #2c3e50; /* Dark text for readability */
            border-color: #dee2e6;
            background-color: transparent;
        }

        .table th {
            background-color: #e9ecef; /* Light gray header */
            color: #2c3e50;
            font-weight: 700;
            text-align: center;
        }

        .table td {
            vertical-align: middle;
            text-align: center;
            color: #2c3e50;
            font-weight: 600;
        }

        /* Product image */
        img {
            border-radius: 12px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        img:hover {
            transform: scale(1.1);
            box-shadow: 0 0 20px rgba(0, 123, 255, 0.2);
        }

        /* Quantity buttons */
        .qty-btn {
            padding: 6px 12px;
            margin: 0 5px;
            font-weight: bold;
            cursor: pointer;
            border-radius: 6px;
            border: 1px solid #007bff;
            background-color: #ffffff;
            color: #007bff;
            transition: 0.3s ease, box-shadow 0.3s ease;
        }

        .qty-btn:hover {
            background-color: #007bff;
            color: #ffffff;
            box-shadow: 0 0 12px rgba(0,123,255,0.4);
        }

        .qty-input {
            width: 60px;
            text-align: center;
            display: inline-block;
            background-color: #ffffff;
            border: 1px solid #007bff;
            border-radius: 6px;
            color: #2c3e50;
            font-weight: 600;
        }

        /* Total section */
        .total-section {
            text-align: right;
            margin-top: 20px;
            font-size: 20px;
            font-weight: 700;
            color: #ffffff;
            background-color: #007bff; /* Blue accent */
            padding: 15px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(0,123,255,0.2);
        }

        /* Checkout button */
        .btn-checkout {
            background: linear-gradient(45deg, #007bff, #00aaff);
            color: #fff;
            border: none;
            padding: 12px 25px;
            border-radius: 30px;
            font-weight: 700;
            transition: 0.3s ease, box-shadow 0.3s ease, transform 0.3s ease;
            text-transform: uppercase;
        }

        .btn-checkout:hover {
            transform: scale(1.05);
            box-shadow: 0 0 20px rgba(0,123,255,0.4);
            background: linear-gradient(45deg, #00aaff, #007bff);
        }

        /* Remove button */
        .btn-danger {
            border-radius: 20px;
            transition: 0.3s ease;
            background-color: #ff4d4d;
            border: none;
            color: #fff;
        }

        .btn-danger:hover {
            background-color: #ff6b6b;
            box-shadow: 0 0 15px rgba(255,77,77,0.4);
        }
    </style>

    <div class="cart-container">
        <h2>🛒 Your Shopping Cart</h2>

        <asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered text-center" DataKeyNames="CartId">
            <Columns>
                <asp:BoundField DataField="ProductName" HeaderText="Product Name" ReadOnly="True" />
                <asp:TemplateField HeaderText="Image">
                    <ItemTemplate>
                        <img src='<%# Eval("ImageUrl") %>' alt="Product Image" width="80" height="80" />
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Price (₹)">
                    <ItemTemplate>
                        <span class="price"><%# Eval("Price", "{0:N2}") %></span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Quantity">
                    <ItemTemplate>
                        <div class="d-flex justify-content-center align-items-center">
                            <button type="button" class="qty-btn" onclick="changeQty(this, -1)">-</button>
                            <input type="text" class="qty-input" value='<%# Eval("Quantity") %>' readonly data-cartid='<%# Eval("CartId") %>' />
                            <button type="button" class="qty-btn" onclick="changeQty(this, 1)">+</button>
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Total (₹)">
                    <ItemTemplate>
                        <span class="total"><%# Eval("TotalPrice", "{0:N2}") %></span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Remove">
                    <ItemTemplate>
                        <button type="button" class="btn btn-danger btn-sm" onclick="removeItem(this)" data-cartid='<%# Eval("CartId") %>'>Remove</button>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <div class="total-section">
            Total: <span id="grandTotal"><%# Session["TotalAmount"] ?? "0.00" %></span> ₹
        </div>

        <div class="text-end mt-4">
            <asp:Button ID="btnCheckout" runat="server" Text="Proceed to Checkout" CssClass="btn-checkout" OnClick="btnCheckout_Click" />
        </div>
    </div>

    <script>
        function changeQty(btn, delta) {
            var row = btn.closest('tr');
            var qtyInput = row.querySelector('.qty-input');
            var priceElem = row.querySelector('.price');
            var totalElem = row.querySelector('.total');

            var qty = parseInt(qtyInput.value);
            qty += delta;
            if (qty < 1) qty = 1;
            qtyInput.value = qty;

            var price = parseFloat(priceElem.innerText.replace(/,/g, ''));
            totalElem.innerText = (qty * price).toFixed(2);
            updateGrandTotal();

            var cartId = qtyInput.getAttribute('data-cartid');
            fetch('Cart.aspx/UpdateCartQty', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ cartId: parseInt(cartId), qty: parseInt(qty) })
            });
        }

        function removeItem(btn) {
            var row = btn.closest('tr');
            row.remove();
            updateGrandTotal();

            var cartId = btn.getAttribute('data-cartid');
            fetch('Cart.aspx/RemoveCartItem', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ cartId: parseInt(cartId) })
            });
        }

        function updateGrandTotal() {
            var rows = document.querySelectorAll('#<%= gvCart.ClientID %> tr');
            var grandTotal = 0;
            rows.forEach(function (row) {
                var totalElem = row.querySelector('.total');
                if (totalElem) grandTotal += parseFloat(totalElem.innerText) || 0;
            });
            document.getElementById('grandTotal').innerText = grandTotal.toFixed(2);
        }

        window.addEventListener('load', updateGrandTotal);
    </script>
</asp:Content>
