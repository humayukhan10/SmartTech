using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
using System.Web.Script.Serialization;

public class ProductSearchHandler : IHttpHandler
{
    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json";

        string term = context.Request.QueryString["term"] ?? "";

        List<ProductSuggestion> suggestions = new List<ProductSuggestion>();

        if (!string.IsNullOrEmpty(term))
        {
            string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT TOP 10 ProductID, ProductName FROM Products WHERE ProductName LIKE @Search";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Search", "%" + term + "%");
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    while (dr.Read())
                    {
                        suggestions.Add(new ProductSuggestion
                        {
                            ProductID = Convert.ToInt32(dr["ProductID"]),
                            ProductName = dr["ProductName"].ToString()
                        });
                    }
                }
            }
        }

        JavaScriptSerializer js = new JavaScriptSerializer();
        context.Response.Write(js.Serialize(suggestions));
    }

    public bool IsReusable
    {
        get { return false; }
    }

    // Helper class
    public class ProductSuggestion
    {
        public int ProductID { get; set; }
        public string ProductName { get; set; }
    }
}
