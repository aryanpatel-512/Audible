<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OrderSuccess.aspx.cs" Inherits="Audible.User.OrderSuccess" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Order Success · Audible Premium</title>
    
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="crossorigin" />
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@24,400,1,0" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --gold: #e8b97e;
            --gold-dark: #b8885a;
            --bg-deep: #0c0c0e;
            --border: rgba(255,255,255,0.07);
            --text-primary: #f5f5f5;
            --text-muted: rgba(255,255,255,0.5);
            --teal: #34d399;
            --radius-2xl: 32px;
            --radius-pill: 999px;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg-deep);
            color: var(--text-primary);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }

        .success-container {
            max-width: 600px;
            width: 100%;
            text-align: center;
        }

        .success-card {
            background: rgba(255,255,255,0.02);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            padding: 3rem 2rem;
            backdrop-filter: blur(20px);
        }

        .success-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--teal), #059669);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
        }

        .success-icon .material-symbols-rounded {
            font-size: 3rem;
            color: white;
        }

        h1 {
            font-family: 'Syne', sans-serif;
            font-size: 2rem;
            margin-bottom: 0.5rem;
        }

        .order-id {
            font-size: 1.2rem;
            color: var(--gold);
            margin-bottom: 1rem;
        }

        .order-details {
            background: rgba(0,0,0,0.3);
            border-radius: var(--radius-pill);
            padding: 1rem;
            margin: 1.5rem 0;
            text-align: left;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 0.5rem 0;
            border-bottom: 1px solid var(--border);
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            color: var(--text-muted);
        }

        .detail-value {
            font-weight: 600;
        }

        .status-badge {
            background: rgba(52,211,153,0.1);
            color: var(--teal);
            padding: 0.2rem 0.8rem;
            border-radius: var(--radius-pill);
            font-size: 0.85rem;
        }

        .btn-group {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
        }

        .btn-primary, .btn-secondary {
            flex: 1;
            padding: 0.8rem;
            border-radius: var(--radius-pill);
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            color: #1a0f00;
            border: none;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
        }

        .btn-secondary {
            background: transparent;
            border: 1px solid var(--border);
            color: var(--text-muted);
        }

        .btn-secondary:hover {
            border-color: var(--gold);
            color: var(--gold);
        }

        @media (max-width: 500px) {
            .btn-group {
                flex-direction: column;
            }
            body { padding: 1rem; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="success-container">
            <div class="success-card">
                <div class="success-icon">
                    <span class="material-symbols-rounded">check_circle</span>
                </div>
                
                <h1>Order Confirmed!</h1>
                <p style="color: var(--text-muted); margin-bottom: 0.5rem;">Thank you for your purchase</p>
                <div class="order-id">Order #<asp:Label ID="lblOrderId" runat="server"></asp:Label></div>
                
                <div class="order-details">
                    <div class="detail-row">
                        <span class="detail-label">Order Date</span>
                        <span class="detail-value"><asp:Label ID="lblOrderDate" runat="server"></asp:Label></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Book</span>
                        <span class="detail-value"><asp:Label ID="lblBookTitle" runat="server"></asp:Label> by <asp:Label ID="lblBookAuthor" runat="server"></asp:Label></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Quantity</span>
                        <span class="detail-value"><asp:Label ID="lblQuantity" runat="server"></asp:Label></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Amount Paid</span>
                        <span class="detail-value"><asp:Label ID="lblAmount" runat="server"></asp:Label></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Payment Method</span>
                        <span class="detail-value"><asp:Label ID="lblPaymentMethod" runat="server"></asp:Label></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Status</span>
                        <span class="detail-value"><span class="status-badge"><asp:Label ID="lblStatus" runat="server"></asp:Label></span></span>
                    </div>
                </div>
                
                <p style="font-size: 0.85rem; color: var(--text-muted);">
                    A confirmation email has been sent to your registered email address.
                </p>
                
                <div class="btn-group">
                    <asp:Button ID="btnContinueShopping" runat="server" Text="Continue Shopping" CssClass="btn-primary" OnClick="btnContinueShopping_Click" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>