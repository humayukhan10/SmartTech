using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web.UI;

namespace Smart_Tech
{
    public partial class AdminLogin : Page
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
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string query = "SELECT PasswordHash, Role, IsVerified FROM Users WHERE Email = @Email";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", email);

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    string storedHash = reader["PasswordHash"].ToString();
                    string role = reader["Role"].ToString();
                    bool isVerified = reader["IsVerified"] != DBNull.Value && Convert.ToBoolean(reader["IsVerified"]);

                    string enteredHash = GetSha256Hash(password);

                    if (storedHash.Equals(enteredHash, StringComparison.OrdinalIgnoreCase))
                    {
                        if (isVerified)
                        {
                            if (role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                            {
                                Session["AdminLoggedIn"] = true;
                                Session["AdminEmail"] = email;
                                Response.Redirect("AdminDashboard.aspx");
                            }
                            else
                            {
                                lblMessage.Text = "Access denied! Only admins can log in here.";
                            }
                        }
                        else
                        {
                            lblMessage.Text = "Your account is not verified yet.";
                        }
                    }
                    else
                    {
                        lblMessage.Text = "Invalid password!";
                    }
                }
                else
                {
                    lblMessage.Text = "No account found with this email.";
                }
                reader.Close();
            }
        }

        // ✅ Helper method: SHA256 Hash
        private string GetSha256Hash(string input)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = Encoding.UTF8.GetBytes(input);
                byte[] hash = sha256.ComputeHash(bytes);
                return BitConverter.ToString(hash).Replace("-", "").ToUpper();
            }
        }
    }
}
