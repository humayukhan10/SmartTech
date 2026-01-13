using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;
using System.Web.UI.WebControls;
using System.Web.UI;

namespace Smart_Tech
{
    public partial class ManageProducts : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminLoggedIn"] == null || !(bool)Session["AdminLoggedIn"])
                Response.Redirect("AdminLogin.aspx");

            if (!IsPostBack)
                LoadProducts();
        }

        private void LoadProducts()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Products";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvProducts.DataSource = dt;
                gvProducts.DataBind();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string productName = txtProductName.Text.Trim();
            decimal price = decimal.TryParse(txtPrice.Text.Trim(), out decimal p) ? p : 0;
            int quantity = int.TryParse(txtQuantity.Text.Trim(), out int q) ? q : 0;
            string desc = txtDescription.Text.Trim();
            string imgPath = "";

            if (fuImage.HasFile)
            {
                string filename = Path.GetFileName(fuImage.PostedFile.FileName);
                imgPath = "Images/" + filename;
                fuImage.SaveAs(Server.MapPath(imgPath));
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "INSERT INTO Products (ProductName, Price, Quantity, Description, ImageUrl) " +
                               "VALUES (@ProductName, @Price, @Quantity, @Description, @ImageUrl)";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ProductName", productName);
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.Parameters.AddWithValue("@Quantity", quantity);
                cmd.Parameters.AddWithValue("@Description", desc);
                cmd.Parameters.AddWithValue("@ImageUrl", imgPath);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMessage.Text = "✅ Product added successfully!";
            ClearForm();
            LoadProducts();
        }

        private void ClearForm()
        {
            txtProductName.Text = "";
            txtPrice.Text = "";
            txtQuantity.Text = "";
            txtDescription.Text = "";
            lblMessage.Text = "";
        }

        protected void gvProducts_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvProducts.EditIndex = e.NewEditIndex;
            LoadProducts();
        }

        protected void gvProducts_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvProducts.EditIndex = -1;
            LoadProducts();
        }

        protected void gvProducts_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = gvProducts.Rows[e.RowIndex];
            int id = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);
            string productName = ((TextBox)row.Cells[1].Controls[0]).Text.Trim();
            decimal price = decimal.Parse(((TextBox)row.Cells[2].Controls[0]).Text.Trim());
            int quantity = int.Parse(((TextBox)row.Cells[3].Controls[0]).Text.Trim());
            string desc = ((TextBox)row.Cells[4].Controls[0]).Text.Trim();
            string imgPath = ((Image)row.FindControl("imgEdit")).ImageUrl;

            FileUpload fuEditImage = (FileUpload)row.FindControl("fuEditImage");
            if (fuEditImage != null && fuEditImage.HasFile)
            {
                string filename = Path.GetFileName(fuEditImage.PostedFile.FileName);
                imgPath = "Images/" + filename;
                fuEditImage.SaveAs(Server.MapPath(imgPath));
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "UPDATE Products SET ProductName=@ProductName, Price=@Price, Quantity=@Quantity, Description=@Description, ImageUrl=@ImageUrl WHERE ProductID=@ID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ProductName", productName);
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.Parameters.AddWithValue("@Quantity", quantity);
                cmd.Parameters.AddWithValue("@Description", desc);
                cmd.Parameters.AddWithValue("@ImageUrl", imgPath);
                cmd.Parameters.AddWithValue("@ID", id);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            gvProducts.EditIndex = -1;
            LoadProducts();
        }

        protected void gvProducts_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "DELETE FROM Products WHERE ProductID=@ID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ID", id);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            LoadProducts();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            // Reset live preview after cancel
            ScriptManager.RegisterStartupScript(this, GetType(), "ResetPreview", "resetPreview();", true);
        }
    }
}
