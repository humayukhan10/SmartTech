using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Net.Mail;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Smart_Tech
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            lblMessage.Text = "";
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Please fill all fields.";
                lblMessage.CssClass = "text-danger mt-3 d-block";
                return;
            }

            try
            {
                // Hash the password using SHA256
                string hashedPassword = HashSHA256(password);

                // Generate 4-digit OTP
                Random rnd = new Random();
                string otp = rnd.Next(1000, 9999).ToString();

                string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    // Check if email already exists
                    string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email=@Email";
                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                    {
                        checkCmd.Parameters.AddWithValue("@Email", email);
                        if ((int)checkCmd.ExecuteScalar() > 0)
                        {
                            lblMessage.Text = "Email already registered.";
                            lblMessage.CssClass = "text-danger mt-3 d-block";
                            return;
                        }
                    }

                    // Insert user with OTP
                    string insertQuery = @"INSERT INTO Users (Username, Email, PasswordHash, Otp, IsVerified)
                                           VALUES (@Username, @Email, @PasswordHash, @Otp, 0)";
                    using (SqlCommand cmd = new SqlCommand(insertQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@Username", username);
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@PasswordHash", hashedPassword);
                        cmd.Parameters.AddWithValue("@Otp", otp);
                        cmd.ExecuteNonQuery();
                    }
                }

                // Send OTP email
                SendOtpEmail(email, otp);

                // Store email in session to verify later
                Session["VerifyEmail"] = email;
                Response.Redirect("VerifyOtp.aspx"); // Redirect to OTP verification page
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.CssClass = "text-danger mt-3 d-block";
            }
        }

        private string HashSHA256(string password)
        {
            using (SHA256 sha = SHA256.Create())
            {
                byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder sb = new StringBuilder();
                foreach (byte b in bytes)
                    sb.Append(b.ToString("X2")); // Uppercase hex
                return sb.ToString();
            }
        }

        private void SendOtpEmail(string toEmail, string otp)
        {
            try
            {
                MailMessage mail = new MailMessage();
                mail.From = new MailAddress("sefmrilkhan@gmail.com"); // your Gmail
                mail.To.Add(toEmail);
                mail.Subject = "Your 4-Digit OTP Code";
                mail.Body = $"Dear User,\n\nYour OTP code is: {otp}\n\nPlease enter this code to verify your account.\n\nThanks,\nSmartTech Team";
                mail.IsBodyHtml = false;

                SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
                smtp.EnableSsl = true;
                smtp.Credentials = new System.Net.NetworkCredential("sefmrilkhan@gmail.com", "anpo hpsu wsho tqxv"); // App Password
                smtp.Send(mail);
            }
            catch (Exception ex)
            {
                lblMessage.Text = "OTP email could not be sent: " + ex.Message;
                lblMessage.CssClass = "text-danger mt-3 d-block";
            }
        }
    }
}
