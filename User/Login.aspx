<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Audible.User.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Welcome Back · Audible Premium</title>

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
            --radius-xl:   24px;
            --radius-2xl:  32px;
            --radius-pill: 999px;
            --shadow-card: 0 20px 60px -15px rgba(0,0,0,0.7);
            --shadow-glow: 0 0 40px rgba(232,185,126,0.2);
            --transition:  cubic-bezier(0.23,1,0.32,1);
            --error:       #f87171;
            --success:     #34d399;
            --warning:     #fbbf24;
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
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Scrollbar */
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: rgba(255,255,255,0.04); }
        ::-webkit-scrollbar-thumb { background: var(--gold-dark); border-radius: 10px; }

        /* ============================================================
           NAVBAR (minimal for auth pages)
        ============================================================ */
        .auth-nav {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 1.5rem 3rem;
            z-index: 100;
        }

        .auth-nav-brand {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
        }

        .auth-nav-logo {
            width: 42px;
            height: 42px;
            border-radius: 14px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 0 20px var(--gold-glow);
        }

        .auth-nav-logo .material-symbols-rounded {
            font-size: 1.5rem;
            color: #fff;
        }

        .auth-nav-brand span {
            font-family: 'Syne', sans-serif;
            font-size: 1.5rem;
            font-weight: 800;
            letter-spacing: -0.03em;
            background: linear-gradient(90deg, #fff 0%, var(--gold) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .auth-nav-links {
            display: flex;
            align-items: center;
            gap: 2rem;
        }

        .auth-nav-links a {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 0.95rem;
            transition: color 0.3s;
        }

        .auth-nav-links a:hover {
            color: var(--gold);
        }

        .auth-nav-links .btn-outline {
            padding: 0.5rem 1.5rem;
            border: 1px solid var(--border-gold);
            border-radius: var(--radius-pill);
            color: var(--gold);
            font-weight: 600;
        }

        .auth-nav-links .btn-outline:hover {
            background: var(--gold-glow);
            border-color: var(--gold);
        }

        /* ============================================================
           MAIN LOGIN CARD
        ============================================================ */
        .login-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2rem;
            min-height: 650px;
            background: rgba(255,255,255,0.02);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            overflow: hidden;
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            box-shadow: var(--shadow-card);
            margin-top: 80px;
        }

        /* Left Panel - Branding & Welcome */
        .login-brand {
            background: linear-gradient(135deg, 
                rgba(232,185,126,0.1) 0%, 
                rgba(232,185,126,0.02) 100%);
            padding: 3rem;
            display: flex;
            flex-direction: column;
            border-right: 1px solid var(--border);
            position: relative;
            overflow: hidden;
        }

        .brand-content {
            position: relative;
            z-index: 2;
        }

        .welcome-icon {
            width: 80px;
            height: 80px;
            border-radius: 24px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 2rem;
            box-shadow: 0 0 40px var(--gold-glow);
            animation: pulse 3s ease infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }

        .welcome-icon .material-symbols-rounded {
            font-size: 2.8rem;
            color: #1a0f00;
        }

        .welcome-title {
            font-family: 'Syne', sans-serif;
            font-size: 2.5rem;
            font-weight: 800;
            letter-spacing: -0.03em;
            margin-bottom: 1rem;
            line-height: 1.2;
        }

        .welcome-title span {
            color: var(--gold);
            display: block;
        }

        .welcome-text {
            color: var(--text-muted);
            font-size: 1rem;
            line-height: 1.7;
            margin-bottom: 3rem;
        }

        .benefits-list {
            display: flex;
            flex-direction: column;
            gap: 1.2rem;
            margin-bottom: 3rem;
        }

        .benefit-item {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .benefit-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: var(--gold);
            box-shadow: 0 0 10px var(--gold);
        }

        .benefit-text {
            color: var(--text-primary);
            font-size: 0.95rem;
        }

        .benefit-text small {
            color: var(--text-muted);
            font-size: 0.85rem;
            display: block;
            margin-top: 0.2rem;
        }

        .quote-card {
            margin-top: auto;
            padding: 1.5rem;
            background: rgba(0,0,0,0.3);
            border: 1px solid var(--border-gold);
            border-radius: var(--radius-xl);
            position: relative;
        }

        .quote-mark {
            position: absolute;
            top: 0.5rem;
            left: 1rem;
            font-size: 4rem;
            color: rgba(232,185,126,0.1);
            font-family: 'Syne', sans-serif;
            line-height: 1;
        }

        .quote-text {
            font-size: 0.95rem;
            font-style: italic;
            color: var(--text-muted);
            margin-bottom: 1rem;
            position: relative;
            z-index: 1;
        }

        .quote-author {
            display: flex;
            align-items: center;
            gap: 0.8rem;
        }

        .author-avatar {
            width: 36px;
            height: 36px;
            border-radius: 10px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.9rem;
            font-weight: 700;
            color: #1a0f00;
        }

        .author-info {
            font-size: 0.85rem;
        }

        .author-name {
            font-weight: 600;
            color: var(--text-primary);
        }

        .author-title {
            color: var(--text-dim);
            font-size: 0.75rem;
        }

        /* Right Panel - Login Form */
        .login-form-panel {
            padding: 3rem;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-header {
            margin-bottom: 2.5rem;
        }

        .form-header h2 {
            font-family: 'Syne', sans-serif;
            font-size: 2rem;
            font-weight: 800;
            letter-spacing: -0.03em;
            margin-bottom: 0.5rem;
        }

        .form-header p {
            color: var(--text-muted);
            font-size: 0.95rem;
        }

        .form-header p a {
            color: var(--gold);
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s;
        }

        .form-header p a:hover {
            color: var(--gold-light);
            text-decoration: underline;
        }

        /* Social Login */
        .social-login {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .btn-social {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 0.8rem;
            border-radius: var(--radius-pill);
            background: rgba(255,255,255,0.03);
            border: 1px solid var(--border);
            color: var(--text-primary);
            font-size: 0.9rem;
            font-weight: 500;
            text-decoration: none;
            transition: all 0.3s var(--transition);
        }

        .btn-social:hover {
            border-color: var(--border-gold);
            background: rgba(232,185,126,0.05);
            transform: translateY(-2px);
        }

        .btn-social .material-symbols-rounded {
            font-size: 1.1rem;
        }

        .divider {
            position: relative;
            text-align: center;
            margin: 1.5rem 0;
        }

        .divider::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 0;
            right: 0;
            height: 1px;
            background: var(--border);
            z-index: 1;
        }

        .divider span {
            position: relative;
            z-index: 2;
            background: var(--bg-deep);
            padding: 0 1rem;
            color: var(--text-muted);
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* Form Fields */
        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }

        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            color: var(--text-muted);
            font-size: 0.9rem;
            font-weight: 500;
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

        /* Form Options (Remember me + Forgot password) */
        .form-options {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin: 1.5rem 0;
        }

        .remember-checkbox {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            cursor: pointer;
        }

        .remember-checkbox input {
            display: none;
        }

        .checkbox-custom {
            width: 18px;
            height: 18px;
            border-radius: 5px;
            border: 1px solid var(--border);
            background: rgba(0,0,0,0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s;
        }

        .remember-checkbox input:checked + .checkbox-custom {
            background: var(--gold);
            border-color: var(--gold);
        }

        .remember-checkbox input:checked + .checkbox-custom::after {
            content: '✓';
            color: #1a0f00;
            font-size: 0.8rem;
            font-weight: 700;
        }

        .checkbox-label {
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        .forgot-link {
            color: var(--gold);
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 500;
            transition: color 0.3s;
        }

        .forgot-link:hover {
            color: var(--gold-light);
            text-decoration: underline;
        }

        /* Login Button */
        .btn-login {
            width: 100%;
            padding: 1.2rem;
            border-radius: var(--radius-pill);
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            border: none;
            color: #1a0f00;
            font-size: 1.1rem;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: all 0.3s var(--transition);
            box-shadow: 0 10px 30px var(--gold-glow);
            margin-top: 0.5rem;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 20px 40px var(--gold-glow);
        }

        .btn-login .material-symbols-rounded {
            font-size: 1.2rem;
        }

        /* Message Container */
        .message-container {
            margin-top: 1.5rem;
            padding: 1rem;
            border-radius: var(--radius-pill);
            background: rgba(248,113,113,0.1);
            border: 1px solid rgba(248,113,113,0.2);
            color: var(--error);
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .message-container.success {
            background: rgba(52,211,153,0.1);
            border-color: rgba(52,211,153,0.2);
            color: var(--success);
        }

        .message-container .material-symbols-rounded {
            font-size: 1.1rem;
        }

        /* Signup prompt */
        .signup-prompt {
            margin-top: 2rem;
            text-align: center;
            padding-top: 2rem;
            border-top: 1px solid var(--border);
        }

        .signup-prompt p {
            color: var(--text-muted);
            font-size: 0.95rem;
            margin-bottom: 1rem;
        }

        .btn-signup-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 0.8rem 2rem;
            border-radius: var(--radius-pill);
            background: transparent;
            border: 1px solid var(--border-gold);
            color: var(--gold);
            font-size: 0.95rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s var(--transition);
        }

        .btn-signup-link:hover {
            background: rgba(232,185,126,0.1);
            transform: translateY(-2px);
        }

        .btn-signup-link .material-symbols-rounded {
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

        /* Demo credentials hint */
        .demo-hint {
            margin-top: 1rem;
            padding: 0.8rem;
            background: rgba(232,185,126,0.05);
            border: 1px dashed var(--border-gold);
            border-radius: var(--radius-pill);
            color: var(--text-muted);
            font-size: 0.8rem;
            text-align: center;
        }

        .demo-hint code {
            color: var(--gold);
            background: rgba(0,0,0,0.3);
            padding: 0.2rem 0.5rem;
            border-radius: 4px;
            font-family: monospace;
        }

        /* ============================================================
           RESPONSIVE
        ============================================================ */
        @media (max-width: 1000px) {
            .login-container {
                grid-template-columns: 1fr;
            }
            
            .login-brand {
                display: none;
            }
            
            .auth-nav {
                padding: 1rem 2rem;
            }
        }

        @media (max-width: 600px) {
            body { padding: 1rem; }
            
            .login-form-panel {
                padding: 2rem 1.5rem;
            }
            
            .social-login {
                grid-template-columns: 1fr;
            }
            
            .form-options {
                flex-direction: column;
                gap: 1rem;
                align-items: flex-start;
            }
            
            .auth-nav-links {
                display: none;
            }
        }

        /* Animation */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .login-form-panel {
            animation: fadeIn 0.8s ease-out;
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

    <form id="form1" runat="server">
        <!-- Minimal Navigation -->
        <nav class="auth-nav">
            <a href="../Home.aspx" class="auth-nav-brand">
                <span>Audible</span>
            </a>

            <div class="auth-nav-links">
                <a href="../Home.aspx">Home</a>
                <a href="Books.aspx">Books</a>
                <a href="Signup.aspx" class="btn-outline">Sign Up</a>
            </div>
        </nav>

        <!-- Main Login Container -->
        <div class="login-container">
            <!-- Left Panel - Branding & Welcome -->
            <div class="login-brand">
                <div class="brand-content">
                    <div class="welcome-icon">
                        <span class="material-symbols-rounded">auto_stories</span>
                    </div>
                    
                    <h1 class="welcome-title">
                        Welcome
                        <span>Back</span>
                    </h1>

                    <p class="welcome-text">
                        Continue your journey through thousands of stories, 
                        available anytime, anywhere.
                    </p>

                    <div class="benefits-list">
                        <div class="benefit-item">
                            <div class="benefit-dot"></div>
                            <div class="benefit-text">
                                Pick up where you left off
                                <small>Your library syncs across all devices</small>
                            </div>
                        </div>

                        <div class="benefit-item">
                            <div class="benefit-dot"></div>
                            <div class="benefit-text">
                                Personalized recommendations
                                <small>Discover your next favorite book</small>
                            </div>
                        </div>

                        <div class="benefit-item">
                            <div class="benefit-dot"></div>
                            <div class="benefit-text">
                                Exclusive member benefits
                                <small>Early access and special offers</small>
                            </div>
                        </div>
                    </div>

                    <div class="quote-card">
                        <div class="quote-mark">❝</div>
                        <p class="quote-text">
                            The only limit to the length of a book is the reader's imagination. 
                            Welcome back to endless possibilities.
                        </p>
                        <div class="quote-author">
                            <div class="author-avatar">AR</div>
                            <div class="author-info">
                                <div class="author-name">Audrey Reynolds</div>
                                <div class="author-title">Member since 2023</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Panel - Login Form -->
            <div class="login-form-panel">
                <div class="form-header">
                    <h2>Sign In</h2>
                    <p>Don't have an account? <a href="Signup.aspx">Create one free</a></p>
                </div>

                <!-- Social Login Options -->
                <div class="social-login">
                    <a href="#" class="btn-social">
                        <span class="material-symbols-rounded">G</span>
                        Google
                    </a>
                    <a href="#" class="btn-social">
                        <span class="material-symbols-rounded"></span>
                        Apple
                    </a>
                </div>

                <div class="divider">
                    <span>or sign in with email</span>
                </div>

                <!-- Form Fields -->
                <div class="form-group">
                    <label class="form-label">Email Address</label>
                    <div class="input-wrapper">
                        <span class="input-icon">
                            <span class="material-symbols-rounded">mail</span>
                        </span>
                        <asp:TextBox ID="txtEmail" runat="server"
                            CssClass="form-control"
                            placeholder="your@email.com"
                            TextMode="Email"></asp:TextBox>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label">Password</label>
                    <div class="input-wrapper">
                        <span class="input-icon">
                            <span class="material-symbols-rounded">lock</span>
                        </span>
                        <asp:TextBox ID="txtPassword" runat="server"
                            CssClass="form-control"
                            TextMode="Password"
                            placeholder="••••••••"></asp:TextBox>
                    </div>
                </div>

                <!-- Form Options -->
                <div class="form-options">
                    <label class="remember-checkbox">
                        <asp:CheckBox ID="chkRemember" runat="server" />
                        <span class="checkbox-custom"></span>
                        <span class="checkbox-label">Remember me</span>
                    </label>

                    <a href="#" class="forgot-link">Forgot password?</a>
                </div>

                <!-- Login Button -->
                <asp:Button ID="btnLogin" runat="server"
                    Text="Sign In"
                    CssClass="btn-login"
                    OnClick="btnLogin_Click" />

                <!-- Message Label - FIXED: Removed duplicate id attribute -->
                <asp:Label ID="lblMsg" runat="server" Visible="false">
                    <div class="message-container">
                        <span class="material-symbols-rounded">info</span>
                        <asp:Label ID="lblMessageText" runat="server"></asp:Label>
                    </div>
                </asp:Label>

                <!-- Demo credentials hint (remove in production) -->
                <div class="demo-hint">
                    <span class="material-symbols-rounded" style="font-size: 0.8rem; vertical-align: middle;">info</span>
                    Demo: <code>demo@audible.com</code> / <code>demo123</code>
                </div>

                <!-- Signup Prompt -->
                <div class="signup-prompt">
                    <p>New to Audible? Join millions of readers worldwide.</p>
                    <a href="Signup.aspx" class="btn-signup-link">
                        <span class="material-symbols-rounded">how_to_reg</span>
                        Create Free Account
                    </a>
                </div>
            </div>
        </div>
    </form>

    <!-- ============================================================
         JAVASCRIPT
    ============================================================ -->
    <script>
        // Email validation and formatting
        const emailInput = document.getElementById('<%= txtEmail.ClientID %>');
        if (emailInput) {
            emailInput.addEventListener('blur', function () {
                const email = this.value;
                if (email && !isValidEmail(email)) {
                    showTooltip(this, 'Please enter a valid email address');
                }
            });
        }

        function isValidEmail(email) {
            return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
        }

        function showTooltip(element, message) {
            const tooltip = document.createElement('div');
            tooltip.textContent = message;
            tooltip.style.cssText = `
                position: absolute;
                background: var(--error);
                color: white;
                padding: 0.5rem 1rem;
                border-radius: var(--radius-pill);
                font-size: 0.8rem;
                bottom: 100%;
                left: 1rem;
                margin-bottom: 5px;
                white-space: nowrap;
                z-index: 1000;
                animation: slideUp 0.3s ease;
            `;

            element.parentElement.style.position = 'relative';
            element.parentElement.appendChild(tooltip);

            setTimeout(() => tooltip.remove(), 3000);
        }

        // Particle canvas background
        (function () {
            const canvas = document.getElementById('particle-canvas');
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

        // Form validation before submit
        const form = document.getElementById('form1');
        form.addEventListener('submit', function (e) {
            const email = document.getElementById('<%= txtEmail.ClientID %>');
            const password = document.getElementById('<%= txtPassword.ClientID %>');

            let isValid = true;
            let errorMessage = '';

            if (!isValidEmail(email.value)) {
                errorMessage += 'Please enter a valid email address.\n';
                isValid = false;
            }

            if (!password.value.trim()) {
                errorMessage += 'Password is required.\n';
                isValid = false;
            } else if (password.value.length < 6) {
                errorMessage += 'Password must be at least 6 characters.\n';
                isValid = false;
            }

            if (!isValid) {
                e.preventDefault();
                alert(errorMessage);
            }
        });

        // Add smooth focus effects
        const inputs = document.querySelectorAll('.form-control');
        inputs.forEach(input => {
            input.addEventListener('focus', function () {
                this.parentElement.querySelector('.input-icon').style.color = 'var(--gold)';
            });
            
            input.addEventListener('blur', function () {
                this.parentElement.querySelector('.input-icon').style.color = 'var(--text-dim)';
            });
        });

        // "Remember me" checkbox styling fix
        const rememberCheckbox = document.getElementById('<%= chkRemember.ClientID %>');
        if (rememberCheckbox) {
            rememberCheckbox.style.display = 'none';
        }

        // Demo credentials auto-fill (optional - remove in production)
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('demo') === 'true') {
            if (emailInput) emailInput.value = 'demo@audible.com';
            const passwordInput = document.getElementById('<%= txtPassword.ClientID %>');
            if (passwordInput) passwordInput.value = 'demo123';
        }
    </script>

    <!-- Add animation keyframes -->
    <style>
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</body>
</html>