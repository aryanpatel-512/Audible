using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Audible.User
{
    public partial class Cart : System.Web.UI.Page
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
                LoadCartItems();
            }
        }


        void LoadCartItems()
        {

            if (Session["SelectedBookId"] == null)
            {
                ShowEmptyCart();
                return;
            }

            string bookId = Session["SelectedBookId"].ToString();
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                try
                {
                    con.Open();
                    string query = "SELECT BookId, Title, Author, Price, Category, Description, Image FROM Books WHERE BookId = @BookId";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@BookId", bookId);

                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {

                        lblTitle.Text = dr["Title"].ToString();
                        lblAuthor.Text = dr["Author"] != DBNull.Value ? dr["Author"].ToString() : "Unknown Author";

                        decimal price = Convert.ToDecimal(dr["Price"]);
                        lblPrice.Text = price.ToString("N0");


                        string imageName = dr["Image"] != DBNull.Value ? dr["Image"].ToString() : "";
                        if (!string.IsNullOrEmpty(imageName))
                        {
                            imgBook.ImageUrl = "~/Images/" + imageName;
                        }
                        else
                        {
                            imgBook.ImageUrl = "~/Images/default-book.jpg";
                        }


                        ViewState["BookPrice"] = price;
                        ViewState["Quantity"] = 1;
                        lblQuantity.Text = "1";
                        hdnQuantity.Value = "1";

                        dr.Close();


                        UpdateCartTotals();


                        cartItemsPanel.Visible = true;
                        emptyCart.Visible = false;
                        orderSummaryPanel.Visible = true;
                    }
                    else
                    {
                        ShowEmptyCart();
                    }
                    con.Close();
                }
                catch (Exception ex)
                {

                    ShowMessage("Error loading cart: " + ex.Message, false);
                    ShowEmptyCart();
                }
            }
        }


        protected void UpdateCartTotals()
        {
            if (ViewState["BookPrice"] == null) return;

            decimal price = Convert.ToDecimal(ViewState["BookPrice"]);
            int quantity = GetQuantity();
            decimal subtotal = price * quantity;


            decimal tax = Math.Round(subtotal * 0.18m, 0);


            decimal discount = 0;
            if (Session["CouponApplied"] != null && Session["CouponCode"] != null)
            {
                string couponCode = Session["CouponCode"].ToString();
                if (couponCode == "WELCOME20")
                {
                    discount = Math.Round(subtotal * 0.20m, 0);
                    discount = Math.Min(discount, 500); 
                }
            }

            decimal total = subtotal + tax - discount;


            lblSubtotal.Text = subtotal.ToString("N0");
            lblTax.Text = tax.ToString("N0");
            lblTotal.Text = total.ToString("N0");


            if (discount > 0)
            {
                lblDiscount.Text = discount.ToString("N0");
                discountRow.Visible = true;
                appliedCoupon.Visible = true;
                txtCouponCode.Enabled = false;
                btnApplyCoupon.Enabled = false;
            }
            else
            {
                discountRow.Visible = false;
                appliedCoupon.Visible = false;
                txtCouponCode.Enabled = true;
                btnApplyCoupon.Enabled = true;
            }

            
            savingsBadge.Style["display"] = subtotal >= 1000 ? "flex" : "none";


            cartCountSpan.InnerText = quantity.ToString();
            itemCountSpan.InnerText = quantity + (quantity == 1 ? " item" : " items");
        }

        
        protected int GetQuantity()
        {
            if (ViewState["Quantity"] == null)
            {
                ViewState["Quantity"] = 1;
            }
            return Convert.ToInt32(ViewState["Quantity"]);
        }

        
        protected void SetQuantity(int quantity)
        {
            if (quantity < 1) quantity = 1;
            if (quantity > 10) quantity = 10; 

            ViewState["Quantity"] = quantity;
            lblQuantity.Text = quantity.ToString();
            hdnQuantity.Value = quantity.ToString();
            UpdateCartTotals();
        }


        protected void ShowEmptyCart()
        {
            cartItemsPanel.Visible = false;
            emptyCart.Visible = true;
            orderSummaryPanel.Visible = false;
            cartCountSpan.InnerText = "0";
            itemCountSpan.InnerText = "0 items";
        }


        protected void ShowMessage(string message, bool isSuccess)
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


        protected void btnUpdateQuantity_Click(object sender, EventArgs e)
        {
            LinkButton btn = sender as LinkButton;
            if (btn != null && btn.CommandArgument != null)
            {
                int currentQty = GetQuantity();
                int newQty = currentQty;

                if (btn.CommandArgument == "-1")
                {
                    newQty = currentQty - 1;
                }
                else if (btn.CommandArgument == "+1")
                {
                    newQty = currentQty + 1;
                }

                SetQuantity(newQty);
                ShowMessage("Quantity updated successfully!", true);
            }
        }


        protected void btnApplyCoupon_Click(object sender, EventArgs e)
        {
            string couponCode = txtCouponCode.Text.Trim().ToUpper();

            if (string.IsNullOrEmpty(couponCode))
            {
                ShowMessage("Please enter a coupon code.", false);
                return;
            }

            if (couponCode == "WELCOME20")
            {
                Session["CouponApplied"] = true;
                Session["CouponCode"] = couponCode;
                UpdateCartTotals();

                decimal discount = Convert.ToDecimal(lblDiscount.Text);
                ShowMessage($"Coupon applied successfully! You saved ₹{discount:N0}", true);
            }
            else
            {
                ShowMessage("Invalid coupon code. Please try again.", false);
            }
        }


        protected void btnRemoveCoupon_Click(object sender, EventArgs e)
        {
            Session.Remove("CouponApplied");
            Session.Remove("CouponCode");
            UpdateCartTotals();

            ShowMessage("Coupon removed successfully.", true);
        }


        protected void btnRemoveItem_Click(object sender, EventArgs e)
        {
            Session.Remove("SelectedBookId");
            Session.Remove("CouponApplied");
            Session.Remove("CouponCode");

            ShowEmptyCart();
            ShowMessage("Item removed from cart.", true);
        }


        protected void btnOrder_Click(object sender, EventArgs e)
        {
            if (Session["SelectedBookId"] == null)
            {
                ShowEmptyCart();
                return;
            }


            Session["OrderSubtotal"] = lblSubtotal.Text;
            Session["OrderTax"] = lblTax.Text;
            Session["OrderTotal"] = lblTotal.Text;
            Session["OrderQuantity"] = GetQuantity().ToString();
            Session["BookTitle"] = lblTitle.Text;
            Session["BookPrice"] = lblPrice.Text;

            if (Session["CouponApplied"] != null)
            {
                Session["OrderDiscount"] = lblDiscount.Text;
            }


            Response.Redirect("Checkout.aspx");
        }
    }
}