<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="Smart_Tech.Checkout" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Checkout</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style>
        .checkout-container {
            max-width: 500px;
            margin: 50px auto;
            text-align: center;
            border: 1px solid #ccc;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 2px 2px 10px #aaa;
        }
        .btn-action {
            background-color: #2ecc71;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
        }
        .btn-action:hover { background-color: #27ae60; }
        .message { margin-top: 20px; font-weight: bold; }

        .otp-boxes {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin: 15px 0;
        }
        .otp-boxes input {
            width: 45px;
            height: 50px;
            text-align: center;
            font-size: 24px;
            border: 1px solid #ccc;
            border-radius: 6px;
            outline: none;
            transition: 0.3s;
        }
        .otp-boxes input:focus {
            border-color: #2ecc71;
            box-shadow: 0 0 5px #2ecc71;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="checkout-container">
            <h2>🛒 Checkout</h2>

            <!-- Email Verification Panel -->
            <asp:Panel ID="pnlEmail" runat="server">
                <asp:Label ID="lblEmail" runat="server" Text="Enter your registered email:"></asp:Label><br />
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control mb-2"></asp:TextBox>
                <asp:Button ID="btnVerifyEmail" runat="server" Text="Send OTP" CssClass="btn-action mt-2" OnClick="btnVerifyEmail_Click" />
            </asp:Panel>

            <!-- OTP Panel -->
            <asp:Panel ID="pnlOTP" runat="server" Visible="false">
                <asp:Label ID="lblOTP" runat="server" Text="Enter the 6-digit OTP sent to your email:"></asp:Label>
                
                <div class="otp-boxes">
                    <input type="text" maxlength="1" class="otp-input" />
                    <input type="text" maxlength="1" class="otp-input" />
                    <input type="text" maxlength="1" class="otp-input" />
                    <input type="text" maxlength="1" class="otp-input" />
                    <input type="text" maxlength="1" class="otp-input" />
                    <input type="text" maxlength="1" class="otp-input" />
                </div>

                <asp:HiddenField ID="hfOTP" runat="server" />

                <asp:Button ID="btnVerifyOTP" runat="server" Text="Confirm Order" CssClass="btn-action mt-2" OnClick="btnVerifyOTP_Click" />
            </asp:Panel>

            <asp:Label ID="lblMessage" runat="server" CssClass="message" ForeColor="Green"></asp:Label>

            <!-- Back to shopping button (hidden by default) -->
            <asp:Button ID="btnBackToProducts" runat="server" 
                CssClass="btn btn-primary mt-3"
                Text="⬅ Back to Products"
                Visible="false"
                PostBackUrl="~/Products.aspx" />
        </div>
    </form>

    <script>
        const inputs = document.querySelectorAll('.otp-input');

        inputs.forEach((input, index) => {
            input.addEventListener('input', () => {
                if (input.value.length === 1 && index < inputs.length - 1) {
                    inputs[index + 1].focus();
                }
            });

            input.addEventListener('keydown', (e) => {
                if (e.key === 'Backspace' && input.value === '' && index > 0) {
                    inputs[index - 1].focus();
                }
            });
        });

        document.getElementById('<%= btnVerifyOTP.ClientID %>').addEventListener('click', () => {
            let otpValue = '';
            inputs.forEach(i => otpValue += i.value);
            document.getElementById('<%= hfOTP.ClientID %>').value = otpValue;
        });
    </script>
</body>
</html>
