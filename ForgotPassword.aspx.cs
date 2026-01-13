using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;

namespace Smart_Tech
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        // Step 1: Verify email exists
        protected void btnVerifyEmail_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            if (IsEmailExist(email))
            {
                pnlEmail.Visible = false;
                pnlReset.Visible = true;
                lblMessage.Text = "";
            }
            else
            {
                lblMessage.Text = "Email not found!";
                lblMessage.CssClass = "text-danger mt-3 d-block";
            }
        }

        // Step 2: Reset password
        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string currentPassword = txtCurrentPassword.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            // Passwords must match
            if (newPassword != confirmPassword)
            {
                lblMessage.Text = "New password and confirm password do not match!";
                lblMessage.CssClass = "text-danger mt-3 d-block";
                return;
            }

            // Validate password strength
            if (!IsPasswordStrong(newPassword))
            {
                lblMessage.Text = "Password does not meet strength requirements!";
                lblMessage.CssClass = "text-danger mt-3 d-block";
                return;
            }

            // Verify current password
            if (!IsCurrentPasswordCorrect(email, currentPassword))
            {
                lblMessage.Text = "Current password is incorrect!";
                lblMessage.CssClass = "text-danger mt-3 d-block";
                return;
            }

            // Update new password
            if (UpdatePassword(email, newPassword))
            {
                lblMessage.Text = "Password changed successfully!";
                lblMessage.CssClass = "text-success mt-3 d-block";
                Response.AddHeader("REFRESH", "2;URL=Login.aspx");
            }
            else
            {
                lblMessage.Text = "Failed to change password. Try again!";
                lblMessage.CssClass = "text-danger mt-3 d-block";
            }
        }

        // Check if email exists
        private bool IsEmailExist(string email)
        {
            string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT COUNT(*) FROM Users WHERE Email=@Email";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Email", email);
                return (int)cmd.ExecuteScalar() > 0;
            }
        }

        // Verify current password (hashed)
        private bool IsCurrentPasswordCorrect(string email, string password)
        {
            string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;
            string hashedPassword = ComputeSha256Hash(password); // Uppercase hex

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT COUNT(*) FROM Users WHERE Email=@Email AND PasswordHash=@PasswordHash";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@PasswordHash", hashedPassword);
                return (int)cmd.ExecuteScalar() > 0;
            }
        }

        // Update password (hashed)
        private bool UpdatePassword(string email, string newPassword)
        {
            string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;
            string hashedPassword = ComputeSha256Hash(newPassword);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = "UPDATE Users SET PasswordHash=@PasswordHash WHERE Email=@Email";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@PasswordHash", hashedPassword);
                cmd.Parameters.AddWithValue("@Email", email);
                return cmd.ExecuteNonQuery() > 0;
            }
        }

        // SHA256 hashing (uppercase hex to match Login/Register)
        private string ComputeSha256Hash(string rawData)
        {
            using (SHA256 sha256Hash = SHA256.Create())
            {
                byte[] bytes = sha256Hash.ComputeHash(Encoding.UTF8.GetBytes(rawData));
                StringBuilder builder = new StringBuilder();
                foreach (byte b in bytes)
                    builder.Append(b.ToString("X2")); // uppercase hex
                return builder.ToString();
            }
        }

        // Password strength validation
        private bool IsPasswordStrong(string password)
        {
            if (password.Length < 8) return false;
            if (!Regex.IsMatch(password, "[A-Z]")) return false; // Uppercase
            if (!Regex.IsMatch(password, "[a-z]")) return false; // Lowercase
            if (!Regex.IsMatch(password, "[0-9]")) return false; // Number
            if (!Regex.IsMatch(password, "[^a-zA-Z0-9]")) return false; // Special char
            return true;
        }
    }
}
