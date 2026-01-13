using System;
using System.Web;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Script.Serialization;

namespace Smart_Tech
{
    /// <summary>
    /// Summary description for GetProductDetails
    /// </summary>
    public class GetProductDetails : IHttpHandler
    {

        public void ProcessRequest(HttpContext context)
        {
            context.Response.ContentType = "application/json";

            try
            {
                // Get product ID from query string
                int productId = 0;
                if (!int.TryParse(context.Request.QueryString["id"], out productId))
                {
                    context.Response.Write("{\"error\":\"Invalid Product ID\"}");
                    return;
                }

                // Get connection string
                string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();
                    string query = "SELECT ProductID, ProductName, Price, Description, ImageUrl FROM Products WHERE ProductID=@ID";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", productId);

                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        var product = new
                        {
                            ProductID = dr["ProductID"],
                            ProductName = dr["ProductName"].ToString(),
                            Price = dr["Price"],
                            Description = dr["Description"].ToString(),
                            ImageUrl = dr["ImageUrl"].ToString()
                        };

                        // Serialize to JSON
                        string json = new JavaScriptSerializer().Serialize(product);
                        context.Response.Write(json);
                    }
                    else
                    {
                        context.Response.Write("{\"error\":\"Product not found\"}");
                    }
                    dr.Close();
                }
            }
            catch (Exception ex)
            {
                context.Response.Write("{\"error\":\"" + ex.Message + "\"}");
            }
        }

        public bool IsReusable
        {
            get
            {
                return false;
            }
        }
    }
}
