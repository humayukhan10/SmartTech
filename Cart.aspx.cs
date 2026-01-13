using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Services;
using System.Web.UI;

namespace Smart_Tech
{
    public partial class Cart : Page
    {
        private static string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadCart();
        }

        private void LoadCart()
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);
            DataTable dt = new DataTable();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT CartId, ProductId, ProductName, Price, Quantity, 
                                 Quantity * Price AS TotalPrice,
                                 (SELECT ImageUrl FROM Products WHERE ProductID = Cart.ProductId) AS ImageUrl
                                 FROM Cart WHERE UserId = @UserId";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                da.SelectCommand.Parameters.AddWithValue("@UserId", userId);
                da.Fill(dt);
            }

            gvCart.DataSource = dt;
            gvCart.DataBind();

            UpdateGrandTotal(dt);
        }

        private void UpdateGrandTotal(DataTable dt)
        {
            decimal total = 0;
            foreach (DataRow row in dt.Rows)
                total += Convert.ToDecimal(row["TotalPrice"]);
            Session["TotalAmount"] = total;
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            Response.Redirect("Checkout.aspx");
        }

        // ✅ WebMethod to update quantity
        [WebMethod]
        public static string UpdateCartQty(int cartId, int qty)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "UPDATE Cart SET Quantity = @Qty WHERE CartId = @CartId";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Qty", qty);
                        cmd.Parameters.AddWithValue("@CartId", cartId);
                        con.Open();
                        int rows = cmd.ExecuteNonQuery();
                        con.Close();
                        return rows > 0 ? "Quantity updated" : "Not found";
                    }
                }
            }
            catch (Exception ex)
            {
                return "Error: " + ex.Message;
            }
        }

        // ✅ WebMethod to remove an item
        [WebMethod]
        public static string RemoveCartItem(int cartId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "DELETE FROM Cart WHERE CartId = @CartId";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@CartId", cartId);
                        con.Open();
                        int rows = cmd.ExecuteNonQuery();
                        con.Close();
                        return rows > 0 ? "Item removed" : "Not found";
                    }
                }
            }
            catch (Exception ex)
            {
                return "Error: " + ex.Message;
            }
        }
    }
}
