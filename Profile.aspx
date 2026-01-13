<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Smart_Tech.Profile" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Profile - SmartTech</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server" class="container mt-4">
        <h2>My Profile</h2>
        <hr />

        <div class="row">
            <!-- User Info -->
            <div class="col-md-4">
                <div class="card shadow-sm p-3">
                    <img src="images/profile.png" class="card-img-top rounded-circle w-50 mx-auto" alt="Profile" />

                    <!-- Labels -->
                    <asp:Label ID="lblUserName" runat="server" CssClass="text-center d-block mt-3" Text="John Doe"></asp:Label>
                    <asp:Label ID="lblEmail" runat="server" CssClass="text-center d-block" Text="johndoe@gmail.com"></asp:Label>

                    <!-- TextBoxes (Hidden initially) -->
                    <asp:TextBox ID="txtUserName" runat="server" CssClass="form-control mb-2" Visible="false"></asp:TextBox>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control mb-2" Visible="false"></asp:TextBox>

                    <!-- Edit/Save Button -->
                    <asp:Button ID="btnEditProfile" runat="server" Text="Edit Profile" CssClass="btn btn-primary w-100" OnClick="btnEditProfile_Click" />
                </div>
            </div>

            <!-- Account Settings and Order History -->
            <div class="col-md-8">
                <!-- Your account settings & order history UI -->
            </div>
        </div>
    </form>
</body>
</html>
