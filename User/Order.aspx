<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Order.aspx.cs" Inherits="Audible.User.Order" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Confirm Order · Audible Premium</title>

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
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Scrollbar */
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: rgba(255,255,255,0.04); }
        ::-webkit-scrollbar-thumb { background: var(--gold-dark); border-radius: 10px; }

        /* ============================================================
           NAVBAR (minimal for checkout)
        ============================================================ */
        .checkout-nav {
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

        .checkout-nav-brand {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
        }

        .checkout-nav-logo {
            width: 42px;
            height: 42px;
            border-radius: 14px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 0 20px var(--gold-glow);
        }

        .checkout-nav-logo .material-symbols-rounded {
            font-size: 1.5rem;
            color: #fff;
        }

        .checkout-nav-brand span {
            font-family: 'Syne', sans-serif;
            font-size: 1.5rem;
            font-weight: 800;
            letter-spacing: -0.03em;
            background: linear-gradient(90deg, #fff 0%, var(--gold) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .checkout-steps {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .step-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            color: var(--text-muted);
        }

        .step-number {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background: var(--bg-card);
            border: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.8rem;
            font-weight: 600;
        }

        .step-item.active .step-number {
            background: var(--gold);
            border-color: var(--gold);
            color: #1a0f00;
        }

        .step-item.active {
            color: var(--gold);
        }

        .step-line {
            width: 60px;
            height: 1px;
            background: var(--border);
        }

        /* ============================================================
           MAIN ORDER CARD
        ============================================================ */
        .order-container {
            display: grid;
            grid-template-columns: 1.5fr 1fr;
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

        /* ============================================================
           LEFT PANEL - ORDER SUMMARY
        ============================================================ */
        .order-summary {
            padding: 3rem;
            border-right: 1px solid var(--border);
            display: flex;
            flex-direction: column;
        }

        .summary-header {
            margin-bottom: 2.5rem;
        }

        .summary-header h2 {
            font-family: 'Syne', sans-serif;
            font-size: 2rem;
            font-weight: 800;
            letter-spacing: -0.03em;
            margin-bottom: 0.5rem;
        }

        .summary-header p {
            color: var(--text-muted);
            font-size: 0.95rem;
        }

        /* Order Items */
        .order-items {
            flex: 1;
            margin-bottom: 2rem;
            max-height: 400px;
            overflow-y: auto;
            padding-right: 1rem;
        }

        .order-items::-webkit-scrollbar {
            width: 4px;
        }

        .order-items::-webkit-scrollbar-track {
            background: var(--border);
        }

        .order-items::-webkit-scrollbar-thumb {
            background: var(--gold);
            border-radius: 4px;
        }

        .order-item {
            display: flex;
            gap: 1.5rem;
            padding: 1.5rem;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-xl);
            margin-bottom: 1rem;
            transition: all 0.3s;
        }

        .order-item:hover {
            border-color: var(--border-gold);
            transform: translateX(5px);
        }

        .item-image {
            width: 80px;
            height: 100px;
            border-radius: 12px;
            overflow: hidden;
            flex-shrink: 0;
            background: linear-gradient(135deg, #1a1a2e, #16213e);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .item-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .item-image span {
            font-size: 2rem;
            color: var(--text-dim);
        }

        .item-details {
            flex: 1;
        }

        .item-title {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 0.25rem;
        }

        .-item-author {
            font-size: 0.85rem;
            color: var(--text-muted);
            margin-bottom: 0.5rem;
        }

        .item-meta {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 0.5rem;
        }

        .item-format {
            font-size: 0.75rem;
            padding: 0.2rem 0.8rem;
            border-radius: var(--radius-pill);
            background: rgba(232,185,126,0.1);
            border: 1px solid var(--border-gold);
            color: var(--gold);
            display: inline-block;
        }

        .item-duration {
            display: flex;
            align-items: center;
            gap: 4px;
            font-size: 0.75rem;
            color: var(--text-dim);
        }

        .item-duration .material-symbols-rounded {
            font-size: 0.8rem;
        }

        .item-price {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: 0.5rem;
            padding-top: 0.5rem;
            border-top: 1px solid var(--border);
        }

        .item-price-value {
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--gold);
        }

        .item-price-old {
            font-size: 0.85rem;
            color: var(--text-dim);
            text-decoration: line-through;
            margin-left: 0.5rem;
        }

        .item-quantity {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .qty-btn {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background: var(--bg-card);
            border: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-muted);
            cursor: pointer;
            transition: all 0.3s;
            font-size: 0.9rem;
        }

        .qty-btn:hover {
            border-color: var(--border-gold);
            color: var(--gold);
        }

        .qty-value {
            font-size: 0.9rem;
            font-weight: 500;
            min-width: 20px;
            text-align: center;
        }

        /* Price Breakdown */
        .price-breakdown {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-xl);
            padding: 1.5rem;
            margin-top: auto;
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
            font-size: 1.1rem;
            font-weight: 700;
        }

        .breakdown-row.total .price-value {
            color: var(--gold);
            font-size: 1.3rem;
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
            padding: 0.5rem 1rem;
            border-radius: var(--radius-pill);
            font-size: 0.85rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            margin-bottom: 1rem;
        }

        /* ============================================================
           RIGHT PANEL - PAYMENT & CONFIRMATION
        ============================================================ */
        .payment-panel {
            padding: 3rem;
            display: flex;
            flex-direction: column;
            background: linear-gradient(135deg, 
                rgba(232,185,126,0.02) 0%, 
                rgba(232,185,126,0.05) 100%);
        }

        .payment-header {
            margin-bottom: 2rem;
        }

        .payment-header h3 {
            font-family: 'Syne', sans-serif;
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .payment-header p {
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        /* Payment Methods */
        .payment-methods {
            display: flex;
            flex-direction: column;
            gap: 1rem;
            margin-bottom: 2rem;
        }

        .payment-method {
            display: flex;
            align-items: center;
            gap: 1rem;
            padding: 1rem;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-xl);
            cursor: pointer;
            transition: all 0.3s;
        }

        .payment-method:hover {
            border-color: var(--border-gold);
        }

        .payment-method.selected {
            border-color: var(--gold);
            background: rgba(232,185,126,0.05);
        }

        .method-radio {
            width: 20px;
            height: 20px;
            border-radius: 50%;
            border: 2px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .payment-method.selected .method-radio {
            border-color: var(--gold);
        }

        .payment-method.selected .method-radio::after {
            content: '';
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background: var(--gold);
        }

        .method-icon {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background: rgba(255,255,255,0.05);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
        }

        .method-details {
            flex: 1;
        }

        .method-name {
            font-weight: 600;
            font-size: 0.95rem;
        }

        .method-desc {
            font-size: 0.75rem;
            color: var(--text-muted);
        }

        /* Card Details Form */
        .card-details {
            margin-bottom: 2rem;
            animation: slideDown 0.4s ease;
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

        .card-input-group {
            margin-bottom: 1rem;
        }

        .card-label {
            display: block;
            margin-bottom: 0.5rem;
            color: var(--text-muted);
            font-size: 0.85rem;
        }

        .card-input-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .card-input-icon {
            position: absolute;
            left: 1rem;
            color: var(--text-dim);
        }

        .card-input {
            width: 100%;
            padding: 0.9rem 1rem 0.9rem 3rem;
            background: rgba(0,0,0,0.3);
            border: 1px solid var(--border);
            border-radius: var(--radius-pill);
            color: var(--text-primary);
            font-size: 0.9rem;
            transition: all 0.3s;
            outline: none;
        }

        .card-input:focus {
            border-color: var(--gold);
            box-shadow: 0 0 0 4px rgba(232,185,126,0.1);
        }

        .card-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }

        /* UPI Options */
        .upi-options {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 0.8rem;
            margin-bottom: 2rem;
            animation: slideDown 0.4s ease;
        }

        .upi-app {
            padding: 1rem;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-xl);
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
        }

        .upi-app:hover {
            border-color: var(--border-gold);
            transform: translateY(-2px);
        }

        .upi-app.selected {
            border-color: var(--gold);
            background: rgba(232,185,126,0.05);
        }

        .upi-app .app-icon {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
        }

        .upi-app .app-name {
            font-size: 0.8rem;
            font-weight: 500;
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

        .message-container.warning {
            background: rgba(251,191,36,0.1);
            border-color: rgba(251,191,36,0.2);
            color: var(--yellow);
        }

        .message-container .material-symbols-rounded {
            font-size: 1.1rem;
        }

        /* Confirm Button */
        .btn-confirm {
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

        .btn-confirm:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 20px 40px var(--gold-glow);
        }

        .btn-confirm:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        .btn-confirm .material-symbols-rounded {
            font-size: 1.2rem;
        }

        /* Security Badge */
        .security-badge {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1rem;
            margin-top: 2rem;
            padding: 1rem;
            background: rgba(255,255,255,0.02);
            border-radius: var(--radius-pill);
            font-size: 0.8rem;
            color: var(--text-muted);
        }

        .security-badge .material-symbols-rounded {
            color: var(--teal);
            font-size: 1rem;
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
            .order-container {
                grid-template-columns: 1fr;
            }
            
            .order-summary {
                border-right: none;
                border-bottom: 1px solid var(--border);
            }
            
            .checkout-nav {
                padding: 1rem 2rem;
            }
            
            .step-line {
                width: 30px;
            }
        }

        @media (max-width: 600px) {
            body { padding: 1rem; }
            
            .order-summary, .payment-panel {
                padding: 2rem 1.5rem;
            }
            
            .order-item {
                flex-direction: column;
                align-items: center;
                text-align: center;
            }
            
            .item-image {
                width: 120px;
                height: 150px;
            }
            
            .item-price {
                flex-direction: column;
                gap: 0.5rem;
            }
            
            .card-row {
                grid-template-columns: 1fr;
            }
            
            .upi-options {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .checkout-steps {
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

    <form id="form1" runat="server">
        <!-- Checkout Navigation -->
        <nav class="checkout-nav">
            <a href="../Home.aspx" class="checkout-nav-brand">
                <div class="checkout-nav-logo">
                    <span class="material-symbols-rounded">auto_stories</span>
                </div>
                <span>Audible</span>
            </a>

            <div class="checkout-steps">
                <div class="step-item active">
                    <span class="step-number">1</span>
                    <span>Cart</span>
                </div>
                <span class="step-line"></span>
                <div class="step-item active">
                    <span class="step-number">2</span>
                    <span>Checkout</span>
                </div>
                <span class="step-line"></span>
                <div class="step-item">
                    <span class="step-number">3</span>
                    <span>Confirmation</span>
                </div>
            </div>
        </nav>

        <!-- Main Order Container -->
        <div class="order-container">
            <!-- Left Panel - Order Summary -->
            <div class="order-summary">
                <div class="summary-header">
                    <h2>Order Summary</h2>
                    <p>Review your items before placing order</p>
                </div>

                <!-- Order Items -->
                <div class="order-items">
                    <!-- This will be populated from session/database -->
                    <asp:Repeater ID="rptOrderItems" runat="server">
                        <ItemTemplate>
                            <div class="order-item">
                                <div class="item-details">
                                    <div class="item-title"><%# Eval("Title") %></div>
                                    <div class="item-author">by <%# Eval("Author") %></div>
                                    <div class="item-meta">
                                        <span class="item-format"><%# Eval("Format") %></span>
                                        <span class="item-duration">
                                            <span class="material-symbols-rounded">schedule</span>
                                            <%# Eval("Duration") %>
                                        </span>
                                    </div>
                                    <div class="item-price">
                                        <div>
                                            <span class="item-price-value">₹ <%# Eval("Price", "{0:N0}") %></span>
                                            <span class="item-price-old">₹ <%# Eval("OldPrice") %></span>
                                        </div>
                                        <div class="item-quantity">
                                            <span class="qty-btn">−</span>
                                            <span class="qty-value"><%# Eval("Quantity") %></span>
                                            <span class="qty-btn">+</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- Price Breakdown -->
                <div class="price-breakdown">
                    <div class="savings-badge">
                        <span class="material-symbols-rounded">savings</span>
                        You save ₹ 450 with Premium membership
                    </div>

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
                    <div class="breakdown-row total">
                        <span class="price-label">Total</span>
                        <span class="price-value">₹ <asp:Label ID="lblTotal" runat="server" Text="1,474"></asp:Label></span>
                    </div>
                </div>
            </div>

            <!-- Right Panel - Payment & Confirmation -->
            <div class="payment-panel">
                <div class="payment-header">
                    <h3>Payment Method</h3>
                    <p>Select your preferred payment option</p>
                </div>

                <!-- Payment Methods -->
                <div class="payment-methods" id="paymentMethods">
                    <!-- Credit Card -->
                    <div class="payment-method selected" data-method="card">
                        <div class="method-radio"></div>
                        <div class="method-icon">💳</div>
                        <div class="method-details">
                            <div class="method-name">Credit / Debit Card</div>
                            <div class="method-desc">Pay with Visa, Mastercard, RuPay</div>
                        </div>
                    </div>

                    <!-- UPI -->
                    <div class="payment-method" data-method="upi">
                        <div class="method-radio"></div>
                        <div class="method-icon">📱</div>
                        <div class="method-details">
                            <div class="method-name">UPI</div>
                            <div class="method-desc">Google Pay, PhonePe, Paytm</div>
                        </div>
                    </div>

                    <!-- Net Banking -->
                    <div class="payment-method" data-method="netbanking">
                        <div class="method-radio"></div>
                        <div class="method-icon">🏦</div>
                        <div class="method-details">
                            <div class="method-name">Net Banking</div>
                            <div class="method-desc">All major banks supported</div>
                        </div>
                    </div>
                </div>

                <!-- Card Details Form (shown for card payment) -->
                <div class="card-details" id="cardDetails">
                    <div class="card-input-group">
                        <label class="card-label">Card Number</label>
                        <div class="card-input-wrapper">
                            <span class="card-input-icon material-symbols-rounded">credit_card</span>
                            <input type="text" class="card-input" placeholder="1234 5678 9012 3456" id="cardNumber" />
                        </div>
                    </div>

                    <div class="card-row">
                        <div class="card-input-group">
                            <label class="card-label">Expiry Date</label>
                            <div class="card-input-wrapper">
                                <span class="card-input-icon material-symbols-rounded">calendar_month</span>
                                <input type="text" class="card-input" placeholder="MM/YY" id="expiryDate" />
                            </div>
                        </div>

                        <div class="card-input-group">
                            <label class="card-label">CVV</label>
                            <div class="card-input-wrapper">
                                <span class="card-input-icon material-symbols-rounded">lock</span>
                                <input type="password" class="card-input" placeholder="***" id="cvv" maxlength="3" />
                            </div>
                        </div>
                    </div>

                    <div class="card-input-group">
                        <label class="card-label">Name on Card</label>
                        <div class="card-input-wrapper">
                            <span class="card-input-icon material-symbols-rounded">person</span>
                            <input type="text" class="card-input" placeholder="John Doe" id="cardName" />
                        </div>
                    </div>
                </div>

                <!-- UPI Options (shown for UPI payment) -->
                <div class="upi-options" id="upiOptions" style="display: none;">
                    <div class="upi-app selected" data-upi="gpay">
                        <div class="app-icon">📱</div>
                        <div class="app-name">Google Pay</div>
                    </div>
                    <div class="upi-app" data-upi="phonepe">
                        <div class="app-icon">📞</div>
                        <div class="app-name">PhonePe</div>
                    </div>
                    <div class="upi-app" data-upi="paytm">
                        <div class="app-icon">🅿️</div>
                        <div class="app-name">Paytm</div>
                    </div>
                    <div class="upi-app" data-upi="amazonpay">
                        <div class="app-icon">🛒</div>
                        <div class="app-name">Amazon Pay</div>
                    </div>
                    <div class="upi-app" data-upi="bhim">
                        <div class="app-icon">🇮🇳</div>
                        <div class="app-name">BHIM UPI</div>
                    </div>
                    <div class="upi-app" data-upi="other">
                        <div class="app-icon">🔗</div>
                        <div class="app-name">Other UPI</div>
                    </div>
                </div>

                <!-- Message Label -->
                <asp:Label ID="lblMsg" runat="server" Visible="false">
                    <div class="message-container">
                        <span class="material-symbols-rounded">info</span>
                        <asp:Label ID="lblMessageText" runat="server"></asp:Label>
                    </div>
                </asp:Label>

                <!-- Confirm Button -->
                <asp:Button ID="btnConfirm" runat="server"
                    Text="Place Order"
                    CssClass="btn-confirm"
                    OnClick="btnConfirm_Click" />

                <!-- Security Badge -->
                <div class="security-badge">
                    <span class="material-symbols-rounded">lock</span>
                    <span>256-bit SSL Secure Payment</span>
                    <span class="material-symbols-rounded">verified</span>
                </div>
            </div>
        </div>
    </form>

    <!-- ============================================================
         JAVASCRIPT
    ============================================================ -->
    <script>
        // Payment method selection
        const paymentMethods = document.querySelectorAll('.payment-method');
        const cardDetails = document.getElementById('cardDetails');
        const upiOptions = document.getElementById('upiOptions');

        paymentMethods.forEach(method => {
            method.addEventListener('click', function() {
                // Remove selected class from all methods
                paymentMethods.forEach(m => m.classList.remove('selected'));
                this.classList.add('selected');

                // Show/hide relevant payment forms
                const methodType = this.dataset.method;
                
                if (methodType === 'card') {
                    cardDetails.style.display = 'block';
                    upiOptions.style.display = 'none';
                } else if (methodType === 'upi') {
                    cardDetails.style.display = 'none';
                    upiOptions.style.display = 'grid';
                } else {
                    cardDetails.style.display = 'none';
                    upiOptions.style.display = 'none';
                    // Net banking would go here
                }
            });
        });

        // UPI app selection
        const upiApps = document.querySelectorAll('.upi-app');
        upiApps.forEach(app => {
            app.addEventListener('click', function() {
                upiApps.forEach(a => a.classList.remove('selected'));
                this.classList.add('selected');
            });
        });

        // Quantity buttons
        document.querySelectorAll('.qty-btn').forEach(btn => {
            btn.addEventListener('click', function() {
                const qtySpan = this.parentElement.querySelector('.qty-value');
                let qty = parseInt(qtySpan.textContent);
                
                if (this.textContent === '+') {
                    qty++;
                } else if (this.textContent === '−' && qty > 1) {
                    qty--;
                }
                
                qtySpan.textContent = qty;
                updateTotal();
            });
        });

        function updateTotal() {
            // This would update the total based on quantities
            // For demo purposes, we'll just show a toast
            showToast('Price updated');
        }

        // Card number formatting
        const cardNumber = document.getElementById('cardNumber');
        if (cardNumber) {
            cardNumber.addEventListener('input', function(e) {
                let value = e.target.value.replace(/\s/g, '').replace(/\D/g, '');
                let formatted = '';
                
                for (let i = 0; i < value.length; i++) {
                    if (i > 0 && i % 4 === 0) {
                        formatted += ' ';
                    }
                    formatted += value[i];
                }
                
                e.target.value = formatted;
            });
        }

        // Expiry date formatting
        const expiryDate = document.getElementById('expiryDate');
        if (expiryDate) {
            expiryDate.addEventListener('input', function(e) {
                let value = e.target.value.replace(/\D/g, '');
                
                if (value.length >= 2) {
                    let month = value.substring(0, 2);
                    if (parseInt(month) > 12) month = '12';
                    if (parseInt(month) < 1) month = '01';
                    
                    if (value.length >= 4) {
                        let year = value.substring(2, 4);
                        e.target.value = month + '/' + year;
                    } else if (value.length > 2) {
                        e.target.value = month + '/' + value.substring(2);
                    } else {
                        e.target.value = month;
                    }
                } else {
                    e.target.value = value;
                }
            });
        }

        // CVV - numbers only
        const cvv = document.getElementById('cvv');
        if (cvv) {
            cvv.addEventListener('input', function(e) {
                e.target.value = e.target.value.replace(/\D/g, '');
            });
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
            @keyframes slideDown {
                from { opacity: 0; transform: translateY(-20px); }
                to { opacity: 1; transform: translateY(0); }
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

        // Form validation before submit
        const form = document.getElementById('form1');
        form.addEventListener('submit', function(e) {
            // Check if a payment method is selected
            const selectedMethod = document.querySelector('.payment-method.selected');
            if (!selectedMethod) {
                e.preventDefault();
                showToast('Please select a payment method');
                return;
            }

            // Validate card details if card payment selected
            if (selectedMethod.dataset.method === 'card') {
                const cardNum = document.getElementById('cardNumber').value;
                const expiry = document.getElementById('expiryDate').value;
                const cvv = document.getElementById('cvv').value;
                const cardName = document.getElementById('cardName').value;

                if (!cardNum || !expiry || !cvv || !cardName) {
                    e.preventDefault();
                    showToast('Please fill all card details');
                }
            }
        });
    </script>

    <!-- Server-side helper methods -->
    <script runat="server">
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Load order items from session or database
                LoadOrderItems();
            }
        }

        private void LoadOrderItems()
        {
            // This method should load the order items from session/cart
            // For now, we'll just show a sample if no data
            if (rptOrderItems.Items.Count == 0)
            {
                // You might want to show a message or redirect if cart is empty
                lblMsg.Visible = true;
                lblMessageText.Text = "Your cart is empty. Please add items before checkout.";
            }
        }
    </script>
</body>
</html>