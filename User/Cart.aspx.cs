using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Audible.User
{
    public partial class Cart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBook();
            }
        }

        void LoadBook()
        {
            string id = Session["book"].ToString();

            SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["con"].ConnectionString);

            con.Open();

            SqlCommand cmd = new SqlCommand(
            "select * from Books where BookId=@id", con);

            cmd.Parameters.AddWithValue("@id", id);

            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                lblTitle.Text = dr["Title"].ToString();
                lblPrice.Text = "Price: ₹ " + dr["Price"].ToString();

                imgBook.ImageUrl =
                    "../Images/" + dr["Image"].ToString();
            }

            con.Close();
        }

        protected void btnOrder_Click(object sender, EventArgs e)
        {
            Response.Redirect("Order.aspx");
        }
    }
}