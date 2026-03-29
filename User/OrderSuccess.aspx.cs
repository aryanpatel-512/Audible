using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Audible.User
{
    public partial class OrderSuccess : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["UserId"] == null)
            {
                Response.Redirect("~/User/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadOrderDetails();
            }
        }

        void LoadOrderDetails()
        {

            if (Session["OrderId"] != null)
            {
                lblOrderId.Text = Session["OrderId"].ToString();
                lblOrderDate.Text = Session["OrderDate"] != null ? Session["OrderDate"].ToString() : DateTime.Now.ToString("dd MMM yyyy HH:mm");

                string orderId = Session["OrderId"].ToString();
                string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();
                    string query = @"
                        SELECT o.OrderId, o.Quantity, o.Price, o.Date, o.Status, o.PaymentMethod,
                               b.Title, b.Author
                        FROM Orders o
                        INNER JOIN Books b ON o.BookId = b.BookId
                        WHERE o.OrderId = @OrderId AND o.UserId = @UserId";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@OrderId", orderId);
                    cmd.Parameters.AddWithValue("@UserId", Session["UserId"].ToString());

                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        lblBookTitle.Text = dr["Title"].ToString();
                        lblBookAuthor.Text = dr["Author"] != DBNull.Value ? dr["Author"].ToString() : "Unknown";
                        lblQuantity.Text = dr["Quantity"].ToString();
                        lblAmount.Text = "₹ " + Convert.ToDecimal(dr["Price"]).ToString("N0");
                        lblPaymentMethod.Text = dr["PaymentMethod"].ToString();
                        lblStatus.Text = dr["Status"].ToString();

                        dr.Close();
                    }
                    con.Close();
                }

            }
            else
            {
                Response.Redirect("Books.aspx");
            }
        }

        protected void btnContinueShopping_Click(object sender, EventArgs e)
        {
            Response.Redirect("Books.aspx");
        }

        protected void btnViewOrders_Click(object sender, EventArgs e)
        {
            Response.Redirect("MyOrders.aspx");
        }
    }
}