using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Smart_Tech
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;

        // Temporary UserID until login system is implemented
        private int UserId => Convert.ToInt32(Session["UserId"] ?? 7);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadCartCount();

            // Prevent browser back after logout
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.MinValue);
        }

        // Load/update cart count dynamically
        public void LoadCartCount()
        {
            int cartCount = 0;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT SUM(Quantity) FROM Cart WHERE UserId=@UserId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", UserId);
                    con.Open();
                    object result = cmd.ExecuteScalar();
                    con.Close();

                    if (result != DBNull.Value && result != null)
                        cartCount = Convert.ToInt32(result);
                }
            }

            Label lblCartCount = FindControl("lblCartCount") as Label;
            if (lblCartCount != null)
                lblCartCount.Text = cartCount.ToString();
        }

        // Logout logic
        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Cookies.Clear();

            // Prevent back button caching
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.MinValue);

            Response.Redirect("Login.aspx", true);
        }

        // Shared method to add product to cart from any page
        public void AddProductToCart(int userId, int productId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                string checkQuery = "SELECT COUNT(*) FROM Cart WHERE UserId=@UserId AND ProductId=@ProductId";
                using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                {
                    checkCmd.Parameters.AddWithValue("@UserId", userId);
                    checkCmd.Parameters.AddWithValue("@ProductId", productId);
                    int exists = (int)checkCmd.ExecuteScalar();

                    if (exists > 0)
                    {
                        string updateQuery = "UPDATE Cart SET Quantity = Quantity + 1 WHERE UserId=@UserId AND ProductId=@ProductId";
                        using (SqlCommand updateCmd = new SqlCommand(updateQuery, con))
                        {
                            updateCmd.Parameters.AddWithValue("@UserId", userId);
                            updateCmd.Parameters.AddWithValue("@ProductId", productId);
                            updateCmd.ExecuteNonQuery();
                        }
                    }
                    else
                    {
                        string insertQuery = @"
                            INSERT INTO Cart (UserId, ProductId, ProductName, Price, Quantity)
                            SELECT @UserId, ProductID, ProductName, Price, 1
                            FROM Products WHERE ProductID=@ProductId";

                        using (SqlCommand insertCmd = new SqlCommand(insertQuery, con))
                        {
                            insertCmd.Parameters.AddWithValue("@UserId", userId);
                            insertCmd.Parameters.AddWithValue("@ProductId", productId);
                            insertCmd.ExecuteNonQuery();
                        }
                    }
                }
                con.Close();
            }

            LoadCartCount();
        }
    }
}
