<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="Smart_Tech.ForgotPassword" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Reset Password</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 0px 15px rgba(0,0,0,0.2);
            width: 400px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        button {
            width: 100%;
            padding: 10px;
            background-color: #007bff;
            border: none;
            color: #fff;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }
        button:hover {
            background-color: #0056b3;
        }
        .message {
            margin-top: 10px;
            text-align: center;
        }
        .error { color: red; }
        .success { color: green; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>Reset Password</h2>

            <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>

            <!-- Step 1: Enter Email -->
            <asp:Panel ID="pnlEmail" runat="server">
                <asp:TextBox ID="txtEmail" runat="server" Placeholder="Enter your email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="error"></asp:RequiredFieldValidator>
                <asp:Button ID="btnVerifyEmail" runat="server" Text="Verify Email" OnClick="btnVerifyEmail_Click" />
            </asp:Panel>

            <!-- Step 2: Reset Password -->
            <asp:Panel ID="pnlReset" runat="server" Visible="false">
                <asp:TextBox ID="txtCurrentPassword" runat="server" Placeholder="Current Password" TextMode="Password"></asp:TextBox>
                <asp:TextBox ID="txtNewPassword" runat="server" Placeholder="New Password" TextMode="Password"></asp:TextBox>
                <asp:TextBox ID="txtConfirmPassword" runat="server" Placeholder="Confirm New Password" TextMode="Password"></asp:TextBox>
                <asp:Button ID="btnResetPassword" runat="server" Text="Change Password" OnClick="btnResetPassword_Click" />
                <p style="font-size:12px;color:#555;margin-top:10px;">
                    Password must be at least 8 characters long, include uppercase, lowercase, number, and special character.
                </p>
            </asp:Panel>
        </div>
    </form>
</body>
</html>
