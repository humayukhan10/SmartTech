using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;

namespace Smart_Tech
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDailySales(); // Default chart
            }
        }

        // DROPDOWN CHANGE
        protected void ddlReportType_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlReportType.SelectedValue == "Daily")
                LoadDailySales();
            else if (ddlReportType.SelectedValue == "Monthly")
                LoadMonthlySales();
            else
                LoadYearlySales();
        }

        // ================= DAILY =================
        private void LoadDailySales()
        {
            string query = @"
                SELECT CONVERT(date, OrderDate),
                       SUM(TotalAmount)
                FROM Orders
                WHERE IsCompleted = 1
                GROUP BY CONVERT(date, OrderDate)
                ORDER BY CONVERT(date, OrderDate)";

            DrawChart(query, "Daily Sales", "bar");
        }

        // ================= MONTHLY =================
        private void LoadMonthlySales()
        {
            string query = @"
                SELECT DATENAME(month, OrderDate) + ' ' + CAST(YEAR(OrderDate) AS varchar),
                       SUM(TotalAmount)
                FROM Orders
                WHERE IsCompleted = 1
                GROUP BY YEAR(OrderDate), MONTH(OrderDate), DATENAME(month, OrderDate)
                ORDER BY YEAR(OrderDate), MONTH(OrderDate)";

            DrawChart(query, "Monthly Sales", "line");
        }

        // ================= YEARLY =================
        private void LoadYearlySales()
        {
            string query = @"
                SELECT CAST(YEAR(OrderDate) AS varchar),
                       SUM(TotalAmount)
                FROM Orders
                WHERE IsCompleted = 1
                GROUP BY YEAR(OrderDate)
                ORDER BY YEAR(OrderDate)";

            DrawChart(query, "Yearly Sales", "bar");
        }

        // ================= DRAW CHART =================
        private void DrawChart(string query, string title, string chartType)
        {
            List<string> labels = new List<string>();
            List<decimal> values = new List<decimal>();

            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    labels.Add(dr[0].ToString());
                    values.Add(Convert.ToDecimal(dr[1]));
                }
            }

            string lbl = string.Join(",", labels.Select(x => $"'{x}'"));
            string val = string.Join(",", values);

            string script = $@"
                var ctx = document.getElementById('salesChart').getContext('2d');
                if (window.salesChartObj) window.salesChartObj.destroy();
                window.salesChartObj = new Chart(ctx, {{
                    type: '{chartType}',
                    data: {{
                        labels: [{lbl}],
                        datasets: [{{
                            label: '{title}',
                            data: [{val}]
                        }}]
                    }}
                }});";

            ClientScript.RegisterStartupScript(this.GetType(), "chart", script, true);
        }
    }
}
