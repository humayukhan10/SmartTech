using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Smart_Tech
{
    public partial class AdminDashboard : Page
    {
        // Use your exact connection string from Web.config
        SqlConnection con = new SqlConnection(
            @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\Smart.mdf;Integrated Security=True;Connect Timeout=30"
        );

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check Admin Login
            if (Session["AdminLoggedIn"] == null || !(bool)Session["AdminLoggedIn"])
            {
                Response.Redirect("AdminLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadDashboardStats();
            }
        }

        private void LoadDashboardStats()
        {
            try
            {
                con.Open();

                // Total Products
                SqlCommand cmd1 = new SqlCommand("SELECT COUNT(*) FROM Products", con);
                lblTotalProducts.Text = cmd1.ExecuteScalar().ToString();

                // Total Orders
                SqlCommand cmd2 = new SqlCommand("SELECT COUNT(*) FROM Orders", con);
                lblTotalOrders.Text = cmd2.ExecuteScalar().ToString();

                // Total Users
                SqlCommand cmd3 = new SqlCommand("SELECT COUNT(*) FROM Users", con);
                lblTotalUsers.Text = cmd3.ExecuteScalar().ToString();

                // Total Revenue
                SqlCommand cmd4 = new SqlCommand("SELECT ISNULL(SUM(TotalAmount), 0) FROM Orders", con);
                lblRevenue.Text = "₹" + cmd4.ExecuteScalar().ToString();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
            finally
            {
                con.Close();
            }
        }
    }
}
