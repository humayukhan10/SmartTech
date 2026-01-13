<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageProducts.aspx.cs"
    Inherits="Smart_Tech.ManageProducts" MasterPageFile="~/Admin.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

    <div class="container mt-4">
        <h2 class="text-center mb-4 fw-bold text-primary">Manage Products</h2>

        <div class="row g-4">
            <!-- Left Column: Product Form -->
            <div class="col-md-5">
                <div class="card shadow-lg border-0">
                    <div class="card-header bg-primary text-white fw-semibold">Add / Edit Product</div>
                    <div class="card-body">
                        <div class="mb-3">
                            <asp:TextBox ID="txtProductName" runat="server" CssClass="form-control" Placeholder="Product Name"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" Placeholder="Price"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" Placeholder="Quantity"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" Placeholder="Description"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" onchange="previewImage(event)" />
                        </div>

                        <div class="d-flex justify-content-between">
                            <asp:Button ID="btnSave" runat="server" CssClass="btn btn-success px-4" Text="Save" OnClick="btnSave_Click" />
                            <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-secondary px-4" Text="Cancel" OnClick="btnCancel_Click" CausesValidation="false" />
                        </div>

                        <asp:Label ID="lblMessage" runat="server" CssClass="mt-3 d-block fw-bold text-success text-center"></asp:Label>
                    </div>
                </div>
            </div>

            <!-- Right Column: Live Preview -->
            <div class="col-md-7">
                <div class="card shadow-lg border-0">
                    <div class="card-header bg-info text-white fw-semibold">Live Product Preview</div>
                    <div class="card-body text-center">
                        <img id="previewImg" src="https://via.placeholder.com/200x200?text=No+Image"
                             alt="Preview" class="img-fluid rounded mb-3 border" style="max-height: 200px;" />
                        <h5 id="previewName" class="fw-bold text-dark">Product Name</h5>
                        <p class="text-muted mb-1" id="previewPrice">Price: ₹0</p>
                        <p class="text-muted mb-1" id="previewQuantity">Quantity: 0</p>
                        <p class="text-muted" id="previewDesc">Product Description...</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Product Table -->
        <div class="mt-5">
            <h4 class="fw-semibold text-center text-primary mb-3">All Products</h4>
            <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="False"
                CssClass="table table-bordered table-hover text-center align-middle shadow-sm"
                DataKeyNames="ProductID"
                OnRowEditing="gvProducts_RowEditing"
                OnRowUpdating="gvProducts_RowUpdating"
                OnRowCancelingEdit="gvProducts_RowCancelingEdit"
                OnRowDeleting="gvProducts_RowDeleting">

                <Columns>
                    <asp:BoundField DataField="ProductID" HeaderText="ID" ReadOnly="True" />
                    <asp:BoundField DataField="ProductName" HeaderText="Product Name" />
                    <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                    <asp:BoundField DataField="Description" HeaderText="Description" />

                    <asp:TemplateField HeaderText="Image">
                        <ItemTemplate>
                            <asp:Image ID="imgProduct" runat="server" ImageUrl='<%# Eval("ImageUrl") %>' Width="80" Height="80" CssClass="rounded" />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:Image ID="imgEdit" runat="server" ImageUrl='<%# Eval("ImageUrl") %>' Width="80" Height="80" CssClass="rounded mb-2" />
                            <asp:FileUpload ID="fuEditImage" runat="server" CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>

                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <!-- JavaScript for Live Preview -->
    <script>
        function previewImage(event) {
            const reader = new FileReader();
            reader.onload = function () {
                document.getElementById('previewImg').src = reader.result;
            };
            reader.readAsDataURL(event.target.files[0]);
        }

        function resetPreview() {
            document.getElementById('previewImg').src = "https://via.placeholder.com/200x200?text=No+Image";
            document.getElementById('previewName').textContent = "Product Name";
            document.getElementById('previewPrice').textContent = "Price: ₹0";
            document.getElementById('previewQuantity').textContent = "Quantity: 0";
            document.getElementById('previewDesc').textContent = "Product Description...";
        }

        document.addEventListener('input', function () {
            document.getElementById('previewName').textContent = document.getElementById('<%= txtProductName.ClientID %>').value || "Product Name";
            document.getElementById('previewPrice').textContent = "Price: ₹" + (document.getElementById('<%= txtPrice.ClientID %>').value || "0");
            document.getElementById('previewQuantity').textContent = "Quantity: " + (document.getElementById('<%= txtQuantity.ClientID %>').value || "0");
            document.getElementById('previewDesc').textContent = document.getElementById('<%= txtDescription.ClientID %>').value || "Product Description...";
        });
    </script>
</asp:Content>
