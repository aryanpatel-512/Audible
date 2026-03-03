using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Audible.User
{
    public partial class Order : System.Web.UI.Page
    {
        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            string bookId = Session["book"].ToString();

            SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["con"].ConnectionString);

            con.Open();

            SqlCommand cmd = new SqlCommand(
            "insert into Orders(UserId,BookId,Price,Date) values(@u,@b,@p,@d)",
            con);

            cmd.Parameters.AddWithValue("@u", 1); // simple for project
            cmd.Parameters.AddWithValue("@b", bookId);
            cmd.Parameters.AddWithValue("@p", 100);
            cmd.Parameters.AddWithValue("@d", DateTime.Now);

            cmd.ExecuteNonQuery();

            lblMsg.Text = "Order Placed Successfully";

            con.Close();
        }
    }
}