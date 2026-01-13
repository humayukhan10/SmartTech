using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Smart_Tech
{
    public partial class ProductDetails : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;
        private int UserId => Convert.ToInt32(Session["UserId"] ?? 7); // Default user

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string productIdStr = Request.QueryString["id"];
                if (int.TryParse(productIdStr, out int productId))
                {
                    LoadProductDetails(productId);
                }
            }
        }

        private void LoadProductDetails(int productId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT ProductID, ProductName, Price, Description, ImageUrl FROM Products WHERE ProductID=@id";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@id", productId);
                    con.Open();
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            lblProductName.Text = dr["ProductName"].ToString();
                            lblPrice.Text = Convert.ToDecimal(dr["Price"]).ToString("0.00");
                            lblDescription.Text = dr["Description"].ToString();
                            imgProduct.ImageUrl = dr["ImageUrl"].ToString();
                        }
                    }
                }
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            string productIdStr = Request.QueryString["id"];
            if (!int.TryParse(productIdStr, out int productId))
                return;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                // Check if product already exists
                string checkQuery = "SELECT COUNT(*) FROM Cart WHERE UserId=@UserId AND ProductId=@ProductId";
                using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                {
                    checkCmd.Parameters.AddWithValue("@UserId", UserId);
                    checkCmd.Parameters.AddWithValue("@ProductId", productId);

                    int exists = (int)checkCmd.ExecuteScalar();
                    if (exists > 0)
                    {
                        // Update existing quantity
                        string updateQuery = "UPDATE Cart SET Quantity = Quantity + 1 WHERE UserId=@UserId AND ProductId=@ProductId";
                        using (SqlCommand updateCmd = new SqlCommand(updateQuery, con))
                        {
                            updateCmd.Parameters.AddWithValue("@UserId", UserId);
                            updateCmd.Parameters.AddWithValue("@ProductId", productId);
                            updateCmd.ExecuteNonQuery();
                        }
                    }
                    else
                    {
                        // Insert new record
                        string insertQuery = @"
                            INSERT INTO Cart (UserId, ProductId, ProductName, Price, Quantity)
                            SELECT @UserId, ProductID, ProductName, Price, 1
                            FROM Products WHERE ProductID=@ProductId";
                        using (SqlCommand insertCmd = new SqlCommand(insertQuery, con))
                        {
                            insertCmd.Parameters.AddWithValue("@UserId", UserId);
                            insertCmd.Parameters.AddWithValue("@ProductId", productId);
                            insertCmd.ExecuteNonQuery();
                        }
                    }
                }
            }

            // Alert + refresh master cart count
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Product added to cart!');", true);
            UpdateCartCount();
        }

        private void UpdateCartCount()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT SUM(Quantity) FROM Cart WHERE UserId=@UserId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", UserId);
                    con.Open();
                    object result = cmd.ExecuteScalar();

                    Label lblCartCount = Master.FindControl("lblCartCount") as Label;
                    if (lblCartCount != null)
                        lblCartCount.Text = (result != DBNull.Value) ? result.ToString() : "0";
                }
            }
        }
    }
}
