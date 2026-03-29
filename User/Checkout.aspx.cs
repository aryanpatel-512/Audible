using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Audible.User
{
    public partial class Checkout : System.Web.UI.Page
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
                LoadOrderSummary();
            }
        }


        void LoadOrderSummary()
        {

            if (Session["SelectedBookId"] == null)
            {
                Response.Redirect("Books.aspx");
                return;
            }


            string bookId = Session["SelectedBookId"].ToString();
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string query = "SELECT Title, Author, Price FROM Books WHERE BookId = @BookId";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@BookId", bookId);

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblBookTitle.Text = dr["Title"].ToString();
                    lblBookAuthor.Text = dr["Author"] != DBNull.Value ? dr["Author"].ToString() : "Unknown Author";
                    decimal price = Convert.ToDecimal(dr["Price"]);
                    lblBookPrice.Text = "₹ " + price.ToString("N0");

                    dr.Close();
                }
                con.Close();
            }


            int quantity = Session["OrderQuantity"] != null ? Convert.ToInt32(Session["OrderQuantity"]) : 1;
            lblQuantity.Text = quantity.ToString();

            string subtotal = Session["OrderSubtotal"] != null ? Session["OrderSubtotal"].ToString() : "0";
            string tax = Session["OrderTax"] != null ? Session["OrderTax"].ToString() : "0";
            string total = Session["OrderTotal"] != null ? Session["OrderTotal"].ToString() : "0";

            lblSubtotal.Text = "₹ " + subtotal;
            lblTax.Text = "₹ " + tax;
            lblTotal.Text = "₹ " + total;

            if (Session["OrderDiscount"] != null)
            {
                discountRow.Visible = true;
                lblDiscount.Text = "₹ " + Session["OrderDiscount"].ToString();
            }


            if (Session["UserName"] != null)
            {
                txtFullName.Text = Session["UserName"].ToString();
            }

            if (Session["UserEmail"] != null)
            {
                txtEmail.Text = Session["UserEmail"].ToString();
            }
        }


        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {

            if (!ValidateForm())
            {
                return;
            }

            try
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                int bookId = Convert.ToInt32(Session["SelectedBookId"]);
                int quantity = Session["OrderQuantity"] != null ? Convert.ToInt32(Session["OrderQuantity"]) : 1;
                decimal totalAmount = Convert.ToDecimal(Session["OrderTotal"]);

                string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    string insertOrder = @"
                INSERT INTO Orders (UserId, BookId, Quantity, Price, Date, Status, PaymentMethod, ShippingAddress, Phone) 
                VALUES (@UserId, @BookId, @Quantity, @Price, @Date, @Status, @PaymentMethod, @ShippingAddress, @Phone);
                SELECT SCOPE_IDENTITY();";

                    SqlCommand cmd = new SqlCommand(insertOrder, con);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@BookId", bookId);
                    cmd.Parameters.AddWithValue("@Quantity", quantity);
                    cmd.Parameters.AddWithValue("@Price", totalAmount);
                    cmd.Parameters.AddWithValue("@Date", DateTime.Now);
                    cmd.Parameters.AddWithValue("@Status", "Pending");
                    cmd.Parameters.AddWithValue("@PaymentMethod", ddlPaymentMethod.SelectedValue);
                    cmd.Parameters.AddWithValue("@ShippingAddress", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());


                    object result = cmd.ExecuteScalar();

                    if (result != null && result != DBNull.Value)
                    {
                        int orderId = Convert.ToInt32(result);


                        Session["OrderId"] = orderId;
                        Session["OrderDate"] = DateTime.Now.ToString("dd MMM yyyy HH:mm");


                        Session.Remove("SelectedBookId");
                        Session.Remove("OrderSubtotal");
                        Session.Remove("OrderTax");
                        Session.Remove("OrderTotal");
                        Session.Remove("OrderQuantity");
                        Session.Remove("OrderDiscount");
                        Session.Remove("CouponApplied");
                        Session.Remove("CouponCode");

                        Response.Redirect("OrderSuccess.aspx");
                    }
                    else
                    {
                        ShowMessage("Error: Could not create order. Please try again.", false);
                    }
                }
            }
            catch (SqlException sqlEx)
            {
                ShowMessage("Database error: " + sqlEx.Message, false);
                System.Diagnostics.Debug.WriteLine("SQL Error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
                System.Diagnostics.Debug.WriteLine("Error: " + ex.Message);
            }
        }

        bool ValidateForm()
        {
            if (string.IsNullOrEmpty(txtFullName.Text.Trim()))
            {
                ShowMessage("Please enter your full name.", false);
                txtFullName.Focus();
                return false;
            }

            if (string.IsNullOrEmpty(txtEmail.Text.Trim()))
            {
                ShowMessage("Please enter your email address.", false);
                txtEmail.Focus();
                return false;
            }

            if (!IsValidEmail(txtEmail.Text.Trim()))
            {
                ShowMessage("Please enter a valid email address.", false);
                txtEmail.Focus();
                return false;
            }

            if (string.IsNullOrEmpty(txtPhone.Text.Trim()))
            {
                ShowMessage("Please enter your phone number.", false);
                txtPhone.Focus();
                return false;
            }

            if (txtPhone.Text.Trim().Length < 10)
            {
                ShowMessage("Please enter a valid 10-digit phone number.", false);
                txtPhone.Focus();
                return false;
            }

            if (string.IsNullOrEmpty(txtAddress.Text.Trim()))
            {
                ShowMessage("Please enter your shipping address.", false);
                txtAddress.Focus();
                return false;
            }

            if (ddlPaymentMethod.SelectedValue == "0")
            {
                ShowMessage("Please select a payment method.", false);
                ddlPaymentMethod.Focus();
                return false;
            }

            return true;
        }

                bool IsValidEmail(string email)
        {
            try
            {
                var addr = new System.Net.Mail.MailAddress(email);
                return addr.Address == email;
            }
            catch
            {
                return false;
            }
        }


        void ShowMessage(string message, bool isSuccess)
        {
            lblMsg.Visible = true;
            lblMessageText.Text = message;
            if (isSuccess)
            {
                lblMsg.CssClass = "message-container success";
            }
            else
            {
                lblMsg.CssClass = "message-container";
            }
        }


        protected void btnBackToCart_Click(object sender, EventArgs e)
        {
            Response.Redirect("Cart.aspx");
        }
    }
}