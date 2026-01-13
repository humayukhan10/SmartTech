using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Smart_Tech
{
    public partial class Dashboard : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;
        private int UserId => Convert.ToInt32(Session["UserId"] ?? 7);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadDashboard();
        }

        private void LoadDashboard()
        {
            DataTable dt = new DataTable();
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT ProductID, ProductName, Price, Description, ImageUrl FROM Products";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    da.Fill(dt);
                }
            }

            rptProducts.DataSource = dt;
            rptProducts.DataBind();
        }

        protected void rptProducts_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                int productId = Convert.ToInt32(e.CommandArgument);
                ((Site1)Master).AddProductToCart(UserId, productId);

                // Optional alert
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Product added to cart!');", true);
            }
        }
    }
}
