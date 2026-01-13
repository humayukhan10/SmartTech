<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="VerifyOtp.aspx.cs" Inherits="Smart_Tech.VerifyOtp" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SmartTech - Verify OTP</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" />
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-md-4">
                    <div class="card shadow-lg border-0">
                        <div class="card-body p-4">
                            <h3 class="text-center mb-4">Verify OTP</h3>

                            <div class="form-group mb-3">
                                <asp:Label runat="server" Text="Enter OTP"></asp:Label>
                                <asp:TextBox ID="txtOtp" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                            </div>

                            <asp:Button ID="btnVerify" runat="server" CssClass="btn btn-primary w-100" Text="Verify" OnClick="btnVerify_Click" />

                            <asp:Label ID="lblMessage" runat="server" CssClass="text-danger mt-3 d-block"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>

