<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Signup.aspx.cs" Inherits="Audible.User.Signup" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Create Account · Audible Premium</title>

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
           MAIN SIGNUP CARD
        ============================================================ */
        .signup-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2rem;
            min-height: 700px;
            background: rgba(255,255,255,0.02);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            overflow: hidden;
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            box-shadow: var(--shadow-card);
            margin-top: 80px;
        }

        /* Left Panel - Branding & Benefits */
        .signup-brand {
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

        .brand-icon {
            width: 80px;
            height: 80px;
            border-radius: 24px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 2rem;
            box-shadow: 0 0 40px var(--gold-glow);
        }

        .brand-icon .material-symbols-rounded {
            font-size: 2.8rem;
            color: #1a0f00;
        }

        .brand-title {
            font-family: 'Syne', sans-serif;
            font-size: 2.2rem;
            font-weight: 800;
            letter-spacing: -0.03em;
            margin-bottom: 1.5rem;
            line-height: 1.2;
        }

        .brand-title span {
            color: var(--gold);
            display: block;
        }

        .brand-features {
            margin: 2.5rem 0;
            display: flex;
            flex-direction: column;
            gap: 1.2rem;
        }

        .feature-item {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .feature-icon {
            width: 40px;
            height: 40px;
            border-radius: 12px;
            background: rgba(232,185,126,0.1);
            border: 1px solid var(--border-gold);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--gold);
        }

        .feature-icon .material-symbols-rounded {
            font-size: 1.2rem;
        }

        .feature-text {
            font-size: 0.95rem;
            color: var(--text-muted);
        }

        .feature-text strong {
            color: var(--text-primary);
            font-weight: 600;
            display: block;
            margin-bottom: 0.2rem;
        }

        .testimonial-mini {
            margin-top: auto;
            padding: 1.5rem;
            background: rgba(255,255,255,0.02);
            border: 1px solid var(--border);
            border-radius: var(--radius-xl);
        }

        .testimonial-mini p {
            font-size: 0.9rem;
            font-style: italic;
            color: var(--text-muted);
            margin-bottom: 1rem;
        }

        .testimonial-mini-author {
            display: flex;
            align-items: center;
            gap: 0.8rem;
        }

        .testimonial-avatar {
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

        .testimonial-info {
            font-size: 0.85rem;
        }

        .testimonial-name {
            font-weight: 600;
            color: var(--text-primary);
        }

        .testimonial-role {
            color: var(--text-dim);
            font-size: 0.75rem;
        }

        /* Right Panel - Signup Form */
        .signup-form-panel {
            padding: 3rem;
            display: flex;
            flex-direction: column;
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

        /* Password strength indicator */
        .password-strength {
            margin-top: 0.5rem;
        }

        .strength-bars {
            display: flex;
            gap: 0.3rem;
            margin-bottom: 0.3rem;
        }

        .strength-bar {
            height: 4px;
            flex: 1;
            background: var(--border);
            border-radius: 2px;
            transition: all 0.3s;
        }

        .strength-bar.active:nth-child(1) { background: var(--error); }
        .strength-bar.active:nth-child(2) { background: var(--warning); }
        .strength-bar.active:nth-child(3) { background: var(--success); }
        .strength-bar.active:nth-child(4) { background: var(--teal); }

        .strength-text {
            font-size: 0.75rem;
            color: var(--text-dim);
        }

        /* Phone input group */
        .phone-group {
            display: flex;
            gap: 0.5rem;
        }

        .country-code {
            width: 80px;
            padding: 1rem;
            background: rgba(0,0,0,0.3);
            border: 1px solid var(--border);
            border-radius: var(--radius-pill);
            color: var(--text-primary);
            text-align: center;
            font-size: 0.95rem;
            outline: none;
            transition: all 0.3s;
        }

        .country-code:focus {
            border-color: var(--gold);
        }

        .phone-input {
            flex: 1;
        }

        /* Terms checkbox */
        .terms-group {
            margin: 1.5rem 0;
        }

        .checkbox-wrapper {
            display: flex;
            align-items: flex-start;
            gap: 0.8rem;
            cursor: pointer;
        }

        .checkbox-wrapper input {
            display: none;
        }

        .checkbox-custom {
            width: 20px;
            height: 20px;
            border-radius: 6px;
            border: 1px solid var(--border);
            background: rgba(0,0,0,0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s;
            flex-shrink: 0;
        }

        .checkbox-wrapper input:checked + .checkbox-custom {
            background: var(--gold);
            border-color: var(--gold);
        }

        .checkbox-wrapper input:checked + .checkbox-custom::after {
            content: '✓';
            color: #1a0f00;
            font-size: 0.9rem;
            font-weight: 700;
        }

        .checkbox-label {
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        .checkbox-label a {
            color: var(--gold);
            text-decoration: none;
            font-weight: 600;
        }

        .checkbox-label a:hover {
            text-decoration: underline;
        }

        /* Signup Button */
        .btn-signup {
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
            margin-top: 1rem;
        }

        .btn-signup:hover {
            transform: translateY(-2px);
            box-shadow: 0 20px 40px var(--gold-glow);
        }

        .btn-signup .material-symbols-rounded {
            font-size: 1.2rem;
        }

        /* Message Label */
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

        /* Form footer */
        .form-footer {
            margin-top: 2rem;
            text-align: center;
            color: var(--text-dim);
            font-size: 0.85rem;
        }

        .form-footer a {
            color: var(--gold);
            text-decoration: none;
            font-weight: 600;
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

        /* ============================================================
           RESPONSIVE
        ============================================================ */
        @media (max-width: 1000px) {
            .signup-container {
                grid-template-columns: 1fr;
            }
            
            .signup-brand {
                display: none;
            }
            
            .auth-nav {
                padding: 1rem 2rem;
            }
        }

        @media (max-width: 600px) {
            body { padding: 1rem; }
            
            .signup-form-panel {
                padding: 2rem 1.5rem;
            }
            
            .social-login {
                grid-template-columns: 1fr;
            }
            
            .phone-group {
                flex-direction: column;
            }
            
            .country-code {
                width: 100%;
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

        .signup-form-panel {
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
                <%--<span>Audible</span>--%>
            </a>

            <div class="auth-nav-links">
                <a href="../Home.aspx">Home</a>
                <a href="Books.aspx">Books</a>
                <a href="Login.aspx" class="btn-outline">Sign In</a>
            </div>
        </nav>

        <!-- Main Signup Container -->
        <div class="signup-container">
            <!-- Left Panel - Branding -->
            <div class="signup-brand">
                <div class="brand-content">
                    <div class="brand-icon">
                        <span class="material-symbols-rounded">auto_stories</span>
                    </div>
                    
                    <h1 class="brand-title">
                        Start Your
                        <span>Reading Journey</span>
                    </h1>

                    <div class="brand-features">
                        <div class="feature-item">
                            <div class="feature-icon">
                                <span class="material-symbols-rounded">headphones</span>
                            </div>
                            <div class="feature-text">
                                <strong>50,000+ Audiobooks</strong>
                                Unlimited access to our entire library
                            </div>
                        </div>

                        <div class="feature-item">
                            <div class="feature-icon">
                                <span class="material-symbols-rounded">sync</span>
                            </div>
                            <div class="feature-text">
                                <strong>Sync Across Devices</strong>
                                Pick up where you left off, anytime
                            </div>
                        </div>

                        <div class="feature-item">
                            <div class="feature-icon">
                                <span class="material-symbols-rounded">download</span>
                            </div>
                            <div class="feature-text">
                                <strong>Offline Mode</strong>
                                Download and listen anywhere
                            </div>
                        </div>

                        <div class="feature-item">
                            <div class="feature-icon">
                                <span class="material-symbols-rounded">cancel</span>
                            </div>
                            <div class="feature-text">
                                <strong>Cancel Anytime</strong>
                                No questions asked, no hidden fees
                            </div>
                        </div>
                    </div>

                    <div class="testimonial-mini">
                        <p>"The best investment I've made this year. I've finished 40+ books in 6 months!"</p>
                        <div class="testimonial-mini-author">
                            <div class="testimonial-avatar">JD</div>
                            <div class="testimonial-info">
                                <div class="testimonial-name">Jessica Davis</div>
                                <div class="testimonial-role">Premium Member · 2 years</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Panel - Signup Form -->
            <div class="signup-form-panel">
                <div class="form-header">
                    <h2>Create Account</h2>
                    <p>Join 2M+ readers worldwide. Start your 30-day free trial.</p>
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
                    <span>or sign up with email</span>
                </div>

                <!-- Form Fields -->
                <div class="form-group">
                    <label class="form-label">Full Name</label>
                    <div class="input-wrapper">
                        <span class="input-icon">
                            <span class="material-symbols-rounded">person</span>
                        </span>
                        <asp:TextBox ID="txtName" runat="server"
                            CssClass="form-control"
                            placeholder="Enter your full name"></asp:TextBox>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label">Email Address</label>
                    <div class="input-wrapper">
                        <span class="input-icon">
                            <span class="material-symbols-rounded">mail</span>
                        </span>
                        <asp:TextBox ID="txtEmail" runat="server"
                            CssClass="form-control"
                            placeholder="you@example.com"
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
                            placeholder="Create a password"></asp:TextBox>
                    </div>
                    
                    <!-- Password Strength Indicator (will be updated via JavaScript) -->
                    <div class="password-strength" id="passwordStrength">
                        <div class="strength-bars">
                            <div class="strength-bar"></div>
                            <div class="strength-bar"></div>
                            <div class="strength-bar"></div>
                            <div class="strength-bar"></div>
                        </div>
                        <span class="strength-text">Use at least 8 characters</span>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label">Phone Number</label>
                    <div class="phone-group">
                        <asp:TextBox ID="txtCountryCode" runat="server"
                            CssClass="country-code"
                            Text="+1"
                            MaxLength="4"></asp:TextBox>
                        <asp:TextBox ID="txtPhone" runat="server"
                            CssClass="form-control phone-input"
                            placeholder="Phone number"
                            TextMode="Phone"></asp:TextBox>
                    </div>
                </div>

                <!-- Terms and Conditions -->
                <div class="terms-group">
                    <label class="checkbox-wrapper">
                        <asp:CheckBox ID="chkTerms" runat="server" />
                        <span class="checkbox-custom"></span>
                        <span class="checkbox-label">
                            I agree to the <a href="#">Terms of Service</a> and 
                            <a href="#">Privacy Policy</a>
                        </span>
                    </label>
                </div>

                <!-- Signup Button -->
                <asp:Button ID="btnSignup" runat="server"
                    Text="Create Account"
                    CssClass="btn-signup"
                    OnClick="btnSignup_Click" />

                <!-- Message Label (will be shown on error/success) -->
                <asp:Label ID="lblMsg" runat="server" Visible="false">
                    <div class="message-container">
                        <span class="material-symbols-rounded">info</span>
                        <asp:Label ID="lblMessageText" runat="server"></asp:Label>
                    </div>
                </asp:Label>

                <!-- Form Footer -->
                <div class="form-footer">
                    Already have an account? <a href="Login.aspx">Sign In</a>
                </div>
            </div>
        </div>
    </form>

    <!-- ============================================================
         JAVASCRIPT
    ============================================================ -->
    <script>
        // Password strength checker
        const passwordInput = document.getElementById('<%= txtPassword.ClientID %>');
        const strengthBars = document.querySelectorAll('.strength-bar');
        const strengthText = document.querySelector('.strength-text');

        if (passwordInput) {
            passwordInput.addEventListener('input', function () {
                const password = this.value;
                const strength = calculatePasswordStrength(password);
                
                // Update bars
                strengthBars.forEach((bar, index) => {
                    bar.classList.toggle('active', index < strength.level);
                });
                
                // Update text
                strengthText.textContent = strength.message;
                strengthText.style.color = strength.color;
            });
        }

        function calculatePasswordStrength(password) {
            let score = 0;
            
            // Length check
            if (password.length >= 8) score++;
            if (password.length >= 12) score++;
            
            // Character variety
            if (/[A-Z]/.test(password)) score++;
            if (/[0-9]/.test(password)) score++;
            if (/[^A-Za-z0-9]/.test(password)) score++;
            
            // Determine level and message
            if (score <= 1) {
                return { level: 1, message: 'Weak password', color: '#f87171' };
            } else if (score <= 3) {
                return { level: 2, message: 'Fair password', color: '#fbbf24' };
            } else if (score <= 4) {
                return { level: 3, message: 'Good password', color: '#34d399' };
            } else {
                return { level: 4, message: 'Strong password', color: '#34d399' };
            }
        }

        // Phone number formatting
        const phoneInput = document.getElementById('<%= txtPhone.ClientID %>');
        if (phoneInput) {
            phoneInput.addEventListener('input', function (e) {
                let value = e.target.value.replace(/\D/g, '');
                if (value.length > 10) value = value.slice(0, 10);
                
                // Format as (XXX) XXX-XXXX
                if (value.length > 6) {
                    value = `(${value.slice(0,3)}) ${value.slice(3,6)}-${value.slice(6)}`;
                } else if (value.length > 3) {
                    value = `(${value.slice(0,3)}) ${value.slice(3)}`;
                }
                
                e.target.value = value;
            });
        }

        // Email validation hint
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
            const name = document.getElementById('<%= txtName.ClientID %>');
            const email = document.getElementById('<%= txtEmail.ClientID %>');
            const password = document.getElementById('<%= txtPassword.ClientID %>');
            const phone = document.getElementById('<%= txtPhone.ClientID %>');
            const terms = document.getElementById('<%= chkTerms.ClientID %>');

            let isValid = true;
            let errorMessage = '';

            if (!name.value.trim()) {
                errorMessage += 'Name is required.\n';
                isValid = false;
            }

            if (!isValidEmail(email.value)) {
                errorMessage += 'Valid email is required.\n';
                isValid = false;
            }

            if (password.value.length < 8) {
                errorMessage += 'Password must be at least 8 characters.\n';
                isValid = false;
            }

            if (!phone.value.trim()) {
                errorMessage += 'Phone number is required.\n';
                isValid = false;
            }

            if (!terms.checked) {
                errorMessage += 'You must agree to the terms.\n';
                isValid = false;
            }

            if (!isValid) {
                e.preventDefault();
                alert(errorMessage);
            }
        });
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