using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Smart_Tech
{
    public partial class VerifyOtp : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            lblMessage.Text = "";
            if (Session["VerifyEmail"] == null)
                Response.Redirect("Register.aspx");
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            string enteredOtp = txtOtp.Text.Trim();
            string email = Session["VerifyEmail"].ToString();

            if (string.IsNullOrEmpty(enteredOtp))
            {
                lblMessage.Text = "Please enter OTP.";
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                string query = "SELECT Otp FROM Users WHERE Email=@Email AND IsVerified=0";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    object dbOtpObj = cmd.ExecuteScalar();

                    if (dbOtpObj != null && dbOtpObj.ToString() == enteredOtp)
                    {
                        // OTP correct → verify account
                        string updateQuery = "UPDATE Users SET IsVerified=1, Otp=NULL WHERE Email=@Email";
                        using (SqlCommand updateCmd = new SqlCommand(updateQuery, con))
                        {
                            updateCmd.Parameters.AddWithValue("@Email", email);
                            updateCmd.ExecuteNonQuery();
                        }

                        Session.Remove("VerifyEmail");
                        Response.Redirect("Login.aspx");
                    }
                    else
                    {
                        lblMessage.Text = "Invalid OTP. Try again.";
                    }
                }
            }
        }
    }
}

