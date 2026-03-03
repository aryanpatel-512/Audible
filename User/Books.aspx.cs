using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Audible.User
{
    public partial class Books : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBooks();
            }
        }

        void LoadBooks()
        {
            SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["con"].ConnectionString);

            con.Open();

            SqlCommand cmd = new SqlCommand(
            "select * from Books", con);

            SqlDataReader dr = cmd.ExecuteReader();

            rptBooks.DataSource = dr;
            rptBooks.DataBind();

            con.Close();
        }

        protected void btnBuy_Command(object sender, CommandEventArgs e)
        {
            string bookId = e.CommandArgument.ToString();

            Session["book"] = bookId;

            Response.Redirect("Cart.aspx");
        }
    }
}