using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Smart_Tech
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnEditProfile_Click(object sender, EventArgs e)
        {
            // Hide labels
            lblUserName.Visible = false;
            lblEmail.Visible = false;

            // Show TextBoxes for editing
            txtUserName.Visible = true;
            txtUserName.Text = lblUserName.Text;

            txtEmail.Visible = true;
            txtEmail.Text = lblEmail.Text;

            // Change button text to "Save Changes"
            btnEditProfile.Text = "Save Changes";
            btnEditProfile.OnClientClick = ""; // reset client click if needed
        }

    }
}
