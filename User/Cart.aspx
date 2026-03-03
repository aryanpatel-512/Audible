<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="Audible.User.Cart" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Shopping Cart · Audible Premium</title>

    <!-- Fonts & Icons -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="crossorigin" />
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@24,400,1,0" />

    <style>
        /* ============================================================
           RESET & ROOT (same as before)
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
            max-width: 1400px;
            margin: 0 auto;
        }

        /* Scrollbar */
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: rgba(255,255,255,0.04); }
        ::-webkit-scrollbar-thumb { background: var(--gold-dark); border-radius: 10px; }

        /* ============================================================
           NAVBAR (simplified for brevity)
        ============================================================ */
        .navbar {
            position: sticky;
            top: 0;
            z-index: 999;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 1rem 3rem;
            background: rgba(12,12,14,0.75);
            backdrop-filter: blur(28px) saturate(180%);
            -webkit-backdrop-filter: blur(28px) saturate(180%);
            border-bottom: 1px solid var(--border);
            transition: all 0.4s var(--transition);
            margin-bottom: 2rem;
            border-radius: var(--radius-2xl);
            width: 100%;
        }

        .nav-brand {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
        }

        .nav-logo-ring {
            width: 42px;
            height: 42px;
            border-radius: 14px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 0 20px var(--gold-glow);
        }

        .nav-logo-ring .material-symbols-rounded {
            font-size: 1.5rem;
            color: #fff;
        }

        .nav-brand-name {
            font-family: 'Syne', sans-serif;
            font-size: 1.5rem;
            font-weight: 800;
            letter-spacing: -0.03em;
            background: linear-gradient(90deg, #fff 0%, var(--gold) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 2.5rem;
            list-style: none;
        }

        .nav-links a {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 500;
            position: relative;
            transition: color 0.3s;
        }

        .nav-links a:hover { color: #fff; }

        .nav-actions {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .btn-nav-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--bg-card);
            border: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-muted);
            text-decoration: none;
            transition: all 0.3s;
            position: relative;
        }

        .btn-nav-icon:hover {
            border-color: var(--border-gold);
            color: var(--gold);
        }

        .cart-badge {
            position: absolute;
            top: -5px;
            right: -5px;
            background: var(--gold);
            color: #1a0f00;
            font-size: 0.7rem;
            font-weight: 700;
            min-width: 18px;
            height: 18px;
            border-radius: 9px;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 0 4px;
        }

        .profile-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            color: #1a0f00;
            font-weight: 700;
        }

        .btn-nav-profile {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 0.4rem 1rem 0.4rem 0.4rem;
            border-radius: var(--radius-pill);
            background: var(--bg-card);
            border: 1px solid var(--border);
            text-decoration: none;
            transition: all 0.3s;
        }

        .btn-nav-profile:hover {
            border-color: var(--border-gold);
        }

        .profile-name {
            color: var(--text-primary);
            font-size: 0.9rem;
        }

        /* ============================================================
           MAIN CART CONTAINER
        ============================================================ */
        .cart-container {
            display: grid;
            grid-template-columns: 1.5fr 1fr;
            gap: 2rem;
            min-height: 600px;
        }

        /* ============================================================
           LEFT PANEL - CART ITEMS
        ============================================================ */
        .cart-items-panel {
            background: rgba(255,255,255,0.02);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            padding: 2rem;
            backdrop-filter: blur(20px);
            box-shadow: var(--shadow-card);
        }

        .panel-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid var(--border);
        }

        .panel-header h2 {
            font-family: 'Syne', sans-serif;
            font-size: 1.8rem;
            font-weight: 800;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .panel-header h2 .material-symbols-rounded {
            color: var(--gold);
            font-size: 2rem;
        }

        .item-count {
            background: var(--bg-card);
            padding: 0.3rem 1rem;
            border-radius: var(--radius-pill);
            font-size: 0.9rem;
            color: var(--text-muted);
        }

        /* Cart Items Grid */
        .cart-items-grid {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
            max-height: 600px;
            overflow-y: auto;
            padding-right: 1rem;
        }

        .cart-items-grid::-webkit-scrollbar {
            width: 4px;
        }

        .cart-items-grid::-webkit-scrollbar-track {
            background: var(--border);
        }

        .cart-items-grid::-webkit-scrollbar-thumb {
            background: var(--gold);
            border-radius: 4px;
        }

        /* Cart Item Card */
        .cart-item {
            display: flex;
            gap: 1.5rem;
            padding: 1.5rem;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-xl);
            transition: all 0.3s var(--transition);
            position: relative;
        }

        .cart-item:hover {
            border-color: var(--border-gold);
            transform: translateX(5px);
            box-shadow: var(--shadow-glow);
        }

        .item-image {
            width: 100px;
            height: 140px;
            border-radius: 16px;
            overflow: hidden;
            flex-shrink: 0;
            background: linear-gradient(135deg, #1a1a2e, #16213e);
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 10px 20px rgba(0,0,0,0.3);
        }

        .item-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block; /* Important for image visibility */
        }

        /* Fallback for missing images */
        .item-image img[src=""], 
        .item-image img:not([src]) {
            display: none;
        }

        .item-image .fallback-icon {
            font-size: 3rem;
            color: var(--text-dim);
            display: none;
        }

        .item-image img[src=""] + .fallback-icon,
        .item-image img:not([src]) + .fallback-icon {
            display: block;
        }

        .item-details {
            flex: 1;
        }

        .item-title {
            font-size: 1.2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            color: var(--text-primary);
        }

        .item-author {
            font-size: 0.9rem;
            color: var(--text-muted);
            margin-bottom: 1rem;
        }

        .item-meta {
            display: flex;
            align-items: center;
            gap: 1.5rem;
            margin-bottom: 1rem;
            flex-wrap: wrap;
        }

        .item-format {
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 0.3rem 1rem;
            background: rgba(232,185,126,0.1);
            border: 1px solid var(--border-gold);
            border-radius: var(--radius-pill);
            font-size: 0.8rem;
            color: var(--gold);
        }

        .item-format .material-symbols-rounded {
            font-size: 1rem;
        }

        .item-duration {
            display: flex;
            align-items: center;
            gap: 4px;
            font-size: 0.8rem;
            color: var(--text-dim);
        }

        .item-duration .material-symbols-rounded {
            font-size: 0.9rem;
        }

        .item-rating {
            display: flex;
            align-items: center;
            gap: 2px;
        }

        .item-rating .material-symbols-rounded {
            font-size: 0.9rem;
            color: #fbbf24;
        }

        .item-rating span {
            font-size: 0.8rem;
            color: var(--text-muted);
            margin-left: 4px;
        }

        .item-price-section {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 1px solid var(--border);
        }

        .item-prices {
            display: flex;
            align-items: baseline;
            gap: 0.8rem;
        }

        .item-current-price {
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--gold);
        }

        .item-old-price {
            font-size: 0.9rem;
            color: var(--text-dim);
            text-decoration: line-through;
        }

        .item-discount {
            background: rgba(52,211,153,0.1);
            color: var(--teal);
            padding: 0.2rem 0.6rem;
            border-radius: var(--radius-pill);
            font-size: 0.75rem;
            font-weight: 600;
        }

        .item-actions {
            display: flex;
            align-items: center;
            gap: 0.8rem;
        }

        .quantity-control {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            background: rgba(0,0,0,0.3);
            border: 1px solid var(--border);
            border-radius: var(--radius-pill);
            padding: 0.3rem;
        }

        .qty-btn {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            background: var(--bg-card);
            border: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-muted);
            cursor: pointer;
            transition: all 0.3s;
            font-size: 1rem;
        }

        .qty-btn:hover:not(:disabled) {
            border-color: var(--border-gold);
            color: var(--gold);
            background: rgba(232,185,126,0.1);
        }

        .qty-btn:disabled {
            opacity: 0.3;
            cursor: not-allowed;
        }

        .qty-value {
            font-size: 0.9rem;
            font-weight: 500;
            min-width: 25px;
            text-align: center;
        }

        .btn-remove {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: rgba(248,113,113,0.1);
            border: 1px solid rgba(248,113,113,0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--red);
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-remove:hover {
            background: rgba(248,113,113,0.2);
            border-color: var(--red);
            transform: scale(1.1);
        }

        .btn-save-for-later {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: rgba(52,211,153,0.1);
            border: 1px solid rgba(52,211,153,0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--teal);
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-save-for-later:hover {
            background: rgba(52,211,153,0.2);
            border-color: var(--teal);
            transform: scale(1.1);
        }

        /* Empty Cart State */
        .empty-cart {
            text-align: center;
            padding: 4rem 2rem;
        }

        .empty-cart-icon {
            font-size: 5rem;
            color: var(--text-dim);
            margin-bottom: 1.5rem;
        }

        .empty-cart h3 {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 1rem;
        }

        .empty-cart p {
            color: var(--text-muted);
            margin-bottom: 2rem;
        }

        .btn-browse {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 1rem 2rem;
            border-radius: var(--radius-pill);
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            color: #1a0f00;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
        }

        .btn-browse:hover {
            transform: translateY(-2px);
            box-shadow: 0 20px 40px var(--gold-glow);
        }

        /* ============================================================
           RIGHT PANEL - ORDER SUMMARY
        ============================================================ */
        .order-summary-panel {
            background: rgba(255,255,255,0.02);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            padding: 2rem;
            backdrop-filter: blur(20px);
            box-shadow: var(--shadow-card);
            height: fit-content;
            position: sticky;
            top: 100px;
        }

        .summary-header {
            margin-bottom: 2rem;
        }

        .summary-header h3 {
            font-family: 'Syne', sans-serif;
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .summary-header p {
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        /* Coupon Section */
        .coupon-section {
            margin-bottom: 2rem;
        }

        .coupon-input-group {
            display: flex;
            gap: 0.5rem;
            margin-bottom: 0.5rem;
        }

        .coupon-input {
            flex: 1;
            padding: 0.8rem 1rem;
            background: rgba(0,0,0,0.3);
            border: 1px solid var(--border);
            border-radius: var(--radius-pill);
            color: var(--text-primary);
            font-size: 0.9rem;
            outline: none;
            transition: all 0.3s;
        }

        .coupon-input:focus {
            border-color: var(--gold);
            box-shadow: 0 0 0 4px rgba(232,185,126,0.1);
        }

        .btn-apply-coupon {
            padding: 0.8rem 1.5rem;
            border-radius: var(--radius-pill);
            background: var(--bg-card);
            border: 1px solid var(--border-gold);
            color: var(--gold);
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-apply-coupon:hover:not(:disabled) {
            background: rgba(232,185,126,0.1);
            transform: translateY(-2px);
        }

        .btn-apply-coupon:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        .applied-coupon {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0.6rem 1rem;
            background: rgba(52,211,153,0.1);
            border: 1px solid rgba(52,211,153,0.2);
            border-radius: var(--radius-pill);
            color: var(--teal);
            font-size: 0.85rem;
        }

        .applied-coupon .remove-coupon {
            cursor: pointer;
            font-size: 1rem;
        }

        /* Price Breakdown */
        .price-breakdown {
            margin-bottom: 2rem;
        }

        .breakdown-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1rem;
            font-size: 0.95rem;
        }

        .breakdown-row.total {
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 2px solid var(--border);
            font-size: 1.2rem;
            font-weight: 700;
        }

        .breakdown-row.total .price-value {
            color: var(--gold);
            font-size: 1.5rem;
        }

        .price-label {
            color: var(--text-muted);
        }

        .price-value {
            color: var(--text-primary);
            font-weight: 600;
        }

        .savings-badge {
            background: rgba(52,211,153,0.1);
            border: 1px solid rgba(52,211,153,0.2);
            color: var(--teal);
            padding: 0.8rem 1rem;
            border-radius: var(--radius-pill);
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            margin-bottom: 1.5rem;
        }

        /* Checkout Button */
        .btn-checkout {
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
            margin-bottom: 1rem;
            text-decoration: none;
        }

        .btn-checkout:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 20px 40px var(--gold-glow);
        }

        .btn-checkout:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        .btn-checkout .material-symbols-rounded {
            font-size: 1.2rem;
        }

        /* Payment Icons */
        .payment-icons {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1rem;
            margin-top: 1rem;
        }

        .payment-icon {
            width: 40px;
            height: 25px;
            background: rgba(255,255,255,0.05);
            border-radius: 6px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.7rem;
            color: var(--text-dim);
            border: 1px solid var(--border);
        }

        /* Message Label */
        .message-container {
            margin: 1.5rem 0;
            padding: 1rem;
            border-radius: var(--radius-pill);
            background: rgba(248,113,113,0.1);
            border: 1px solid rgba(248,113,113,0.2);
            color: var(--red);
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .message-container.success {
            background: rgba(52,211,153,0.1);
            border-color: rgba(52,211,153,0.2);
            color: var(--green);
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

        /* ============================================================
           RESPONSIVE
        ============================================================ */
        @media (max-width: 1000px) {
            .cart-container {
                grid-template-columns: 1fr;
            }
            
            .order-summary-panel {
                position: static;
            }
            
            body { padding: 1rem; }
        }

        @media (max-width: 600px) {
            .navbar { padding: 1rem; }
            .nav-links { display: none; }
            
            .cart-item {
                flex-direction: column;
                align-items: center;
                text-align: center;
            }
            
            .item-image {
                width: 150px;
                height: 200px;
            }
            
            .item-meta {
                justify-content: center;
            }
            
            .item-price-section {
                flex-direction: column;
                gap: 1rem;
            }
            
            .item-actions {
                justify-content: center;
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

    <form id="form1" runat="server">
        <!-- Navbar -->
        <nav class="navbar" id="mainNav">
            <a href="../Home.aspx" class="nav-brand">
                <div class="nav-logo-ring">
                    <span class="material-symbols-rounded">auto_stories</span>
                </div>
                <span class="nav-brand-name">Audible</span>
            </a>

            <ul class="nav-links">
                <li><a href="../Home.aspx">Home</a></li>
                <li><a href="Books.aspx">Browse</a></li>
                <li><a href="#">Audiobooks</a></li>
                <li><a href="#">Podcasts</a></li>
                <li><a href="#">Pricing</a></li>
            </ul>

            <div class="nav-actions">
                <a href="#" class="btn-nav-icon">
                    <span class="material-symbols-rounded">search</span>
                </a>
                <a href="Cart.aspx" class="btn-nav-icon">
                    <span class="material-symbols-rounded">shopping_cart</span>
                    <span class="cart-badge" id="cartCount">1</span>
                </a>
                <a href="Login.aspx" class="btn-nav-profile">
                    <div class="profile-avatar"><%= GetUserInitials() %></div>
                    <span class="profile-name"><%= GetUserFirstName() %></span>
                </a>
            </div>
        </nav>

        <!-- Main Cart Container -->
        <div class="cart-container">
            <!-- Left Panel - Cart Items -->
            <div class="cart-items-panel">
                <div class="panel-header">
                    <h2>
                        <span class="material-symbols-rounded">shopping_cart</span>
                        Your Cart
                    </h2>
                    <span class="item-count" id="itemCount">1 item</span>
                </div>

                <!-- Cart Items Grid -->
                <div class="cart-items-grid" id="cartItems">
                    <!-- FIXED: Single Cart Item with proper image handling -->
                    <div class="cart-item">
                        <div class="item-image">
                            <asp:Image ID="imgBook" runat="server" ImageUrl='<%# GetImageUrl() %>' AlternateText="Book Cover" />
                            <!-- Fallback icon if image fails to load -->
                            <span class="fallback-icon material-symbols-rounded">menu_book</span>
                        </div>
                        <div class="item-details">
                            <h4 class="item-title"><asp:Label ID="lblTitle" runat="server" Text="The Midnight Library"></asp:Label></h4>
                            <div class="item-author">by Matt Haig</div>
                            
                            <div class="item-meta">
                                <span class="item-format">
                                    <span class="material-symbols-rounded">headphones</span>
                                    Audiobook
                                </span>
                                <span class="item-duration">
                                    <span class="material-symbols-rounded">schedule</span>
                                    8h 30m
                                </span>
                                <div class="item-rating">
                                    <span class="material-symbols-rounded">star</span>
                                    <span class="material-symbols-rounded">star</span>
                                    <span class="material-symbols-rounded">star</span>
                                    <span class="material-symbols-rounded">star</span>
                                    <span class="material-symbols-rounded">star_half</span>
                                    <span>(4.5)</span>
                                </div>
                            </div>

                            <div class="item-price-section">
                                <div class="item-prices">
                                    <span class="item-current-price">₹ <asp:Label ID="lblPrice" runat="server" Text="1,249"></asp:Label></span>
                                    <span class="item-old-price">₹ 1,999</span>
                                    <span class="item-discount">-38%</span>
                                </div>

                                <div class="item-actions">
                                    <div class="quantity-control">
                                        <button type="button" class="qty-btn" onclick="decrementQuantity(this)">−</button>
                                        <span class="qty-value" id="itemQuantity">1</span>
                                        <button type="button" class="qty-btn" onclick="incrementQuantity(this)">+</button>
                                    </div>
                                    <button type="button" class="btn-save-for-later" title="Save for later">
                                        <span class="material-symbols-rounded">bookmark</span>
                                    </button>
                                    <button type="button" class="btn-remove" title="Remove item">
                                        <span class="material-symbols-rounded">delete</span>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Empty Cart State -->
                <div class="empty-cart" id="emptyCart" style="display: none;">
                    <div class="empty-cart-icon">🛒</div>
                    <h3>Your cart is empty</h3>
                    <p>Looks like you haven't added any books to your cart yet.</p>
                    <a href="Books.aspx" class="btn-browse">
                        <span class="material-symbols-rounded">menu_book</span>
                        Browse Books
                    </a>
                </div>
            </div>

            <!-- Right Panel - Order Summary -->
            <div class="order-summary-panel">
                <div class="summary-header">
                    <h3>Order Summary</h3>
                    <p>Complete your purchase</p>
                </div>

                <!-- Coupon Section -->
                <div class="coupon-section">
                    <div class="coupon-input-group">
                        <input type="text" class="coupon-input" placeholder="Enter coupon code" id="couponInput" />
                        <button type="button" class="btn-apply-coupon" id="applyCoupon" onclick="applyCoupon()">Apply</button>
                    </div>
                    <div class="applied-coupon" id="appliedCoupon" style="display: none;">
                        <span>WELCOME20 - 20% off</span>
                        <span class="remove-coupon material-symbols-rounded" onclick="removeCoupon()">close</span>
                    </div>
                </div>

                <!-- Price Breakdown -->
                <div class="price-breakdown">
                    <div class="breakdown-row">
                        <span class="price-label">Subtotal</span>
                        <span class="price-value">₹ <asp:Label ID="lblSubtotal" runat="server" Text="1,249"></asp:Label></span>
                    </div>
                    <div class="breakdown-row">
                        <span class="price-label">Shipping</span>
                        <span class="price-value">₹ <asp:Label ID="lblShipping" runat="server" Text="0"></asp:Label></span>
                    </div>
                    <div class="breakdown-row">
                        <span class="price-label">Tax (GST 18%)</span>
                        <span class="price-value">₹ <asp:Label ID="lblTax" runat="server" Text="225"></asp:Label></span>
                    </div>
                    <div class="breakdown-row" id="discountRow" style="display: none;">
                        <span class="price-label">Discount (WELCOME20)</span>
                        <span class="price-value" style="color: var(--teal);">-₹ <asp:Label ID="lblDiscount" runat="server" Text="250"></asp:Label></span>
                    </div>
                    <div class="breakdown-row total">
                        <span class="price-label">Total</span>
                        <span class="price-value">₹ <asp:Label ID="lblTotal" runat="server" Text="1,474"></asp:Label></span>
                    </div>
                </div>

                <!-- Savings Badge -->
                <div class="savings-badge" id="savingsBadge">
                    <span class="material-symbols-rounded">savings</span>
                    You save ₹ 750 with Premium membership
                </div>

                <!-- Message Label -->
                <asp:Label ID="lblMsg" runat="server" Visible="false">
                    <div class="message-container">
                        <span class="material-symbols-rounded">info</span>
                        <asp:Label ID="lblMessageText" runat="server"></asp:Label>
                    </div>
                </asp:Label>

                <!-- Checkout Button -->
                <asp:Button ID="btnOrder" runat="server"
                    Text="Proceed to Checkout"
                    CssClass="btn-checkout"
                    OnClick="btnOrder_Click" />

                <!-- Payment Icons -->
                <div class="payment-icons">
                    <span class="payment-icon">VISA</span>
                    <span class="payment-icon">MC</span>
                    <span class="payment-icon">Rupay</span>
                    <span class="payment-icon">UPI</span>
                    <span class="payment-icon">Paytm</span>
                </div>

                <p style="text-align: center; color: var(--text-dim); font-size: 0.8rem; margin-top: 1rem;">
                    Secure checkout powered by Razorpay
                </p>
            </div>
        </div>
    </form>

    <!-- ============================================================
         JAVASCRIPT
    ============================================================ -->
    <script>
        // Navbar scroll effect
        const nav = document.getElementById('mainNav');
        window.addEventListener('scroll', () => {
            nav.classList.toggle('scrolled', window.scrollY > 60);
        });

        // Quantity controls
        function incrementQuantity(btn) {
            const qtySpan = btn.parentElement.querySelector('.qty-value');
            let qty = parseInt(qtySpan.textContent);
            qty++;
            qtySpan.textContent = qty;
            updateCartTotals();
            showToast('Quantity updated');
        }

        function decrementQuantity(btn) {
            const qtySpan = btn.parentElement.querySelector('.qty-value');
            let qty = parseInt(qtySpan.textContent);
            if (qty > 1) {
                qty--;
                qtySpan.textContent = qty;
                updateCartTotals();
                showToast('Quantity updated');
            }
        }

        // Remove item
        document.querySelectorAll('.btn-remove').forEach(btn => {
            btn.addEventListener('click', function () {
                const cartItem = this.closest('.cart-item');
                cartItem.style.animation = 'slideOut 0.3s ease';
                setTimeout(() => {
                    cartItem.remove();
                    updateCartTotals();
                    checkEmptyCart();
                    showToast('Item removed from cart');
                }, 300);
            });
        });

        // Save for later
        document.querySelectorAll('.btn-save-for-later').forEach(btn => {
            btn.addEventListener('click', function () {
                const icon = this.querySelector('.material-symbols-rounded');
                if (icon.textContent === 'bookmark') {
                    icon.textContent = 'bookmark_added';
                    this.style.background = 'rgba(52,211,153,0.2)';
                    this.style.borderColor = 'var(--teal)';
                    showToast('Saved for later');
                } else {
                    icon.textContent = 'bookmark';
                    this.style.background = 'rgba(52,211,153,0.1)';
                    this.style.borderColor = 'rgba(52,211,153,0.3)';
                    showToast('Removed from saved');
                }
            });
        });

        // Coupon functionality
        let couponApplied = false;

        function applyCoupon() {
            const couponInput = document.getElementById('couponInput');
            const couponCode = couponInput.value.trim().toUpperCase();

            if (couponCode === 'WELCOME20' && !couponApplied) {
                couponApplied = true;
                document.getElementById('appliedCoupon').style.display = 'flex';
                document.getElementById('discountRow').style.display = 'flex';
                document.getElementById('applyCoupon').disabled = true;
                couponInput.disabled = true;

                // Update totals
                updateCartTotals();

                showToast('Coupon applied successfully!');
            } else if (couponApplied) {
                showToast('Coupon already applied');
            } else {
                showToast('Invalid coupon code');
            }
        }

        function removeCoupon() {
            couponApplied = false;
            document.getElementById('appliedCoupon').style.display = 'none';
            document.getElementById('discountRow').style.display = 'none';
            document.getElementById('applyCoupon').disabled = false;
            document.getElementById('couponInput').disabled = false;
            document.getElementById('couponInput').value = '';

            updateCartTotals();
            showToast('Coupon removed');
        }

        // Update cart totals
        function updateCartTotals() {
            const items = document.querySelectorAll('.cart-item');
            let subtotal = 0;

            items.forEach(item => {
                const priceText = item.querySelector('.item-current-price').textContent;
                const price = parseInt(priceText.replace(/[^0-9]/g, ''));
                const qty = parseInt(item.querySelector('.qty-value').textContent);
                subtotal += price * qty;
            });

            // Update labels
            const tax = Math.round(subtotal * 0.18);
            const discount = couponApplied ? 250 : 0;
            const total = subtotal + tax - discount;

            document.getElementById('lblSubtotal').textContent = subtotal.toFixed(0);
            document.getElementById('lblTax').textContent = tax.toFixed(0);
            document.getElementById('lblTotal').textContent = total.toFixed(0);

            if (discount > 0) {
                document.getElementById('lblDiscount').textContent = discount.toFixed(0);
            }

            // Update item count
            document.getElementById('itemCount').textContent = items.length + (items.length === 1 ? ' item' : ' items');
            document.getElementById('cartCount').textContent = items.length;
        }

        // Check if cart is empty
        function checkEmptyCart() {
            const items = document.querySelectorAll('.cart-item');
            const emptyCart = document.getElementById('emptyCart');
            const cartItems = document.getElementById('cartItems');

            if (items.length === 0) {
                cartItems.style.display = 'none';
                emptyCart.style.display = 'block';
                document.getElementById('itemCount').textContent = '0 items';
                document.getElementById('cartCount').textContent = '0';
            } else {
                cartItems.style.display = 'flex';
                emptyCart.style.display = 'none';
            }
        }

        // Toast notification
        function showToast(message) {
            const toast = document.createElement('div');
            toast.style.cssText = `
                position: fixed;
                bottom: 20px;
                right: 20px;
                background: var(--gold);
                color: #1a0f00;
                padding: 0.8rem 1.5rem;
                border-radius: var(--radius-pill);
                font-weight: 600;
                z-index: 9999;
                animation: slideIn 0.3s ease;
            `;
            toast.textContent = message;
            document.body.appendChild(toast);

            setTimeout(() => {
                toast.style.animation = 'slideOut 0.3s ease';
                setTimeout(() => toast.remove(), 300);
            }, 2000);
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
        document.addEventListener('DOMContentLoaded', function () {
            updateCartTotals();
            checkEmptyCart();
        });
    </script>

    <!-- Server-side helper methods -->
    <script runat="server">
        protected string GetUserFirstName()
        {
            if (Session["UserName"] != null)
            {
                string fullName = Session["UserName"].ToString();
                if (fullName.Contains(" "))
                {
                    return fullName.Split(' ')[0];
                }
                return fullName;
            }
            return "Guest";
        }

        protected string GetUserInitials()
        {
            if (Session["UserName"] != null)
            {
                string fullName = Session["UserName"].ToString();
                string[] names = fullName.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                
                if (names.Length >= 2)
                {
                    return names[0][0].ToString().ToUpper() + names[names.Length - 1][0].ToString().ToUpper();
                }
                else if (names.Length == 1 && names[0].Length > 0)
                {
                    string name = names[0];
                    if (name.Length >= 2)
                    {
                        return name.Substring(0, 2).ToUpper();
                    }
                    else
                    {
                        return name[0].ToString().ToUpper() + name[0].ToString().ToUpper();
                    }
                }
            }
            return "GU";
        }

        protected string GetImageUrl()
        {
            // FIXED: Get the image from session or query string
            // This should come from your data source (session, database, etc.)
            if (Session["BookImage"] != null)
            {
                return "~/Images/" + Session["BookImage"].ToString();
            }
            
            // Return a default image if none exists
            // Make sure this file exists in your Images folder
            return "~/Images/default-book.jpg";
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Load cart items from session or database
                LoadCartItems();
                
                // FIXED: Set image URL from session or query string
                if (Session["BookImage"] != null)
                {
                    imgBook.ImageUrl = "~/Images/" + Session["BookImage"].ToString();
                }
                else if (Request.QueryString["image"] != null)
                {
                    imgBook.ImageUrl = "~/Images/" + Request.QueryString["image"];
                }
                else
                {
                    // Use a default image
                    imgBook.ImageUrl = "~/Images/default-book.jpg";
                }
                
                // Set other book details from session
                if (Session["BookTitle"] != null)
                {
                    lblTitle.Text = Session["BookTitle"].ToString();
                }
                
                if (Session["BookPrice"] != null)
                {
                    lblPrice.Text = Session["BookPrice"].ToString();
                }
            }
        }

        private void LoadCartItems()
        {
            // This method should load cart items
            // You would typically bind a Repeater here
        }
    </script>
</body>
</html>