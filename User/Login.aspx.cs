using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Audible.User
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["con"].ConnectionString);

            con.Open();

            SqlCommand cmd = new SqlCommand(
            "select * from Users where Email=@e and Password=@p", con);

            cmd.Parameters.AddWithValue("@e", txtEmail.Text);
            cmd.Parameters.AddWithValue("@p", txtPassword.Text);

            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                Session["user"] = dr["Email"].ToString();

                Response.Redirect("Books.aspx");
            }
            else
            {
                lblMsg.Text = "Invalid Login";
            }

            con.Close();
        }
    }
}