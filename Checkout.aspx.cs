using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Net;
using System.Net.Mail;

namespace Smart_Tech
{
    public partial class Checkout : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null) Response.Redirect("Login.aspx");
            }
        }

        protected void btnVerifyEmail_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            string email = txtEmail.Text.Trim();

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT Email FROM Users WHERE Id=@UserId AND Email=@Email", con);
                cmd.Parameters.AddWithValue("@UserId", userId);
                cmd.Parameters.AddWithValue("@Email", email);

                object result = cmd.ExecuteScalar();
                if (result != null)
                {
                    string otp = new Random().Next(100000, 999999).ToString();
                    Session["OTP"] = otp;
                    Session["UserEmail"] = email;

                    SendOTPEmail(email, otp);
                    pnlEmail.Visible = false;
                    pnlOTP.Visible = true;

                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = $"OTP sent ✔ to {email}";
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Email does not match your account!";
                }
            }
        }

        protected void btnVerifyOTP_Click(object sender, EventArgs e)
        {
            string enteredOtp = hfOTP.Value.Trim();
            string sessionOtp = Session["OTP"]?.ToString();

            if (enteredOtp != sessionOtp)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Incorrect OTP!";
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);
            decimal totalAmount = Convert.ToDecimal(Session["TotalAmount"] ?? "0");

            DataTable cart = new DataTable();
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT * FROM Cart WHERE UserId=@UserId", con);
                cmd.Parameters.AddWithValue("@UserId", userId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(cart);

                if (cart.Rows.Count == 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Your cart is empty!";
                    return;
                }

                // Insert order
                SqlCommand insertOrder = new SqlCommand(
                    @"INSERT INTO Orders (UserId, TotalAmount, OrderDate, OTP, IsConfirmed)
                      VALUES (@UserId, @TotalAmount, @OrderDate, @OTP, 0); SELECT SCOPE_IDENTITY();", con);
                insertOrder.Parameters.AddWithValue("@UserId", userId);
                insertOrder.Parameters.AddWithValue("@TotalAmount", totalAmount);
                insertOrder.Parameters.AddWithValue("@OrderDate", DateTime.Now);
                insertOrder.Parameters.AddWithValue("@OTP", sessionOtp);
                int orderId = Convert.ToInt32(insertOrder.ExecuteScalar());

                // Insert order details
                foreach (DataRow row in cart.Rows)
                {
                    SqlCommand cmdDetail = new SqlCommand(
                        @"INSERT INTO OrderDetails (OrderID, ProductId, ProductName, Quantity, Price)
                          VALUES (@OrderID, @ProductId, @ProductName, @Quantity, @Price)", con);
                    cmdDetail.Parameters.AddWithValue("@OrderID", orderId);
                    cmdDetail.Parameters.AddWithValue("@ProductId", row["ProductId"]);
                    cmdDetail.Parameters.AddWithValue("@ProductName", row["ProductName"]);
                    cmdDetail.Parameters.AddWithValue("@Quantity", row["Quantity"]);
                    cmdDetail.Parameters.AddWithValue("@Price", row["Price"]);
                    cmdDetail.ExecuteNonQuery();
                }

                // Clear Cart
                SqlCommand clearCart = new SqlCommand("DELETE FROM Cart WHERE UserId=@UserId", con);
                clearCart.Parameters.AddWithValue("@UserId", userId);
                clearCart.ExecuteNonQuery();
            }

            // SUCCESS MESSAGE
            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "🎉 Your order has been placed successfully!";

            pnlOTP.Visible = false;

            // 👉 Show Back to Products button
            btnBackToProducts.Visible = true;
        }

        private void SendOTPEmail(string toEmail, string otp)
        {
            try
            {
                string fromEmail = "sefmrilkhan@gmail.com";
                string password = "anpo hpsu wsho tqxv";

                MailMessage mail = new MailMessage();
                mail.From = new MailAddress(fromEmail);
                mail.To.Add(toEmail);
                mail.Subject = "Your OTP for Checkout";
                mail.Body = $"Your OTP is: {otp}";

                SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
                smtp.Credentials = new NetworkCredential(fromEmail, password);
                smtp.EnableSsl = true;
                smtp.Send(mail);
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Error sending OTP email: " + ex.Message;
            }
        }
    }
}
