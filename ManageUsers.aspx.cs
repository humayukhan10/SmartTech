using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Smart_Tech
{
    public partial class ManageUsers : System.Web.UI.Page
    {
        private readonly string conn = ConfigurationManager.ConnectionStrings["SmartTechDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadUsers();
        }

        private void LoadUsers()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conn))
                {
                    string query = "SELECT Id, Username, Email, Role FROM Users ORDER BY Id DESC";
                    SqlDataAdapter da = new SqlDataAdapter(query, con);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvUsers.DataSource = dt;
                    gvUsers.DataBind();

                    lblMessage.Text = dt.Rows.Count > 0 ? "" : "No users found.";
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error loading users: " + ex.Message;
            }
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int userId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteUser")
            {
                DeleteUser(userId);
            }
            else if (e.CommandName == "MakeAdmin")
            {
                MakeUserAdmin(userId);
            }
        }

        private void DeleteUser(int userId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conn))
                {
                    con.Open();
                    string query = "DELETE FROM Users WHERE Id = @Id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Id", userId);
                    cmd.ExecuteNonQuery();
                }

                lblMessage.Text = $"🗑️ User ID {userId} deleted successfully!";
                LoadUsers();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error deleting user: " + ex.Message;
            }
        }

        private void MakeUserAdmin(int userId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conn))
                {
                    con.Open();
                    string query = "UPDATE Users SET Role='Admin' WHERE Id=@Id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Id", userId);
                    cmd.ExecuteNonQuery();
                }

                lblMessage.Text = $"✅ User ID {userId} has been promoted to Admin!";
                LoadUsers();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error promoting user: " + ex.Message;
            }
        }
    }
}
