using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace Audible.Admin
{
    public partial class AddBook : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is admin
                if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
                {
                    Response.Redirect("AdminLogin.aspx");
                }

                // Get total books count from database
                lblTotalBooks.Text = GetTotalBooksCount().ToString();
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                // Validate required fields
                if (string.IsNullOrWhiteSpace(txtTitle.Text))
                {
                    ShowMessage("Please enter book title", "error");
                    return;
                }
                if (string.IsNullOrWhiteSpace(txtAuthor.Text))
                {
                    ShowMessage("Please enter author name", "error");
                    return;
                }
                if (string.IsNullOrWhiteSpace(txtPrice.Text))
                {
                    ShowMessage("Please enter price", "error");
                    return;
                }
                if (string.IsNullOrWhiteSpace(txtCategory.Text))
                {
                    ShowMessage("Please enter category", "error");
                    return;
                }
                if (!fileImage.HasFile)
                {
                    ShowMessage("Please select a book cover image", "error");
                    return;
                }

                // Validate price is numeric
                if (!int.TryParse(txtPrice.Text, out int price))
                {
                    ShowMessage("Please enter a valid price (numbers only)", "error");
                    return;
                }

                // Validate file type
                string fileExtension = Path.GetExtension(fileImage.FileName).ToLower();
                if (fileExtension != ".jpg" && fileExtension != ".jpeg" &&
                    fileExtension != ".png" && fileExtension != ".gif")
                {
                    ShowMessage("Please select a valid image file (JPG, PNG, GIF)", "error");
                    return;
                }

                // Validate file size (5MB max)
                if (fileImage.PostedFile.ContentLength > 5 * 1024 * 1024)
                {
                    ShowMessage("File size must be less than 5MB", "error");
                    return;
                }

                // Generate unique filename to avoid conflicts
                string imgName = Guid.NewGuid().ToString() + fileExtension;
                string imagePath = Server.MapPath("~/Images/") + imgName;

                // Save the image
                fileImage.SaveAs(imagePath);

                // Database connection
                string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    // Simple insert query matching your table structure
                    string query = @"INSERT INTO Books 
                                    (Title, Author, Price, Category, Description, Image) 
                                    VALUES 
                                    (@Title, @Author, @Price, @Category, @Description, @Image)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        // Add parameters
                        cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@Author", txtAuthor.Text.Trim());
                        cmd.Parameters.AddWithValue("@Price", price);
                        cmd.Parameters.AddWithValue("@Category", txtCategory.Text.Trim());
                        cmd.Parameters.AddWithValue("@Description", string.IsNullOrWhiteSpace(txtDesc.Text) ? "" : txtDesc.Text.Trim());
                        cmd.Parameters.AddWithValue("@Image", imgName);

                        // Execute the query
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ShowMessage("Book added successfully!", "success");

                            // Clear the form
                            ClearForm();

                            // Update total books count
                            lblTotalBooks.Text = GetTotalBooksCount().ToString();
                        }
                        else
                        {
                            ShowMessage("Failed to add book. Please try again.", "error");
                        }
                    }
                }
            }
            catch (SqlException sqlEx)
            {
                // Handle database specific errors
                ShowMessage("Database error: " + sqlEx.Message, "error");
            }
            catch (Exception ex)
            {
                // Handle general errors
                ShowMessage("Error adding book: " + ex.Message, "error");
            }
        }

        private int GetTotalBooksCount()
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();
                    string query = "SELECT COUNT(*) FROM Books";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        return (int)cmd.ExecuteScalar();
                    }
                }
            }
            catch
            {
                return 0;
            }
        }

        private void ShowMessage(string message, string type)
        {
            lblMsg.Visible = true;
            lblMessageText.Text = message;

            // Change message container class based on type using JavaScript
            string script = $@"
                var msgContainer = document.getElementById('messageContainer');
                var msgIcon = document.getElementById('messageIcon');
                if (msgContainer) {{
                    msgContainer.className = 'message-container {type}';
                    if ('{type}' === 'success') {{
                        msgIcon.textContent = 'check_circle';
                    }} else if ('{type}' === 'error') {{
                        msgIcon.textContent = 'error';
                    }} else {{
                        msgIcon.textContent = 'info';
                    }}
                }}
            ";
            ClientScript.RegisterStartupScript(this.GetType(), "ShowMessage", script, true);
        }

        private void ClearForm()
        {
            txtTitle.Text = "";
            txtAuthor.Text = "";
            txtPrice.Text = "";
            txtCategory.Text = "";
            txtDesc.Text = "";

            // Clear file upload using JavaScript
            string script = @"
                removeFile();
                var fileInput = document.querySelector('.file-upload-input');
                if (fileInput) fileInput.value = '';
            ";
            ClientScript.RegisterStartupScript(this.GetType(), "ClearFile", script, true);
        }
    }
}