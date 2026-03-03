using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Audible.User
{
    public partial class Signup : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSignup_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["con"].ConnectionString);

            con.Open();

            SqlCommand cmd = new SqlCommand(
            "insert into Users(Name,Email,Password,Phone) values(@n,@e,@p,@ph)", con);

            cmd.Parameters.AddWithValue("@n", txtName.Text);
            cmd.Parameters.AddWithValue("@e", txtEmail.Text);
            cmd.Parameters.AddWithValue("@p", txtPassword.Text);
            cmd.Parameters.AddWithValue("@ph", txtPhone.Text);

            cmd.ExecuteNonQuery();

            lblMsg.Text = "Signup Successful";

            con.Close();
        }
    }
}