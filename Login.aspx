<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Smart_Tech.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SmartTech - Login</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700&display=swap" rel="stylesheet">
    <style>
        body {
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            overflow: hidden;
            position: relative;
            background: linear-gradient(135deg, #0b0f34, #1a1f2d);
        }

        body::before {
            content: '';
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: url('https://cdn.shopify.com/s/files/1/0070/7032/articles/Header_32797302-c39f-49b9-9778-8e4ccd073571.png?v=1758555216') repeat;
            opacity: 0.1;
            z-index: 0;
            animation: moveCircuits 30s linear infinite;
        }

        @keyframes moveCircuits {
            0% { background-position: 0 0; }
            100% { background-position: 500px 500px; }
        }

        .login-card {
            background: rgba(0,0,0,0.95);
            border-radius: 25px;
            padding: 60px 50px;
            position: relative;
            overflow: hidden;
            z-index: 1;
            box-shadow: 0 0 40px #00f0ff80, 0 0 80px #00cfff40;
            border: 2px solid #00f0ff;
        }

        .logo {
            font-family: 'Orbitron', sans-serif;
            font-size: 2.5rem;
            font-weight: 900;
            color: #00f0ff;
            text-align: center;
            text-shadow: 0 0 15px #00f0ff, 0 0 30px #00cfff, 0 0 45px #00aaff;
            margin-bottom: 10px;
            letter-spacing: 3px;
            animation: neonGlow 1.5s ease-in-out infinite alternate;
        }

        @keyframes neonGlow {
            0% { text-shadow: 0 0 5px #00f0ff, 0 0 10px #00cfff, 0 0 15px #00aaff; color: #00e0ff; }
            50% { text-shadow: 0 0 15px #00f0ff, 0 0 30px #00cfff, 0 0 45px #00aaff; color: #00f0ff; }
            100% { text-shadow: 0 0 10px #00f0ff, 0 0 20px #00cfff, 0 0 30px #00aaff; color: #00e0ff; }
        }

        .tagline {
            font-family: 'Orbitron', sans-serif;
            font-size: 0.9rem;
            text-align: center;
            color: #a0d8f0;
            margin-bottom: 30px;
        }

        .form-control {
            background: rgba(255,255,255,0.05);
            border: none;
            border-radius: 10px;
            padding: 14px 12px;
            margin-bottom: 20px;
            color: #ccc;
            font-weight: 500;
            transition: all 0.3s ease-in-out;
            box-shadow: inset 0 1px 5px rgba(0,0,0,0.3);
        }

        .form-control:focus {
            background: rgba(255,255,255,0.12);
            box-shadow: 0 0 15px #00f0ff, inset 0 1px 5px rgba(0,0,0,0.3);
            border-color: #00f0ff;
            color: #fff;
        }

        .form-control::placeholder { color: #bbb; }
        .form-control:hover::placeholder { color: #fff; }

        .btn-primary {
            padding: 14px 0;
            font-weight: 700;
            font-size: 1.1rem;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
            transition: 0.3s;
            background: linear-gradient(45deg, #00f0ff, #00cfff);
            border: none;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 25px #00f0ff, 0 0 50px #00cfff;
        }

        a { color: #00cfff; text-decoration: none; transition: 0.3s; }
        a:hover { color: #00f0ff; text-decoration: underline; text-shadow: 0 0 5px #00f0ff; }

        .text-danger {
            color: #ff4c4c !important;
            font-weight: bold;
            display: flex;
            align-items: center;
            gap: 5px;
            animation: fadeIn 0.5s ease-in-out;
        }

        @keyframes fadeIn {
            0% { opacity: 0; }
            100% { opacity: 1; }
        }

        .password-wrapper { position: relative; }
        .toggle-password {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #00cfff;
            font-size: 1rem;
        }

        .form-check-label { color: #ccc; font-size: 0.9rem; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-card">
            <div class="logo">SmartTech</div>
            <div class="tagline">Smarter Access. Smarter Tech.</div>

            <div class="form-group mb-3">
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="Email"></asp:TextBox>
            </div>

            <div class="form-group mb-3 password-wrapper">
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Password"></asp:TextBox>
                <span class="toggle-password" onclick="togglePassword()">👁️</span>
            </div>

            <div class="form-check mb-3">
                <asp:CheckBox ID="chkRemember" runat="server" CssClass="form-check-input" />
                <label class="form-check-label" for="chkRemember">Remember Me</label>
            </div>

            <asp:Button ID="btnLogin" runat="server" CssClass="btn btn-primary w-100" Text="Login" OnClick="btnLogin_Click" />
            <div class="mt-2 text-center">
    <a href="ForgotPassword.aspx">Forgot Password?</a>
</div>

            <div class="mt-3 text-center">
                <a href="Register.aspx">Don't have an account? Register</a>
            </div>

            <!-- Admin Login Button -->
            <div class="mt-2 text-center">
                <a href="AdminLogin.aspx" class="btn btn-outline-info w-50">Admin Login</a>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="text-danger mt-3 d-block"></asp:Label>
        </div>
    </form>

    <script>
        function togglePassword() {
            var pw = document.getElementById('<%= txtPassword.ClientID %>');
            if (pw.type === 'password') { pw.type = 'text'; }
            else { pw.type = 'password'; }
        }
    </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
