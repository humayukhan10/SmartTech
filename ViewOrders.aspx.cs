using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Smart_Tech
{
    public partial class ViewOrders : System.Web.UI.Page
    {
        private readonly string conn = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadOrders();
        }

        private void LoadOrders(string fromDate = "", string toDate = "")
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conn))
                {
                    string query = @"
                        SELECT OrderID, OrderDate, TotalAmount, 
                               IsConfirmed, ISNULL(IsCompleted, 0) AS IsCompleted
                        FROM Orders WHERE 1=1";

                    // If filter dates are provided, filter by range
                    if (!string.IsNullOrEmpty(fromDate) && !string.IsNullOrEmpty(toDate))
                        query += " AND CONVERT(date, OrderDate) BETWEEN @FromDate AND @ToDate";

                    query += " ORDER BY OrderID DESC";

                    SqlCommand cmd = new SqlCommand(query, con);

                    if (!string.IsNullOrEmpty(fromDate) && !string.IsNullOrEmpty(toDate))
                    {
                        cmd.Parameters.AddWithValue("@FromDate", fromDate);
                        cmd.Parameters.AddWithValue("@ToDate", toDate);
                    }

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvOrders.DataSource = dt;
                    gvOrders.DataBind();

                    lblMessage.Text = dt.Rows.Count > 0 ? "" : "No orders found for the selected date range.";
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error loading orders: " + ex.Message;
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            string fromDate = txtFromDate.Text;
            string toDate = txtToDate.Text;

            if (string.IsNullOrEmpty(fromDate) || string.IsNullOrEmpty(toDate))
            {
                lblMessage.Text = "⚠️ Please select both From and To dates.";
                return;
            }

            LoadOrders(fromDate, toDate);
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtFromDate.Text = "";
            txtToDate.Text = "";
            lblMessage.Text = "";
            LoadOrders();
        }

        protected void gvOrders_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvOrders.PageIndex = e.NewPageIndex;
            LoadOrders();
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int orderId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ConfirmOrder")
                UpdateOrderStatus(orderId, true, false);
            else if (e.CommandName == "CompleteOrder")
                UpdateOrderStatus(orderId, true, true);
            else if (e.CommandName == "ViewDetails")
                LoadOrderDetails(orderId);
        }

        private void UpdateOrderStatus(int orderId, bool isConfirmed, bool isCompleted)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conn))
                {
                    con.Open();
                    string query = "UPDATE Orders SET IsConfirmed=@IsConfirmed, IsCompleted=@IsCompleted WHERE OrderID=@OrderID";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@OrderID", orderId);
                    cmd.Parameters.AddWithValue("@IsConfirmed", isConfirmed);
                    cmd.Parameters.AddWithValue("@IsCompleted", isCompleted);
                    cmd.ExecuteNonQuery();
                }

                lblMessage.Text = $"✅ Order #{orderId} updated successfully!";
                LoadOrders();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error updating order: " + ex.Message;
            }
        }

        private void LoadOrderDetails(int orderId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conn))
                {
                    string query = @"
                        SELECT ProductName, Quantity, Price, (Quantity * Price) AS Total
                        FROM OrderDetails
                        WHERE OrderID = @OrderID";

                    SqlDataAdapter da = new SqlDataAdapter(query, con);
                    da.SelectCommand.Parameters.AddWithValue("@OrderID", orderId);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        pnlOrderDetails.Visible = true;
                        gvOrderDetails.DataSource = dt;
                        gvOrderDetails.DataBind();
                        lblMessage.Text = "";
                    }
                    else
                    {
                        pnlOrderDetails.Visible = false;
                        lblMessage.Text = "No product details found for this order.";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error loading order details: " + ex.Message;
            }
        }
    }
}
