<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="Audible.User.Cart" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Shopping Cart · Audible Premium</title>

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="crossorigin" />
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@24,400,1,0" />

    <style>
        /* All existing styles remain the same */
        *, *::before, *::after {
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
            --bg-card: rgba(255,255,255,0.04);
            --bg-card-h: rgba(255,255,255,0.07);
            --border: rgba(255,255,255,0.07);
            --border-gold: rgba(232,185,126,0.25);
            --text-primary: #f5f5f5;
            --text-muted: rgba(255,255,255,0.5);
            --text-dim: rgba(255,255,255,0.3);
            --purple: #a78bfa;
            --blue: #60a5fa;
            --pink: #f472b6;
            --teal: #34d399;
            --red: #f87171;
            --green: #34d399;
            --yellow: #fbbf24;
            --orange: #fb923c;
            --radius-xl: 24px;
            --radius-2xl: 32px;
            --radius-pill: 999px;
            --shadow-card: 0 20px 60px -15px rgba(0,0,0,0.7);
            --shadow-glow: 0 0 40px rgba(232,185,126,0.2);
            --transition: cubic-bezier(0.23,1,0.32,1);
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
            padding: 2rem;
        }

        .bg-mesh {
            position: fixed;
            inset: 0;
            z-index: 0;
            pointer-events: none;
            background: radial-gradient(ellipse 80% 60% at 20% 10%, rgba(120,60,200,0.12) 0%, transparent 60%),
                        radial-gradient(ellipse 60% 50% at 80% 80%, rgba(232,185,126,0.10) 0%, transparent 55%),
                        radial-gradient(ellipse 50% 70% at 50% 50%, rgba(20,20,40,0.95) 0%, transparent 100%),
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

        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: rgba(255,255,255,0.04); }
        ::-webkit-scrollbar-thumb { background: var(--gold-dark); border-radius: 10px; }

        /* Navbar */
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

        /* Cart Container */
        .cart-container {
            display: grid;
            grid-template-columns: 1.5fr 1fr;
            gap: 2rem;
            min-height: 600px;
        }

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

        .cart-items-grid {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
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
        }

        .cart-item:hover {
            border-color: var(--border-gold);
            transform: translateX(5px);
            box-shadow: var(--shadow-glow);
        }

        .item-image {
            width: 120px;
            height: 160px;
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
            gap: 1rem;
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

        .item-price-section {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 1px solid var(--border);
            flex-wrap: wrap;
            gap: 1rem;
        }

        .item-prices {
            display: flex;
            align-items: baseline;
            gap: 0.8rem;
        }

        .item-current-price {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--gold);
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
            width: 32px;
            height: 32px;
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

        .qty-btn:hover {
            border-color: var(--border-gold);
            color: var(--gold);
        }

        .qty-value {
            font-size: 1rem;
            font-weight: 500;
            min-width: 40px;
            text-align: center;
        }

        .btn-remove {
            padding: 0.5rem 1rem;
            border-radius: var(--radius-pill);
            background: rgba(248,113,113,0.1);
            border: 1px solid rgba(248,113,113,0.3);
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--red);
            cursor: pointer;
            transition: all 0.3s;
            font-size: 0.85rem;
        }

        .btn-remove:hover {
            background: rgba(248,113,113,0.2);
            border-color: var(--red);
        }

        /* Empty Cart */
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

        /* Order Summary */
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
        }

        .coupon-input:focus {
            border-color: var(--gold);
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
            margin-top: 0.5rem;
        }

        .remove-coupon {
            cursor: pointer;
        }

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
            transition: all 0.3s;
            margin-bottom: 1rem;
        }

        .btn-checkout:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 20px 40px var(--gold-glow);
        }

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

        .message-container {
            margin: 1rem 0;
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

        /* Responsive */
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
            .item-price-section {
                flex-direction: column;
                align-items: center;
            }
        }
    </style>
