using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Audible.Admin
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(
                ConfigurationManager.ConnectionStrings["con"].ConnectionString);

            con.Open();

            SqlCommand cmd = new SqlCommand(
                "select * from Admin where Username=@u and Password=@p", con);

            cmd.Parameters.AddWithValue("@u", txtUser.Text);
            cmd.Parameters.AddWithValue("@p", txtPass.Text);

            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                Session["UserRole"] = "Admin";
                Session["admin"] = txtUser.Text;

                Response.Redirect("AddBook.aspx");
            }
            else
            {
                lblMsg.Text = "Invalid Admin";
            }

            con.Close();
        }
    }
}