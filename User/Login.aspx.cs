using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Audible.User
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["UserId"] != null)
            {
                Response.Redirect("Books.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                string query = "SELECT Id, Name, Email FROM Users WHERE Email=@Email AND Password=@Password";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    
                    Session["UserId"] = dr["Id"].ToString();
                    Session["UserName"] = dr["Name"].ToString();
                    Session["UserEmail"] = dr["Email"].ToString();

                    
                    if (chkRemember.Checked)
                    {

                        Response.Cookies["UserEmail"].Value = txtEmail.Text.Trim();
                        Response.Cookies["UserEmail"].Expires = DateTime.Now.AddDays(30);
                    }

                    dr.Close();
                    con.Close();


                    Response.Redirect("Books.aspx");
                }
                else
                {
                    dr.Close();
                    con.Close();


                    lblMsg.Visible = true;
                    lblMessageText.Text = "Invalid email or password. Please try again.";


                    txtPassword.Text = "";
                }
            }
        }
    }
}