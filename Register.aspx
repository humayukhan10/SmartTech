<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Smart_Tech.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SmartTech - Register</title>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700&family=Poppins:wght@400;500&display=swap" rel="stylesheet">

    <style>
        /* --- Body & Background --- */
        body {
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
            background: linear-gradient(135deg, #0b0f34, #000);
            position: relative;
            overflow: hidden;
        }

        /* --- Card --- */
        .register-card {
            background: rgba(0,0,0,0.9);
            border-radius: 20px;
            padding: 50px 35px;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 0 25px rgba(0,255,255,0.3);
            border: 2px solid #00f0ff;
            position: relative;
            z-index: 1;
        }

        /* --- Logo --- */
        .logo {
            font-family: 'Orbitron', sans-serif;
            font-size: 2.5rem;
            font-weight: 900;
            color: #00f0ff;
            text-align: center;
            letter-spacing: 3px;
            text-shadow: 0 0 10px #00f0ff, 0 0 20px #00cfff, 0 0 30px #00aaff;
            margin-bottom: 10px;
            animation: neonGlow 1.5s ease-in-out infinite alternate;
        }

        @keyframes neonGlow {
            0% { text-shadow: 0 0 5px #00f0ff, 0 0 10px #00cfff, 0 0 15px #00aaff; color: #00e0ff; }
            50% { text-shadow: 0 0 15px #00f0ff, 0 0 30px #00cfff, 0 0 45px #00aaff; color: #00f0ff; }
            100% { text-shadow: 0 0 10px #00f0ff, 0 0 20px #00cfff, 0 0 30px #00aaff; color: #00e0ff; }
        }

        /* --- Tagline --- */
        .tagline {
            font-size: 0.9rem;
            color: #a0d8f0;
            text-align: center;
            margin-bottom: 30px;
            opacity: 0;
            animation: fadeIn 2s forwards;
        }

        @keyframes fadeIn {
            to { opacity: 1; }
        }

        /* --- Input Fields (WHITE TEXTBOXES) --- */
        .input-group {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }

        .input-group span {
            width: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #00cfff;
            font-size: 1.3rem;
        }

        .input-group input {
            flex: 1;
            background: #ffffff !important;
            border: 2px solid #00cfff;
            border-radius: 10px;
            color: #000 !important;
            padding: 12px;
            font-size: 1rem;
            font-weight: 500;
            transition: all 0.3s ease-in-out;
            font-family: 'Poppins', sans-serif;
        }

        .input-group input::placeholder {
            color: #555;
        }

        .input-group input:focus {
            outline: none;
            box-shadow: 0 0 15px #00f0ff;
            border-color: #00f0ff;
            background: #ffffff !important;
            color: #000 !important;
        }

        /* Password Strength Bar */
        .strength-bar {
            height: 6px;
            border-radius: 5px;
            background: rgba(255,255,255,0.2);
            margin-top: -15px;
            margin-bottom: 15px;
            overflow: hidden;
        }

        .strength-fill {
            height: 100%;
            width: 0%;
            background: #ff4c4c;
            transition: width 0.3s, background 0.3s;
        }

        /* --- Show Password --- */
        .show-password {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
            color: #a0d8f0;
            font-size: 0.9rem;
        }
        .show-password input {
            margin-right: 8px;
        }

        /* --- Register Button --- */
        .btn-success {
            padding: 12px 0;
            font-weight: 700;
            font-size: 1.1rem;
            border-radius: 12px;
            background: linear-gradient(45deg, #00cfff, #00f0ff);
            border: none;
            width: 100%;
            box-shadow: 0 5px 15px rgba(0,255,255,0.3);
            transition: 0.3s;
        }
        .btn-success:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 25px #00f0ff, 0 0 50px #00cfff;
        }

        /* --- Error Message --- */
        .text-danger {
            color: #ff4c4c !important;
            font-weight: bold;
            display: flex;
            align-items: center;
            margin-top: 10px;
        }

        /* --- Link --- */
        .text-center a {
            color: #00cfff;
            text-decoration: none;
            font-weight: 500;
        }
        .text-center a:hover {
            color: #00f0ff;
            text-shadow: 0 0 5px #00f0ff;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="register-card">
            <div class="logo">SmartTech</div>
            <div class="tagline">Smarter Access. Smarter Tech.</div>

            <div class="input-group">
                <span>👤</span>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" Placeholder="Username" required="true"></asp:TextBox>
            </div>

            <div class="input-group">
                <span>📧</span>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" Placeholder="Email" required="true"></asp:TextBox>
            </div>

            <div class="input-group">
                <span>🔒</span>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Password" required="true" onkeyup="checkStrength(this.value)"></asp:TextBox>
            </div>

            <div class="strength-bar">
                <div id="strengthFill" class="strength-fill"></div>
            </div>

            <div class="show-password">
                <input type="checkbox" id="togglePassword" onclick="showPassword()">
                <label for="togglePassword">Show Password</label>
            </div>

            <asp:Button ID="btnRegister" runat="server" CssClass="btn btn-success" Text="Register" OnClick="btnRegister_Click" />

            <div class="text-center mt-3">
                <a href="Login.aspx">Already have an account? Login</a>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>
        </div>
    </form>

    <script>
        function checkStrength(password) {
            var strengthBar = document.getElementById("strengthFill");
            var strength = 0;
            if (password.length >= 6) strength += 1;
            if (/[A-Z]/.test(password)) strength += 1;
            if (/[0-9]/.test(password)) strength += 1;
            if (/[^A-Za-z0-9]/.test(password)) strength += 1;

            switch (strength) {
                case 0: strengthBar.style.width = "0%"; break;
                case 1: strengthBar.style.width = "25%"; strengthBar.style.background = "#ff4c4c"; break;
                case 2: strengthBar.style.width = "50%"; strengthBar.style.background = "#ffb84c"; break;
                case 3: strengthBar.style.width = "75%"; strengthBar.style.background = "#d0ff4c"; break;
                case 4: strengthBar.style.width = "100%"; strengthBar.style.background = "#4cff4c"; break;
            }
        }

        function showPassword() {
            var pwd = document.getElementById('<%= txtPassword.ClientID %>');
            pwd.type = pwd.type === "password" ? "text" : "password";
        }
    </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
