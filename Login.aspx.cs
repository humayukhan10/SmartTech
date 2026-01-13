using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web.UI;

namespace Smart_Tech
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                lblMessage.Text = "";
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Please enter both email and password.";
                lblMessage.CssClass = "text-danger mt-3 d-block";
                return;
            }

            // 🔒 Prevent admin login from this page
            if (email.Equals("admin@smarttech.com", StringComparison.OrdinalIgnoreCase))
            {
                lblMessage.Text = "Admin login is not allowed from this page. Please use the Admin Login page.";
                lblMessage.CssClass = "text-warning mt-3 d-block";
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                string query = "SELECT Id, PasswordHash, IsVerified, Role FROM Users WHERE Email=@Email";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Email", email);

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            int userId = Convert.ToInt32(reader["Id"]);
                            string storedHash = reader["PasswordHash"].ToString();
                            bool isVerified = Convert.ToBoolean(reader["IsVerified"]);
                            string role = reader["Role"].ToString().Trim().ToLower();

                            if (!isVerified)
                            {
                                lblMessage.Text = "Your account is not verified. Please check your email for OTP.";
                                lblMessage.CssClass = "text-warning mt-3 d-block";
                                return;
                            }

                            // ✅ Allow only 'user' role here
                            if (role == "admin")
                            {
                                lblMessage.Text = "Admins must log in from the Admin Login page.";
                                lblMessage.CssClass = "text-warning mt-3 d-block";
                                return;
                            }

                            if (VerifySHA256(password, storedHash))
                            {
                                // Login successful
                                Session["UserID"] = userId;
                                Session["UserEmail"] = email;
                                Session["UserRole"] = role;

                                // Merge guest cart if exists
                                if (Session["GuestCart"] != null)
                                {
                                    MergeGuestCart(userId, (DataTable)Session["GuestCart"]);
                                    Session["GuestCart"] = null;
                                }

                                Response.Redirect("Products.aspx");
                            }
                            else
                            {
                                lblMessage.Text = "Invalid password.";
                                lblMessage.CssClass = "text-danger mt-3 d-block";
                            }
                        }
                        else
                        {
                            lblMessage.Text = "Email not registered.";
                            lblMessage.CssClass = "text-danger mt-3 d-block";
                        }
                    }
                }
            }
        }

        private bool VerifySHA256(string password, string storedHash)
        {
            if (string.IsNullOrEmpty(storedHash))
                return false;

            using (SHA256 sha = SHA256.Create())
            {
                byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder sb = new StringBuilder();
                foreach (byte b in bytes)
                    sb.Append(b.ToString("X2")); // Uppercase hex like stored

                return sb.ToString() == storedHash;
            }
        }

        private void MergeGuestCart(int userId, DataTable guestCart)
        {
            string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                foreach (DataRow row in guestCart.Rows)
                {
                    int productId = Convert.ToInt32(row["ProductId"]);
                    int quantity = Convert.ToInt32(row["Quantity"]);

                    string checkQuery = "SELECT COUNT(*) FROM Cart WHERE UserId=@UserId AND ProductId=@ProductId";
                    SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                    checkCmd.Parameters.AddWithValue("@UserId", userId);
                    checkCmd.Parameters.AddWithValue("@ProductId", productId);
                    int exists = (int)checkCmd.ExecuteScalar();

                    if (exists > 0)
                    {
                        string updateQuery = "UPDATE Cart SET Quantity = Quantity + @Qty, TotalPrice = (Quantity + @Qty) * Price WHERE UserId=@UserId AND ProductId=@ProductId";
                        SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                        updateCmd.Parameters.AddWithValue("@Qty", quantity);
                        updateCmd.Parameters.AddWithValue("@UserId", userId);
                        updateCmd.Parameters.AddWithValue("@ProductId", productId);
                        updateCmd.ExecuteNonQuery();
                    }
                    else
                    {
                        string insertQuery = @"INSERT INTO Cart (UserId, ProductId, ProductName, Price, Quantity, TotalPrice)
                                               SELECT @UserId, ProductID, ProductName, Price, @Qty, Price*@Qty
                                               FROM Products WHERE ProductID=@ProductId";
                        SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                        insertCmd.Parameters.AddWithValue("@UserId", userId);
                        insertCmd.Parameters.AddWithValue("@ProductId", productId);
                        insertCmd.Parameters.AddWithValue("@Qty", quantity);
                        insertCmd.ExecuteNonQuery();
                    }
                }
            }
        }
    }
}
