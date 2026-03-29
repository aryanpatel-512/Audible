<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="Audible.Admin.AdminLogin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=yes" />
    <title>Admin Login · Audible Premium</title>

    <!-- Fonts & Icons -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="crossorigin" />
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@20..48,100..700,0,1" />

    <style>
        /* ============================================================
           RESET & ROOT
        ============================================================ */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --gold: #e8b97e;
            --gold-light: #f5d5a8;
            --gold-dark: #b8885a;
            --gold-glow: rgba(232, 185, 126, 0.35);
            --bg-deep: #0c0c0e;
            --bg-card: rgba(255, 255, 255, 0.04);
            --bg-card-h: rgba(255, 255, 255, 0.07);
            --border: rgba(255, 255, 255, 0.07);
            --border-gold: rgba(232, 185, 126, 0.25);
            --text-primary: #f5f5f5;
            --text-muted: rgba(255, 255, 255, 0.5);
            --text-dim: rgba(255, 255, 255, 0.3);
            --admin-red: #dc2626;
            --admin-red-dark: #b91c1c;
            --admin-red-light: #ef4444;
            --admin-red-glow: rgba(220, 38, 38, 0.3);
            --radius-pill: 9999px;
            --radius-xl: 24px;
            --radius-2xl: 32px;
            --shadow-card: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            --transition: 0.3s ease;
        }

        html {
            height: 100%;
            scroll-behavior: smooth;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg-deep);
            color: var(--text-primary);
            min-height: 100vh;
            height: 100%;
            overflow-x: hidden;
            line-height: 1.5;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1rem;
        }

        /* Animated Background - KEEPING IT SIMPLE */
        .bg-gradient {
            position: fixed;
            inset: 0;
            z-index: 0;
            background: radial-gradient(circle at 20% 20%, rgba(220, 38, 38, 0.15) 0%, transparent 40%),
                        radial-gradient(circle at 80% 80%, rgba(232, 185, 126, 0.1) 0%, transparent 40%),
                        var(--bg-deep);
        }

        #form1 {
            position: relative;
            z-index: 10;
            width: 100%;
            max-width: 440px;
            margin: 0 auto;
        }

        /* ============================================================
           ADMIN LOGIN CARD
        ============================================================ */
        .admin-card {
            background: rgba(18, 18, 20, 0.8);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid rgba(220, 38, 38, 0.2);
            border-radius: var(--radius-2xl);
            padding: 2.5rem 2rem;
            box-shadow: 0 30px 60px -15px rgba(0, 0, 0, 0.8);
            width: 100%;
        }

        /* Card Header */
        .card-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .admin-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 1.5rem;
            background: linear-gradient(135deg, var(--admin-red), var(--admin-red-dark));
            border-radius: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 10px 30px var(--admin-red-glow);
        }

        .admin-icon .material-symbols-rounded {
            font-size: 3rem;
            color: white;
        }

        .card-header h2 {
            font-family: 'Syne', sans-serif;
            font-size: 2.2rem;
            font-weight: 800;
            letter-spacing: -0.02em;
            margin-bottom: 0.25rem;
        }

        .card-header h2 span {
            color: var(--admin-red);
        }

        .card-header p {
            color: var(--text-muted);
            font-size: 0.95rem;
        }

        /* Security Badge */
        .security-badge {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
            margin-bottom: 2rem;
            padding: 0.6rem 1rem;
            background: rgba(220, 38, 38, 0.08);
            border: 1px solid rgba(220, 38, 38, 0.15);
            border-radius: var(--radius-pill);
            color: var(--text-muted);
            font-size: 0.85rem;
        }

        .security-badge .material-symbols-rounded {
            font-size: 1rem;
            color: var(--admin-red);
        }

        /* Form Groups */
        .form-group {
            margin-bottom: 1.5rem;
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
            z-index: 1;
        }

        .input-icon .material-symbols-rounded {
            font-size: 1.2rem;
        }

        .form-control {
            width: 100%;
            height: 52px;
            padding: 0 1rem 0 3rem;
            background: rgba(0, 0, 0, 0.4);
            border: 1px solid var(--border);
            border-radius: var(--radius-pill);
            color: var(--text-primary);
            font-size: 0.95rem;
            font-family: 'Inter', sans-serif;
            transition: all var(--transition);
            outline: none;
        }

        .form-control:hover {
            border-color: var(--admin-red);
        }

        .form-control:focus {
            border-color: var(--admin-red);
            box-shadow: 0 0 0 4px rgba(220, 38, 38, 0.1);
            background: rgba(0, 0, 0, 0.5);
        }

        .form-control::placeholder {
            color: var(--text-dim);
            font-size: 0.9rem;
        }

        /* Password Toggle */
        .password-toggle {
            position: absolute;
            right: 1rem;
            color: var(--text-dim);
            cursor: pointer;
            z-index: 2;
            background: transparent;
            border: none;
            padding: 0;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .password-toggle:hover {
            color: var(--admin-red);
        }

        .password-toggle .material-symbols-rounded {
            font-size: 1.2rem;
        }

        /* Form Options */
        .form-options {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin: 1.5rem 0;
        }

        .checkbox-wrapper {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            cursor: pointer;
        }

        .checkbox-wrapper input {
            display: none;
        }

        .checkbox-custom {
            width: 18px;
            height: 18px;
            border-radius: 4px;
            border: 1px solid var(--border);
            background: rgba(0, 0, 0, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .checkbox-wrapper input:checked + .checkbox-custom {
            background: var(--admin-red);
            border-color: var(--admin-red);
        }

        .checkbox-wrapper input:checked + .checkbox-custom::after {
            content: '✓';
            color: white;
            font-size: 0.8rem;
            font-weight: 700;
        }

        .checkbox-label {
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        .forgot-link {
            color: var(--admin-red);
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 500;
            background: none;
            border: none;
            cursor: pointer;
        }

        .forgot-link:hover {
            color: var(--gold);
        }

        /* Login Button */
        .btn-login {
            width: 100%;
            height: 52px;
            border-radius: var(--radius-pill);
            background: linear-gradient(135deg, var(--admin-red), var(--admin-red-dark));
            border: none;
            color: white;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all var(--transition);
            box-shadow: 0 10px 20px -5px var(--admin-red-glow);
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 30px -5px var(--admin-red-glow);
        }

        .btn-login:active {
            transform: translateY(0);
        }

        /* Message Label - KEEPING YOUR EXACT LOGIC */
        .message-label {
            margin-top: 1.5rem;
            padding: 0.75rem 1rem;
            border-radius: var(--radius-pill);
            font-size: 0.9rem;
            display: block;
            text-align: center;
        }

        .message-label.error {
            background: rgba(220, 38, 38, 0.1);
            border: 1px solid rgba(220, 38, 38, 0.2);
            color: #fca5a5;
        }

        /* Demo Hint */
        .demo-hint {
            margin-top: 1.5rem;
            padding: 1rem;
            background: rgba(255, 255, 255, 0.02);
            border: 1px solid var(--border);
            border-radius: var(--radius-xl);
        }

        .demo-hint p {
            color: var(--text-muted);
            font-size: 0.85rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            margin-bottom: 0.5rem;
        }

        .demo-hint p:last-child {
            margin-bottom: 0;
        }

        .demo-hint code {
            background: rgba(220, 38, 38, 0.1);
            color: var(--admin-red);
            padding: 0.2rem 0.5rem;
            border-radius: 4px;
            font-family: 'Monaco', 'Menlo', monospace;
            font-size: 0.8rem;
        }

        .demo-hint .material-symbols-rounded {
            color: var(--admin-red);
            font-size: 1rem;
        }

        /* Footer */
        .login-footer {
            margin-top: 2rem;
            text-align: center;
            color: var(--text-dim);
            font-size: 0.8rem;
        }

        .login-footer a {
            color: var(--admin-red);
            text-decoration: none;
        }

        .login-footer a:hover {
            color: var(--gold);
        }

        /* ============================================================
           RESPONSIVE DESIGN
        ============================================================ */
        @media (max-width: 480px) {
            body {
                padding: 0.5rem;
            }

            .admin-card {
                padding: 1.5rem 1.25rem;
                border-radius: var(--radius-xl);
            }

            .admin-icon {
                width: 60px;
                height: 60px;
                border-radius: 20px;
                margin-bottom: 1rem;
            }

            .admin-icon .material-symbols-rounded {
                font-size: 2.2rem;
            }

            .card-header h2 {
                font-size: 1.8rem;
            }

            .card-header p {
                font-size: 0.85rem;
            }

            .security-badge {
                padding: 0.4rem 0.8rem;
                font-size: 0.75rem;
                margin-bottom: 1.5rem;
            }

            .form-control {
                height: 48px;
                font-size: 0.9rem;
            }

            .btn-login {
                height: 48px;
                font-size: 0.95rem;
            }

            .form-options {
                flex-direction: column;
                align-items: flex-start;
                gap: 0.75rem;
                margin: 1rem 0;
            }

            .checkbox-label {
                font-size: 0.85rem;
            }

            .forgot-link {
                font-size: 0.85rem;
            }

            .demo-hint {
                padding: 0.75rem;
                margin-top: 1rem;
            }
        }

        /* Small phones */
        @media (max-width: 360px) {
            .admin-card {
                padding: 1.25rem 1rem;
            }

            .card-header h2 {
                font-size: 1.5rem;
            }

            .security-badge {
                flex-wrap: wrap;
                text-align: center;
            }
        }
    </style>
</head>
<body>
    <!-- Simple Animated Background -->
    <div class="bg-gradient"></div>

    <form id="form1" runat="server">
        <!-- Main Login Card -->
        <div class="admin-card">
            <div class="card-header">
                <div class="admin-icon">
                    <span class="material-symbols-rounded">admin_panel_settings</span>
                </div>
                <h2>Admin <span>Portal</span></h2>
                <p>Secure administrator access only</p>
            </div>

            <!-- Security Badge -->
            <div class="security-badge">
                <span class="material-symbols-rounded">verified</span>
                <span>Secure Admin Login</span>
                <span class="material-symbols-rounded">lock</span>
            </div>

            <!-- Username Field - KEEPING YOUR EXACT CONTROL -->
            <div class="form-group">
                <div class="input-wrapper">
                    <span class="input-icon">
                        <span class="material-symbols-rounded">person</span>
                    </span>
                    <asp:TextBox ID="txtUser" runat="server"
                        CssClass="form-control"
                        placeholder="Username">
                    </asp:TextBox>
                </div>
            </div>

            <!-- Password Field - KEEPING YOUR EXACT CONTROL -->
            <div class="form-group">
                <div class="input-wrapper">
                    <span class="input-icon">
                        <span class="material-symbols-rounded">lock</span>
                    </span>
                    <asp:TextBox ID="txtPass" runat="server"
                        CssClass="form-control"
                        TextMode="Password"
                        placeholder="Password">
                    </asp:TextBox>
                    <button type="button" class="password-toggle" onclick="togglePassword()" id="togglePasswordBtn">
                        <span class="material-symbols-rounded">visibility</span>
                    </button>
                </div>
            </div>

            <!-- Form Options (Optional - can remove if not needed) -->
            <div class="form-options">
                <label class="checkbox-wrapper">
                    <asp:CheckBox ID="chkRemember" runat="server" />
                    <span class="checkbox-custom"></span>
                    <span class="checkbox-label">Remember me</span>
                </label>

                <button type="button" class="forgot-link" onclick="showHint()">
                    Need help?
                </button>
            </div>

            <!-- Login Button - KEEPING YOUR EXACT BUTTON AND OnClick -->
            <asp:Button ID="btnLogin" runat="server"
                Text="Login"
                CssClass="btn-login"
                OnClick="btnLogin_Click" />

            <!-- Message Label - KEEPING YOUR EXACT LABEL -->
            <asp:Label ID="lblMsg" runat="server" 
                CssClass="message-label error"
                ForeColor="" Visible="false"></asp:Label>

            <!-- Demo Hint -->
            <div class="demo-hint">
                <p>
                    <span class="material-symbols-rounded">info</span>
                    <span>Demo: admin / admin123</span>
                </p>
                <p>
                    <span class="material-symbols-rounded">security</span>
                    <span>All activities are logged</span>
                </p>
            </div>

            <!-- Footer -->
            <div class="login-footer">
                &copy; 2025 Audible Premium. <a href="../Home.aspx">Return to Home</a>
            </div>
        </div>
    </form>

    <!-- Simple JavaScript - ONLY FOR UI ENHANCEMENTS -->
    <script>
        // Password visibility toggle (UI only)
        function togglePassword() {
            var passwordField = document.getElementById('<%= txtPass.ClientID %>');
            var toggleBtn = document.getElementById('togglePasswordBtn');
            var icon = toggleBtn.querySelector('.material-symbols-rounded');
            
            if (passwordField.type === 'password') {
                passwordField.type = 'text';
                icon.textContent = 'visibility_off';
            } else {
                passwordField.type = 'password';
                icon.textContent = 'visibility';
            }
        }

        // Show hint (UI only)
        function showHint() {
            alert('Demo credentials:\nUsername: admin\nPassword: admin123');
        }

        // Handle enter key (optional UI enhancement)
        document.addEventListener('DOMContentLoaded', function() {
            var form = document.getElementById('form1');
            if (form) {
                form.addEventListener('keypress', function(e) {
                    if (e.key === 'Enter') {
                        e.preventDefault();
                        document.getElementById('<%= btnLogin.ClientID %>').click();
                    }
                });
            }
        });
    </script>
</body>
</html>