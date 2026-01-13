<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="Smart_Tech.AdminLogin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Login - SmartTech</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700&display=swap" rel="stylesheet">
    <style>
        body { height:100vh; display:flex; justify-content:center; align-items:center; background:linear-gradient(135deg,#0b0f34,#1a1f2d); font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif; }
        .login-card { background:rgba(0,0,0,0.95); padding:50px; border-radius:20px; width:400px; box-shadow:0 0 40px #00f0ff80,0 0 80px #00cfff40; text-align:center; border:2px solid #00f0ff; }
        .logo { font-family:'Orbitron',sans-serif; font-size:2rem; color:#00f0ff; margin-bottom:15px; }
        .form-control { margin-bottom:15px; border-radius:10px; padding:10px; background:rgba(255,255,255,0.05); border:none; color:#fff; }
        .btn-primary { width:100%; padding:10px; border-radius:10px; background:linear-gradient(45deg,#00f0ff,#00cfff); border:none; font-weight:bold; }
        .btn-primary:hover { background:linear-gradient(45deg,#00cfff,#00f0ff); }
        a { color:#00cfff; text-decoration:none; display:block; margin-top:10px; }
        a:hover { color:#00f0ff; }
        .text-danger { color:#ff4c4c; margin-top:10px; }
        .password-wrapper { position:relative; }
        .toggle-password { position:absolute; right:12px; top:50%; transform:translateY(-50%); cursor:pointer; color:#00cfff; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-card">
            <div class="logo">Admin Login</div>

            <div class="form-group password-wrapper">
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="Admin Email"></asp:TextBox>
            </div>

            <div class="form-group password-wrapper">
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Password"></asp:TextBox>
                <span class="toggle-password" onclick="togglePassword()">👁️</span>
            </div>

            <asp:Button ID="btnLogin" runat="server" CssClass="btn btn-primary" Text="Login" OnClick="btnLogin_Click" />

            <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>

            <!-- Link to normal user login -->
            <a href="Login.aspx">Login as User</a>
        </div>
    </form>

    <script>
        function togglePassword() {
            var pw = document.getElementById('<%= txtPassword.ClientID %>');
            pw.type = pw.type === 'password' ? 'text' : 'password';
        }
    </script>
</body>
</html>
