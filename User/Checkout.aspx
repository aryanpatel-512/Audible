<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="Audible.User.Checkout" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Checkout · Audible Premium</title>

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="crossorigin" />
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@24,400,1,0" />

    <style>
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
            --border: rgba(255,255,255,0.07);
            --border-gold: rgba(232,185,126,0.25);
            --text-primary: #f5f5f5;
            --text-muted: rgba(255,255,255,0.5);
            --teal: #34d399;
            --red: #f87171;
            --green: #34d399;
            --radius-xl: 24px;
            --radius-2xl: 32px;
            --radius-pill: 999px;
            --shadow-card: 0 20px 60px -15px rgba(0,0,0,0.7);
            --transition: cubic-bezier(0.23,1,0.32,1);
        }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg-deep);
            color: var(--text-primary);
            min-height: 100vh;
            padding: 2rem;
        }

        .bg-mesh {
            position: fixed;
            inset: 0;
            z-index: 0;
            pointer-events: none;
            background: radial-gradient(ellipse 80% 60% at 20% 10%, rgba(120,60,200,0.12) 0%, transparent 60%),
                        radial-gradient(ellipse 60% 50% at 80% 80%, rgba(232,185,126,0.10) 0%, transparent 55%),
                        var(--bg-deep);
        }

        #form1 {
            position: relative;
            z-index: 10;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Navbar */
        .navbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 1rem 2rem;
            background: rgba(12,12,14,0.75);
            backdrop-filter: blur(28px);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            margin-bottom: 2rem;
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
        }

        .nav-brand-name {
            font-family: 'Syne', sans-serif;
            font-size: 1.5rem;
            font-weight: 800;
            background: linear-gradient(90deg, #fff 0%, var(--gold) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Checkout Container */
        .checkout-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2rem;
        }

        /* Left Panel - Checkout Form */
        .checkout-form {
            background: rgba(255,255,255,0.02);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            padding: 2rem;
            backdrop-filter: blur(20px);
        }

        .form-section {
            margin-bottom: 2rem;
        }

        .form-section h3 {
            font-family: 'Syne', sans-serif;
            font-size: 1.3rem;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .form-group {
            margin-bottom: 1.2rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        .form-control {
            width: 100%;
            padding: 0.8rem 1rem;
            background: rgba(0,0,0,0.3);
            border: 1px solid var(--border);
            border-radius: var(--radius-pill);
            color: var(--text-primary);
            font-size: 0.9rem;
            transition: all 0.3s;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--gold);
        }

        textarea.form-control {
            resize: vertical;
            min-height: 80px;
            border-radius: var(--radius-xl);
        }

        select.form-control {
            cursor: pointer;
        }

        /* Right Panel - Order Summary */
        .order-summary {
            background: rgba(255,255,255,0.02);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            padding: 2rem;
            backdrop-filter: blur(20px);
            height: fit-content;
            position: sticky;
            top: 100px;
        }

        .order-summary h3 {
            font-family: 'Syne', sans-serif;
            font-size: 1.3rem;
            margin-bottom: 1.5rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid var(--border);
        }

        .book-details {
            display: flex;
            gap: 1rem;
            padding: 1rem;
            background: var(--bg-card);
            border-radius: var(--radius-xl);
            margin-bottom: 1.5rem;
        }

        .book-icon {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
        }

        .book-info h4 {
            font-size: 1rem;
            margin-bottom: 0.3rem;
        }

        .book-info p {
            font-size: 0.85rem;
            color: var(--text-muted);
        }

        .price-breakdown {
            margin: 1.5rem 0;
        }

        .breakdown-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 0.8rem;
            font-size: 0.9rem;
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
            font-size: 1.3rem;
        }

        .price-label {
            color: var(--text-muted);
        }

        .price-value {
            font-weight: 600;
        }

        .btn-checkout {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            border: none;
            border-radius: var(--radius-pill);
            color: #1a0f00;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: all 0.3s;
            margin-top: 1rem;
        }

        .btn-checkout:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px var(--gold-glow);
        }

        .btn-secondary {
            width: 100%;
            padding: 1rem;
            background: transparent;
            border: 1px solid var(--border);
            border-radius: var(--radius-pill);
            color: var(--text-muted);
            font-size: 0.9rem;
            cursor: pointer;
            transition: all 0.3s;
            margin-top: 0.5rem;
        }

        .btn-secondary:hover {
            border-color: var(--gold);
            color: var(--gold);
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

        .secure-badge {
            text-align: center;
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 1px solid var(--border);
            font-size: 0.8rem;
            color: var(--text-muted);
        }

        @media (max-width: 800px) {
            .checkout-container {
                grid-template-columns: 1fr;
            }
            body { padding: 1rem; }
        }
    </style>
</head>
<body>
    <div class="bg-mesh"></div>

    <form id="form1" runat="server">
        <nav class="navbar">
            <a href="../Home.aspx" class="nav-brand">
                <div class="nav-logo-ring">
                    <span class="material-symbols-rounded">auto_stories</span>
                </div>
                <span class="nav-brand-name">Audible</span>
            </a>
            <div class="nav-actions">
                <span>Secure Checkout</span>
            </div>
        </nav>

        <div class="checkout-container">
            <!-- Left Panel - Checkout Form -->
            <div class="checkout-form">
                <div class="form-section">
                    <h3>
                        <span class="material-symbols-rounded">person</span>
                        Personal Information
                    </h3>
                    
                    <div class="form-group">
                        <label>Full Name *</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="John Doe"></asp:TextBox>
                    </div>
                    
                    <div class="form-group">
                        <label>Email Address *</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="john@example.com" TextMode="Email"></asp:TextBox>
                    </div>
                    
                    <div class="form-group">
                        <label>Phone Number *</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="9876543210" MaxLength="10"></asp:TextBox>
                    </div>
                </div>

                <div class="form-section">
                    <h3>
                        <span class="material-symbols-rounded">location_on</span>
                        Shipping Address
                    </h3>
                    
                    <div class="form-group">
                        <label>Complete Address *</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="Street address, city, state, pincode"></asp:TextBox>
                    </div>
                </div>

                <div class="form-section">
                    <h3>
                        <span class="material-symbols-rounded">payment</span>
                        Payment Method
                    </h3>
                    
                    <div class="form-group">
                        <asp:DropDownList ID="ddlPaymentMethod" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">Select Payment Method</asp:ListItem>
                            <asp:ListItem Value="Credit Card">💳 Credit Card</asp:ListItem>
                            <asp:ListItem Value="Debit Card">💳 Debit Card</asp:ListItem>
                            <asp:ListItem Value="UPI">📱 UPI (Google Pay, PhonePe, etc.)</asp:ListItem>
                            <asp:ListItem Value="Net Banking">🏦 Net Banking</asp:ListItem>
                            <asp:ListItem Value="COD">💵 Cash on Delivery</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <!-- Message Label -->
                <asp:Label ID="lblMsg" runat="server" Visible="false">
                    <div class="message-container">
                        <span class="material-symbols-rounded">info</span>
                        <asp:Label ID="lblMessageText" runat="server"></asp:Label>
                    </div>
                </asp:Label>

                <!-- Action Buttons -->
                <asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order" CssClass="btn-checkout" OnClick="btnPlaceOrder_Click" />
                <asp:Button ID="btnBackToCart" runat="server" Text="← Back to Cart" CssClass="btn-secondary" OnClick="btnBackToCart_Click" />
            </div>

            <!-- Right Panel - Order Summary -->
            <div class="order-summary">
                <h3>Order Summary</h3>
                
                <div class="book-details">
                    <div class="book-icon">📚</div>
                    <div class="book-info">
                        <h4><asp:Label ID="lblBookTitle" runat="server"></asp:Label></h4>
                        <p>by <asp:Label ID="lblBookAuthor" runat="server"></asp:Label></p>
                        <p style="margin-top: 5px;"><strong><asp:Label ID="lblBookPrice" runat="server"></asp:Label></strong></p>
                    </div>
                </div>

                <div class="price-breakdown">
                    <div class="breakdown-row">
                        <span class="price-label">Quantity</span>
                        <span class="price-value"><asp:Label ID="lblQuantity" runat="server"></asp:Label></span>
                    </div>
                    <div class="breakdown-row">
                        <span class="price-label">Subtotal</span>
                        <span class="price-value"><asp:Label ID="lblSubtotal" runat="server"></asp:Label></span>
                    </div>
                    <div class="breakdown-row">
                        <span class="price-label">Tax (GST 18%)</span>
                        <span class="price-value"><asp:Label ID="lblTax" runat="server"></asp:Label></span>
                    </div>
                    <div class="breakdown-row" id="discountRow" runat="server" visible="false">
                        <span class="price-label">Discount</span>
                        <span class="price-value" style="color: var(--teal);">-<asp:Label ID="lblDiscount" runat="server"></asp:Label></span>
                    </div>
                    <div class="breakdown-row total">
                        <span class="price-label">Total Amount</span>
                        <span class="price-value"><asp:Label ID="lblTotal" runat="server"></asp:Label></span>
                    </div>
                </div>

                <div class="secure-badge">
                    <span class="material-symbols-rounded">lock</span>
                    Secure checkout powered by Razorpay
                </div>
            </div>
        </div>
    </form>
</body>
</html>