</head>
<body>
    <div class="bg-mesh"></div>
    <canvas id="particle-canvas"></canvas>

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
                <a href="Books.aspx" class="btn-nav-icon">
                    <span class="material-symbols-rounded">search</span>
                </a>
                <a href="Cart.aspx" class="btn-nav-icon">
                    <span class="material-symbols-rounded">shopping_cart</span>
                    <span class="cart-badge" runat="server" id="cartCountSpan">0</span>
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
            <div class="cart-items-panel" id="cartItemsPanel" runat="server">
                <div class="panel-header">
                    <h2>
                        <span class="material-symbols-rounded">shopping_cart</span>
                        Your Cart
                    </h2>
                    <span class="item-count" id="itemCountSpan" runat="server">0 items</span>
                </div>

                <div class="cart-items-grid">
                    <div class="cart-item">
                        <div class="item-image">
                            <asp:Image ID="imgBook" runat="server" AlternateText="Book Cover" />
                        </div>
                        <div class="item-details">
                            <h4 class="item-title"><asp:Label ID="lblTitle" runat="server"></asp:Label></h4>
                            <div class="item-author">by <asp:Label ID="lblAuthor" runat="server"></asp:Label></div>
                            
                            <div class="item-meta">
                                <span class="item-format">
                                    <span class="material-symbols-rounded">headphones</span>
                                    Audiobook
                                </span>
                                <span class="item-format">
                                    <span class="material-symbols-rounded">schedule</span>
                                    8h 30m
                                </span>
                            </div>

                            <div class="item-price-section">
                                <div class="item-prices">
                                    <span class="item-current-price">₹ <asp:Label ID="lblPrice" runat="server"></asp:Label></span>
                                </div>

                                <div class="quantity-control">
                                    <asp:LinkButton ID="btnDecrement" runat="server" CssClass="qty-btn" OnClick="btnUpdateQuantity_Click" CommandArgument="-1">−</asp:LinkButton>
                                    <asp:HiddenField ID="hdnQuantity" runat="server" Value="1" />
                                    <span class="qty-value"><asp:Label ID="lblQuantity" runat="server" Text="1"></asp:Label></span>
                                    <asp:LinkButton ID="btnIncrement" runat="server" CssClass="qty-btn" OnClick="btnUpdateQuantity_Click" CommandArgument="+1">+</asp:LinkButton>
                                </div>
                                
                                <asp:LinkButton ID="btnRemoveItem" runat="server" CssClass="btn-remove" OnClick="btnRemoveItem_Click">
                                    <span class="material-symbols-rounded">delete</span>
                                    Remove
                                </asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Empty Cart State -->
            <div class="empty-cart" id="emptyCart" runat="server" style="display: none;">
                <div class="empty-cart-icon">🛒</div>
                <h3>Your cart is empty</h3>
                <p>Looks like you haven't added any books to your cart yet.</p>
                <a href="Books.aspx" class="btn-browse">
                    <span class="material-symbols-rounded">menu_book</span>
                    Browse Books
                </a>
            </div>

            <!-- Right Panel - Order Summary -->
            <div class="order-summary-panel" id="orderSummaryPanel" runat="server">
                <div class="summary-header">
                    <h3>Order Summary</h3>
                    <p>Complete your purchase</p>
                </div>

                <!-- Coupon Section -->
                <div class="coupon-section">
                    <div class="coupon-input-group">
                        <asp:TextBox ID="txtCouponCode" runat="server" CssClass="coupon-input" placeholder="Enter coupon code (WELCOME20)"></asp:TextBox>
                        <asp:Button ID="btnApplyCoupon" runat="server" Text="Apply" CssClass="btn-apply-coupon" OnClick="btnApplyCoupon_Click" />
                    </div>
                    <div class="applied-coupon" id="appliedCoupon" runat="server" visible="false">
                        <span>WELCOME20 - 20% off</span>
                        <asp:LinkButton ID="btnRemoveCoupon" runat="server" CssClass="remove-coupon material-symbols-rounded" OnClick="btnRemoveCoupon_Click">close</asp:LinkButton>
                    </div>
                </div>

                <!-- Price Breakdown -->
                <div class="price-breakdown">
                    <div class="breakdown-row">
                        <span class="price-label">Subtotal</span>
                        <span class="price-value">₹ <asp:Label ID="lblSubtotal" runat="server"></asp:Label></span>
                    </div>
                    <div class="breakdown-row">
                        <span class="price-label">Tax (GST 18%)</span>
                        <span class="price-value">₹ <asp:Label ID="lblTax" runat="server"></asp:Label></span>
                    </div>
                    <div class="breakdown-row" id="discountRow" runat="server" visible="false">
                        <span class="price-label">Discount</span>
                        <span class="price-value" style="color: var(--teal);">-₹ <asp:Label ID="lblDiscount" runat="server"></asp:Label></span>
                    </div>
                    <div class="breakdown-row total">
                        <span class="price-label">Total</span>
                        <span class="price-value">₹ <asp:Label ID="lblTotal" runat="server"></asp:Label></span>
                    </div>
                </div>

                <!-- Savings Badge -->
                <div class="savings-badge" id="savingsBadge" runat="server" style="display: none;">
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
                <asp:Button ID="btnOrder" runat="server" Text="Proceed to Checkout" CssClass="btn-checkout" OnClick="btnOrder_Click" />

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
                    return names[0].Substring(0, Math.Min(2, names[0].Length)).ToUpper();
                }
            }
            return "GU";
        }
    </script>

    <script>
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

        // Navbar scroll effect
        const nav = document.getElementById('mainNav');
        window.addEventListener('scroll', () => {
            if (window.scrollY > 60) {
                nav.classList.add('scrolled');
            } else {
                nav.classList.remove('scrolled');
            }
        });
    </script>
</body>
</html>