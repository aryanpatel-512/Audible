<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddBook.aspx.cs" Inherits="Audible.Admin.AddBook" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Add New Book · Admin Panel</title>

    <!-- Fonts & Icons -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="crossorigin" />
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@24,400,1,0" />

    <style>
        /* ============================================================
           RESET & ROOT
        ============================================================ */
        *, *::before, *::after {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --gold:        #e8b97e;
            --gold-light:  #f5d5a8;
            --gold-dark:   #b8885a;
            --gold-glow:   rgba(232, 185, 126, 0.35);
            --bg-deep:     #0c0c0e;
            --bg-card:     rgba(255,255,255,0.04);
            --bg-card-h:   rgba(255,255,255,0.07);
            --border:      rgba(255,255,255,0.07);
            --border-gold: rgba(232,185,126,0.25);
            --text-primary:#f5f5f5;
            --text-muted:  rgba(255,255,255,0.5);
            --text-dim:    rgba(255,255,255,0.3);
            --purple:      #a78bfa;
            --blue:        #60a5fa;
            --pink:        #f472b6;
            --teal:        #34d399;
            --red:         #f87171;
            --green:       #34d399;
            --yellow:      #fbbf24;
            --orange:      #fb923c;
            --radius-xl:   24px;
            --radius-2xl:  32px;
            --radius-pill: 999px;
            --shadow-card: 0 20px 60px -15px rgba(0,0,0,0.7);
            --shadow-glow: 0 0 40px rgba(232,185,126,0.2);
            --transition:  cubic-bezier(0.23,1,0.32,1);
        }

        html { scroll-behavior: smooth; }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg-deep);
            color: var(--text-primary);
            min-height: 100vh;
            overflow-x: hidden;
            line-height: 1.6;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }

        /* Background mesh */
        .bg-mesh {
            position: fixed;
            inset: 0;
            z-index: 0;
            pointer-events: none;
            background:
                radial-gradient(ellipse 80% 60% at 20% 10%,  rgba(120,60,200,0.12) 0%, transparent 60%),
                radial-gradient(ellipse 60% 50% at 80% 80%,  rgba(232,185,126,0.10) 0%, transparent 55%),
                radial-gradient(ellipse 50% 70% at 50% 50%,  rgba(20,20,40,0.95)   0%, transparent 100%),
                var(--bg-deep);
        }

        #particle-canvas {
            position: fixed;
            inset: 0;
            z-index: 0;
            pointer-events: none;
            opacity: 0.5;
        }

        #form1 {
            position: relative;
            z-index: 10;
            width: 100%;
            max-width: 1000px;
            margin: 0 auto;
        }

        /* Scrollbar */
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: rgba(255,255,255,0.04); }
        ::-webkit-scrollbar-thumb { background: var(--gold-dark); border-radius: 10px; }

        /* ============================================================
           ADMIN NAVBAR
        ============================================================ */
        .admin-nav {
            position: sticky;
            top: 0;
            z-index: 999;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 1rem 2rem;
            background: rgba(12,12,14,0.95);
            backdrop-filter: blur(28px) saturate(180%);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            margin-bottom: 2rem;
            width: 100%;
        }

        .admin-nav-brand {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
        }

        .admin-nav-logo {
            width: 42px;
            height: 42px;
            border-radius: 14px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 0 20px var(--gold-glow);
        }

        .admin-nav-logo .material-symbols-rounded {
            font-size: 1.5rem;
            color: #fff;
        }

        .admin-nav-brand span {
            font-family: 'Syne', sans-serif;
            font-size: 1.5rem;
            font-weight: 800;
            letter-spacing: -0.03em;
            background: linear-gradient(90deg, #fff 0%, var(--gold) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .admin-badge {
            padding: 0.3rem 1rem;
            background: rgba(232,185,126,0.1);
            border: 1px solid var(--border-gold);
            border-radius: var(--radius-pill);
            color: var(--gold);
            font-size: 0.8rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .admin-nav-links {
            display: flex;
            align-items: center;
            gap: 1.5rem;
        }

        .admin-nav-links a {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 500;
            transition: color 0.3s;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .admin-nav-links a:hover {
            color: var(--gold);
        }

        .admin-nav-links a.active {
            color: var(--gold);
        }

        /* ============================================================
           MAIN ADMIN CARD
        ============================================================ */
        .admin-card {
            background: rgba(255,255,255,0.02);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            padding: 2.5rem;
            backdrop-filter: blur(20px);
            box-shadow: var(--shadow-card);
            width: 100%;
        }

        .admin-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 2.5rem;
            padding-bottom: 1.5rem;
            border-bottom: 1px solid var(--border);
        }

        .admin-header h2 {
            font-family: 'Syne', sans-serif;
            font-size: 2.2rem;
            font-weight: 800;
            letter-spacing: -0.03em;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .admin-header h2 .material-symbols-rounded {
            color: var(--gold);
            font-size: 2.5rem;
        }

        .admin-header-badge {
            padding: 0.5rem 1.5rem;
            background: rgba(52,211,153,0.1);
            border: 1px solid rgba(52,211,153,0.2);
            border-radius: var(--radius-pill);
            color: var(--teal);
            font-size: 0.9rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        /* ============================================================
           FORM LAYOUT
        ============================================================ */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.5rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        .form-label {
            display: block;
            margin-bottom: 0.6rem;
            color: var(--text-muted);
            font-size: 0.9rem;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .input-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-icon {
            position: absolute;
            left: 1rem;
            color: var(--text-dim);
            display: flex;
            align-items: center;
            justify-content: center;
            transition: color 0.3s;
        }

        .input-icon .material-symbols-rounded {
            font-size: 1.2rem;
        }

        .form-control {
            width: 100%;
            padding: 1rem 1rem 1rem 3rem;
            background: rgba(0,0,0,0.3);
            border: 1px solid var(--border);
            border-radius: var(--radius-pill);
            color: var(--text-primary);
            font-size: 0.95rem;
            font-family: 'Inter', sans-serif;
            transition: all 0.3s var(--transition);
            outline: none;
        }

        .form-control:hover {
            border-color: var(--border-gold);
        }

        .form-control:focus {
            border-color: var(--gold);
            box-shadow: 0 0 0 4px rgba(232,185,126,0.1);
            background: rgba(0,0,0,0.4);
        }

        .form-control::placeholder {
            color: var(--text-dim);
            font-size: 0.9rem;
        }

        /* Textarea specific */
        textarea.form-control {
            border-radius: var(--radius-xl);
            padding: 1rem;
            min-height: 120px;
            resize: vertical;
        }

        /* File Upload Styling */
        .file-upload-area {
            position: relative;
            border: 2px dashed var(--border-gold);
            border-radius: var(--radius-xl);
            padding: 2rem;
            text-align: center;
            background: rgba(232,185,126,0.02);
            transition: all 0.3s;
            cursor: pointer;
        }

        .file-upload-area:hover {
            border-color: var(--gold);
            background: rgba(232,185,126,0.05);
        }

        .file-upload-icon {
            font-size: 3rem;
            color: var(--gold);
            margin-bottom: 1rem;
        }

        .file-upload-text {
            color: var(--text-muted);
            font-size: 0.95rem;
            margin-bottom: 0.5rem;
        }

        .file-upload-hint {
            color: var(--text-dim);
            font-size: 0.8rem;
        }

        .file-upload-input {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            opacity: 0;
            cursor: pointer;
        }

        .selected-file {
            margin-top: 1rem;
            padding: 0.8rem;
            background: rgba(52,211,153,0.1);
            border: 1px solid rgba(52,211,153,0.2);
            border-radius: var(--radius-pill);
            color: var(--teal);
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .selected-file .remove-file {
            cursor: pointer;
            color: var(--red);
        }

        /* Category Pills */
        .category-pills {
            display: flex;
            flex-wrap: wrap;
            gap: 0.8rem;
            margin-top: 0.5rem;
        }

        .category-pill {
            padding: 0.5rem 1.2rem;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-pill);
            color: var(--text-muted);
            font-size: 0.9rem;
            cursor: pointer;
            transition: all 0.3s;
        }

        .category-pill:hover {
            border-color: var(--border-gold);
            color: var(--gold);
        }

        .category-pill.selected {
            background: var(--gold);
            border-color: var(--gold);
            color: #1a0f00;
        }

        /* Price Input Group */
        .price-input-group {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .currency-symbol {
            padding: 1rem 1.5rem;
            background: rgba(232,185,126,0.1);
            border: 1px solid var(--border-gold);
            border-radius: var(--radius-pill);
            color: var(--gold);
            font-weight: 600;
        }

        /* Image Preview */
        .image-preview {
            margin-top: 1rem;
            border-radius: var(--radius-xl);
            overflow: hidden;
            max-width: 200px;
            border: 1px solid var(--border);
            display: none;
        }

        .image-preview img {
            width: 100%;
            height: auto;
            display: block;
        }

        /* Form Row for small fields */
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }

        /* Submit Button */
        .form-actions {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-top: 2.5rem;
            padding-top: 2rem;
            border-top: 1px solid var(--border);
        }

        .btn-submit {
            padding: 1.2rem 2.5rem;
            border-radius: var(--radius-pill);
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            border: none;
            color: #1a0f00;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s var(--transition);
            box-shadow: 0 10px 30px var(--gold-glow);
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 20px 40px var(--gold-glow);
        }

        .btn-submit .material-symbols-rounded {
            font-size: 1.2rem;
        }

        .btn-reset {
            padding: 1.2rem 2.5rem;
            border-radius: var(--radius-pill);
            background: transparent;
            border: 1px solid var(--border);
            color: var(--text-muted);
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-reset:hover {
            border-color: var(--border-gold);
            color: var(--gold);
        }

        /* Message Label */
        .message-container {
            margin: 1.5rem 0;
            padding: 1rem 1.5rem;
            border-radius: var(--radius-pill);
            background: rgba(52,211,153,0.1);
            border: 1px solid rgba(52,211,153,0.2);
            color: var(--teal);
            font-size: 0.95rem;
            display: flex;
            align-items: center;
            gap: 10px;
            animation: slideDown 0.3s ease;
        }

        .message-container.error {
            background: rgba(248,113,113,0.1);
            border-color: rgba(248,113,113,0.2);
            color: var(--red);
        }

        .message-container.warning {
            background: rgba(251,191,36,0.1);
            border-color: rgba(251,191,36,0.2);
            color: var(--yellow);
        }

        .message-container .material-symbols-rounded {
            font-size: 1.1rem;
        }

        /* Floating orbs */
        .orb {
            position: absolute;
            border-radius: 50%;
            background: radial-gradient(circle at 30% 30%, 
                rgba(232,185,126,0.2), 
                rgba(232,185,126,0.05));
            filter: blur(60px);
            z-index: 1;
            pointer-events: none;
        }

        .orb-1 {
            width: 400px;
            height: 400px;
            top: -200px;
            right: -200px;
            animation: float 10s ease-in-out infinite;
        }

        .orb-2 {
            width: 300px;
            height: 300px;
            bottom: -150px;
            left: -150px;
            background: radial-gradient(circle at 70% 70%, 
                rgba(167,139,250,0.15), 
                rgba(167,139,250,0.05));
            animation: float 15s ease-in-out infinite reverse;
        }

        @keyframes float {
            0%, 100% { transform: translate(0, 0) scale(1); }
            50% { transform: translate(30px, 20px) scale(1.1); }
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* ============================================================
           RESPONSIVE
        ============================================================ */
        @media (max-width: 768px) {
            body { padding: 1rem; }
            
            .admin-card { padding: 1.5rem; }
            
            .form-grid {
                grid-template-columns: 1fr;
            }
            
            .admin-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 1rem;
            }
            
            .form-actions {
                flex-direction: column;
            }
            
            .btn-submit, .btn-reset {
                width: 100%;
                justify-content: center;
            }
            
            .admin-nav-links {
                display: none;
            }
        }
    </style>
</head>
<body>
    <!-- Background layers -->
    <div class="bg-mesh"></div>
    <canvas id="particle-canvas"></canvas>

    <!-- Floating orbs -->
    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>

    <form id="form1" runat="server" enctype="multipart/form-data">
        <!-- Admin Navigation -->
        <nav class="admin-nav">
            <a href="../Home.aspx" class="admin-nav-brand">
                <span>Audible</span>
                <span class="admin-badge">
                    <span class="material-symbols-rounded">admin_panel</span>
                </span>
            </a>

            <div class="admin-nav-links">
                <a href="AddBook.aspx" class="active">
                    <span class="material-symbols-rounded">add_circle</span>
                    Add Book
                </a>
                <a href="ManageBooks.aspx">
                    <span class="material-symbols-rounded">menu_book</span>
                    Manage Books
                </a>
                <a href="AdminLogin.aspx">
                    <span class="material-symbols-rounded">logout</span>
                    Logout
                </a>
            </div>
        </nav>

        <!-- Main Admin Card -->
        <div class="admin-card">
            <div class="admin-header">
                <h2>
                    <span class="material-symbols-rounded">add_circle</span>
                    Add New Book
                </h2>
                <div class="admin-header-badge">
                    <span class="material-symbols-rounded">inventory</span>
                    Total Books: <asp:Label ID="lblTotalBooks" runat="server" Text="0"></asp:Label>
                </div>
            </div>

            <!-- Message Display -->
            <asp:Label ID="lblMsg" runat="server" Visible="false">
                <div class="message-container" id="messageContainer">
                    <span class="material-symbols-rounded" id="messageIcon">check_circle</span>
                    <asp:Label ID="lblMessageText" runat="server"></asp:Label>
                </div>
            </asp:Label>

            <!-- Form Grid -->
            <div class="form-grid">
                <!-- Title -->
                <div class="form-group">
                    <label class="form-label">Book Title *</label>
                    <div class="input-wrapper">
                        <span class="input-icon">
                            <span class="material-symbols-rounded">menu_book</span>
                        </span>
                        <asp:TextBox ID="txtTitle" runat="server" 
                            CssClass="form-control" 
                            placeholder="Enter book title"
                            MaxLength="100"></asp:TextBox>
                    </div>
                </div>

                <!-- Author -->
                <div class="form-group">
                    <label class="form-label">Author Name *</label>
                    <div class="input-wrapper">
                        <span class="input-icon">
                            <span class="material-symbols-rounded">person</span>
                        </span>
                        <asp:TextBox ID="txtAuthor" runat="server" 
                            CssClass="form-control" 
                            placeholder="Enter author name"
                            MaxLength="50"></asp:TextBox>
                    </div>
                </div>

                <!-- Price -->
                <div class="form-group">
                    <label class="form-label">Price (₹) *</label>
                    <div class="price-input-group">
                        <span class="currency-symbol">₹</span>
                        <asp:TextBox ID="txtPrice" runat="server" 
                            CssClass="form-control" 
                            placeholder="Enter price"
                            TextMode="Number"
                            min="0"></asp:TextBox>
                    </div>
                </div>

                <!-- Category -->
                <div class="form-group">
                    <label class="form-label">Category *</label>
                    <div class="input-wrapper">
                        <span class="input-icon">
                            <span class="material-symbols-rounded">category</span>
                        </span>
                        <asp:TextBox ID="txtCategory" runat="server" 
                            CssClass="form-control" 
                            placeholder="Enter category"
                            ClientIDMode="Static"></asp:TextBox>
                    </div>
                    <div class="category-pills">
                        <span class="category-pill" onclick="selectCategory('Fiction')">Fiction</span>
                        <span class="category-pill" onclick="selectCategory('Non-Fiction')">Non-Fiction</span>
                        <span class="category-pill" onclick="selectCategory('Science Fiction')">Sci-Fi</span>
                        <span class="category-pill" onclick="selectCategory('Mystery')">Mystery</span>
                        <span class="category-pill" onclick="selectCategory('Romance')">Romance</span>
                        <span class="category-pill" onclick="selectCategory('Biography')">Biography</span>
                        <span class="category-pill" onclick="selectCategory('Self-Help')">Self-Help</span>
                    </div>
                </div>

                <!-- Description - Full Width -->
                <div class="form-group full-width">
                    <label class="form-label">Description</label>
                    <asp:TextBox ID="txtDesc" runat="server" 
                        CssClass="form-control" 
                        TextMode="MultiLine"
                        Rows="4"
                        placeholder="Enter book description (max 200 characters)"
                        MaxLength="200"></asp:TextBox>
                </div>

                <!-- Book Cover Image Upload - Full Width -->
                <div class="form-group full-width">
                    <label class="form-label">Book Cover Image *</label>
                    <div class="file-upload-area" id="fileUploadArea">
                        <div class="file-upload-icon">
                            <span class="material-symbols-rounded">cloud_upload</span>
                        </div>
                        <div class="file-upload-text">
                            Drag & drop or click to upload
                        </div>
                        <div class="file-upload-hint">
                            Supports: JPG, PNG, GIF (Max 5MB)
                        </div>
                        <asp:FileUpload ID="fileImage" runat="server" 
                            CssClass="file-upload-input"
                            accept=".jpg,.jpeg,.png,.gif"
                            onchange="previewImage(this)" />
                    </div>
                    
                    <!-- Selected file display -->
                    <div class="selected-file" id="selectedFile" style="display: none;">
                        <span id="fileName"></span>
                        <span class="remove-file material-symbols-rounded" onclick="removeFile()">close</span>
                    </div>

                    <!-- Image Preview -->
                    <div class="image-preview" id="imagePreview">
                        <img id="previewImg" src="#" alt="Preview" />
                    </div>
                </div>
            </div>

            <!-- Form Actions -->
            <div class="form-actions">
                <asp:Button ID="btnAdd" runat="server" 
                    Text="Add Book"
                    CssClass="btn-submit"
                    OnClick="btnAdd_Click"
                    OnClientClick="return validateForm()" />
                
                <button type="button" class="btn-reset" onclick="resetForm()">
                    <span class="material-symbols-rounded">refresh</span>
                    Reset Form
                </button>

                <a href="ManageBooks.aspx" class="btn-reset" style="text-decoration: none; margin-left: auto;">
                    <span class="material-symbols-rounded">arrow_back</span>
                    Back to List
                </a>
            </div>
        </div>
    </form>

    <!-- ============================================================
         JAVASCRIPT
    ============================================================ -->
    <script>
        // Category pill selection
        function selectCategory(category) {
            const input = document.getElementById('txtCategory');
            if (input) {
                input.value = category;

                // Highlight selected pill
                document.querySelectorAll('.category-pill').forEach(pill => {
                    if (pill.textContent === category) {
                        pill.classList.add('selected');
                    } else {
                        pill.classList.remove('selected');
                    }
                });
            }
        }

        // Image preview
        function previewImage(input) {
            const preview = document.getElementById('imagePreview');
            const previewImg = document.getElementById('previewImg');
            const selectedFile = document.getElementById('selectedFile');
            const fileName = document.getElementById('fileName');

            if (input.files && input.files[0]) {
                const file = input.files[0];

                // Check file size (5MB limit)
                if (file.size > 5 * 1024 * 1024) {
                    alert('File size must be less than 5MB');
                    input.value = '';
                    return;
                }

                // Check file type
                if (!file.type.match('image.*')) {
                    alert('Please select an image file');
                    input.value = '';
                    return;
                }

                const reader = new FileReader();

                reader.onload = function (e) {
                    previewImg.src = e.target.result;
                    preview.style.display = 'block';
                    fileName.textContent = file.name;
                    selectedFile.style.display = 'flex';
                }

                reader.readAsDataURL(file);
            }
        }

        // Remove selected file
        function removeFile() {
            const fileInput = document.querySelector('.file-upload-input');
            const preview = document.getElementById('imagePreview');
            const selectedFile = document.getElementById('selectedFile');

            if (fileInput) {
                fileInput.value = '';
            }
            preview.style.display = 'none';
            selectedFile.style.display = 'none';
            if (document.getElementById('previewImg')) {
                document.getElementById('previewImg').src = '#';
            }
        }

        // Form validation
        function validateForm() {
            const title = document.getElementById('<%= txtTitle.ClientID %>');
            const author = document.getElementById('<%= txtAuthor.ClientID %>');
            const price = document.getElementById('<%= txtPrice.ClientID %>');
            const category = document.getElementById('txtCategory');
            const file = document.getElementById('<%= fileImage.ClientID %>');
            
            let isValid = true;
            let errorMessage = '';

            // Reset border colors
            title.style.borderColor = '';
            author.style.borderColor = '';
            price.style.borderColor = '';
            category.style.borderColor = '';
            document.getElementById('fileUploadArea').style.borderColor = '';

            if (!title.value.trim()) {
                errorMessage += '• Title is required\n';
                isValid = false;
                title.style.borderColor = 'var(--red)';
            }

            if (!author.value.trim()) {
                errorMessage += '• Author is required\n';
                isValid = false;
                author.style.borderColor = 'var(--red)';
            }

            if (!price.value || parseInt(price.value) <= 0) {
                errorMessage += '• Valid price is required\n';
                isValid = false;
                price.style.borderColor = 'var(--red)';
            }

            if (!category.value.trim()) {
                errorMessage += '• Category is required\n';
                isValid = false;
                category.style.borderColor = 'var(--red)';
            }

            if (!file.value) {
                errorMessage += '• Book cover image is required\n';
                isValid = false;
                document.getElementById('fileUploadArea').style.borderColor = 'var(--red)';
            }

            if (!isValid) {
                alert('Please fix the following errors:\n' + errorMessage);
                return false;
            }

            return true;
        }

        // Reset form
        function resetForm() {
            if (confirm('Are you sure you want to reset the form?')) {
                const form = document.getElementById('form1');
                form.reset();
                removeFile();
                
                // Reset category pills
                document.querySelectorAll('.category-pill').forEach(pill => {
                    pill.classList.remove('selected');
                });
                
                // Reset border colors
                const inputs = document.querySelectorAll('.form-control');
                inputs.forEach(input => {
                    input.style.borderColor = '';
                });
                
                alert('Form reset successfully');
            }
        }

        // Add animation styles
        const style = document.createElement('style');
        style.textContent = `
            @keyframes slideIn {
                from { transform: translateX(100%); opacity: 0; }
                to { transform: translateX(0); opacity: 1; }
            }
            @keyframes slideOut {
                from { transform: translateX(0); opacity: 1; }
                to { transform: translateX(100%); opacity: 0; }
            }
        `;
        document.head.appendChild(style);

        // Particle canvas background
        (function () {
            const canvas = document.getElementById('particle-canvas');
            if (!canvas) return;
            
            const ctx = canvas.getContext('2d');
            let W, H, particles = [];

            function resize() {
                W = canvas.width = window.innerWidth;
                H = canvas.height = window.innerHeight;
            }

            function Particle() {
                this.reset();
            }

            Particle.prototype.reset = function () {
                this.x = Math.random() * W;
                this.y = Math.random() * H;
                this.r = Math.random() * 1.5 + 0.3;
                this.vx = (Math.random() - 0.5) * 0.3;
                this.vy = (Math.random() - 0.5) * 0.3;
                this.a = Math.random() * 0.5 + 0.1;
                this.gold = Math.random() > 0.5;
            };

            Particle.prototype.update = function () {
                this.x += this.vx;
                this.y += this.vy;
                if (this.x < 0 || this.x > W || this.y < 0 || this.y > H) this.reset();
            };

            Particle.prototype.draw = function () {
                ctx.beginPath();
                ctx.arc(this.x, this.y, this.r, 0, Math.PI * 2);
                ctx.fillStyle = this.gold
                    ? `rgba(232,185,126,${this.a})`
                    : `rgba(167,139,250,${this.a * 0.5})`;
                ctx.fill();
            };

            function init() {
                resize();
                particles = Array.from({ length: 80 }, () => new Particle());
            }

            function loop() {
                ctx.clearRect(0, 0, W, H);
                particles.forEach(p => { p.update(); p.draw(); });
                requestAnimationFrame(loop);
            }

            window.addEventListener('resize', () => {
                resize();
                particles.forEach(p => p.reset());
            });

            init();
            loop();
        })();

        // Initialize on page load
        document.addEventListener('DOMContentLoaded', function() {
            // Add drag and drop functionality
            const dropArea = document.getElementById('fileUploadArea');
            
            if (dropArea) {
                ['dragenter', 'dragover', 'dragleave', 'drop'].forEach(eventName => {
                    dropArea.addEventListener(eventName, preventDefaults, false);
                });

                function preventDefaults(e) {
                    e.preventDefault();
                    e.stopPropagation();
                }

                ['dragenter', 'dragover'].forEach(eventName => {
                    dropArea.addEventListener(eventName, highlight, false);
                });

                ['dragleave', 'drop'].forEach(eventName => {
                    dropArea.addEventListener(eventName, unhighlight, false);
                });

                function highlight() {
                    dropArea.style.borderColor = 'var(--gold)';
                    dropArea.style.background = 'rgba(232,185,126,0.1)';
                }

                function unhighlight() {
                    dropArea.style.borderColor = '';
                    dropArea.style.background = '';
                }

                dropArea.addEventListener('drop', handleDrop, false);

                function handleDrop(e) {
                    const dt = e.dataTransfer;
                    const files = dt.files;
                    const fileInput = document.getElementById('<%= fileImage.ClientID %>');

                    if (files.length > 0) {
                        fileInput.files = files;
                        previewImage(fileInput);
                    }
                }
            }
        });
    </script>
</body>
</html>