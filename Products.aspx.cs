using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Smart_Tech
{
    public partial class Products : System.Web.UI.Page
    {
        private string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProducts();
            }
        }

        private void LoadProducts(string searchTerm = "")
        {
            DataTable dt = new DataTable();
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT ProductID, ProductName, Price, Description, ImageUrl FROM Products";
                if (!string.IsNullOrEmpty(searchTerm))
                {
                    query += " WHERE ProductName LIKE @Search OR Description LIKE @Search";
                }

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                if (!string.IsNullOrEmpty(searchTerm))
                {
                    da.SelectCommand.Parameters.AddWithValue("@Search", "%" + searchTerm + "%");
                }

                da.Fill(dt);
            }

            rptProducts.DataSource = dt;
            rptProducts.DataBind();

            divMessage.Style["display"] = (dt.Rows.Count == 0) ? "block" : "none";
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadProducts(txtSearch.Text.Trim());
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadProducts(txtSearch.Text.Trim());
        }

        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadProducts();
        }

        protected void rptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName != "AddToCart") return;

            int productId = Convert.ToInt32(e.CommandArgument);

            if (Session["UserID"] != null)
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    string checkQuery = "SELECT COUNT(*) FROM Cart WHERE UserId=@UserId AND ProductId=@ProductId";
                    SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                    checkCmd.Parameters.AddWithValue("@UserId", userId);
                    checkCmd.Parameters.AddWithValue("@ProductId", productId);
                    int exists = (int)checkCmd.ExecuteScalar();

                    if (exists > 0)
                    {
                        string updateQuery = "UPDATE Cart SET Quantity = Quantity + 1 WHERE UserId=@UserId AND ProductId=@ProductId";
                        SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                        updateCmd.Parameters.AddWithValue("@UserId", userId);
                        updateCmd.Parameters.AddWithValue("@ProductId", productId);
                        updateCmd.ExecuteNonQuery();
                    }
                    else
                    {
                        string insertQuery = @"INSERT INTO Cart (UserId, ProductId, ProductName, Price, Quantity)
                                               SELECT @UserId, ProductID, ProductName, Price, 1
                                               FROM Products WHERE ProductID=@ProductId";
                        SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                        insertCmd.Parameters.AddWithValue("@UserId", userId);
                        insertCmd.Parameters.AddWithValue("@ProductId", productId);
                        insertCmd.ExecuteNonQuery();
                    }
                }
            }
            else
            {
                DataTable dt = Session["GuestCart"] as DataTable ?? new DataTable();
                if (dt.Columns.Count == 0)
                {
                    dt.Columns.Add("ProductId", typeof(int));
                    dt.Columns.Add("ProductName", typeof(string));
                    dt.Columns.Add("Price", typeof(decimal));
                    dt.Columns.Add("Quantity", typeof(int));
                    dt.Columns.Add("TotalPrice", typeof(decimal));
                    dt.PrimaryKey = new DataColumn[] { dt.Columns["ProductId"] };
                }

                DataRow row = dt.Rows.Find(productId);
                if (row != null)
                {
                    row["Quantity"] = Convert.ToInt32(row["Quantity"]) + 1;
                    row["TotalPrice"] = Convert.ToDecimal(row["Price"]) * Convert.ToInt32(row["Quantity"]);
                }
                else
                {
                    using (SqlConnection con = new SqlConnection(connStr))
                    {
                        con.Open();
                        SqlCommand cmd = new SqlCommand("SELECT ProductName, Price FROM Products WHERE ProductID=@ProductId", con);
                        cmd.Parameters.AddWithValue("@ProductId", productId);
                        SqlDataReader dr = cmd.ExecuteReader();
                        if (dr.Read())
                        {
                            DataRow newRow = dt.NewRow();
                            newRow["ProductId"] = productId;
                            newRow["ProductName"] = dr["ProductName"];
                            newRow["Price"] = dr["Price"];
                            newRow["Quantity"] = 1;
                            newRow["TotalPrice"] = dr["Price"];
                            dt.Rows.Add(newRow);
                        }
                        dr.Close();
                    }
                }
                Session["GuestCart"] = dt;
            }

            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Product added to cart!');", true);
        }
    }
}
