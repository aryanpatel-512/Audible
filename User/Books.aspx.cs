using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Audible.User
{
    public partial class Books : System.Web.UI.Page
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
                LoadBooks();
            }
        }


        void LoadBooks()
        {
            string cs = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand("SELECT BookId, Title, Author, Category, Price, Description, Image FROM Books ORDER BY BookId DESC", con))
            {
                con.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptBooks.DataSource = dt;
                rptBooks.DataBind();


                litBookCount.Text = dt.Rows.Count.ToString();
            }
        }


        protected void btnBuy_Command(object sender, CommandEventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/User/Login.aspx");
                return;
            }

            Session["SelectedBookId"] = e.CommandArgument.ToString();
            Response.Redirect("Cart.aspx");
        }


        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();


            if (Request.Cookies["UserEmail"] != null)
            {
                Response.Cookies["UserEmail"].Expires = DateTime.Now.AddDays(-1);
            }

            Response.Redirect("~/User/Login.aspx");
        }

        
        protected string GetUserName()
        {
            return Session["UserName"] != null ? Session["UserName"].ToString() : "Reader";
        }

        protected string GetUserFirstName()
        {
            string full = GetUserName();
            return full.Contains(" ") ? full.Split(' ')[0] : full;
        }

        protected string GetUserEmail()
        {
            return Session["UserEmail"] != null ? Session["UserEmail"].ToString() : "";
        }

        protected string GetUserInitials()
        {
            string full = GetUserName();
            string[] parts = full.Trim().Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length == 0) return "AU";
            if (parts.Length == 1)
                return parts[0].Length >= 2 ? parts[0].Substring(0, 2).ToUpper() : parts[0].ToUpper();
            return (parts[0][0].ToString() + parts[parts.Length - 1][0].ToString()).ToUpper();
        }


        protected string GetBadge(object dataItem)
        {
            DataRowView row = dataItem as DataRowView;
            if (row == null) return "";
            int id = Convert.ToInt32(row["BookId"]);

            if (id % 5 == 0)
                return "<span class='badge badge-featured'>Featured</span>";
            if (id % 3 == 0)
                return "<span class='badge badge-bestseller'>Bestseller</span>";
            if (id % 3 == 1)
                return "<span class='badge badge-new'>New</span>";

            return "";
        }


        protected string GetAuthor(object dataItem)
        {
            try
            {
                object val = DataBinder.Eval(dataItem, "Author");
                if (val != null && val != DBNull.Value && !string.IsNullOrWhiteSpace(val.ToString()))
                    return val.ToString();
            }
            catch { }
            return "Unknown Author";
        }


        protected string GetCategory(object dataItem)
        {
            try
            {
                object val = DataBinder.Eval(dataItem, "Category");
                if (val != null && val != DBNull.Value && !string.IsNullOrWhiteSpace(val.ToString()))
                    return val.ToString();
            }
            catch { }
            return "General";
        }


        protected string RenderStars()
        {
            return "<span class='star'>★</span><span class='star'>★</span>" +
                   "<span class='star'>★</span><span class='star'>★</span>" +
                   "<span class='star half'>★</span>";
        }


        protected string GetDescription(object dataItem)
        {
            try
            {
                object val = DataBinder.Eval(dataItem, "Description");
                if (val != null && val != DBNull.Value && !string.IsNullOrWhiteSpace(val.ToString()))
                {
                    string desc = val.ToString();
                    return desc.Length > 90 ? desc.Substring(0, 87) + "…" : desc;
                }
            }
            catch { }
            return "Dive into this captivating title and explore a new world of ideas.";
        }
    }
}