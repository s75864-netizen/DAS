<%@ page import="java.sql.*" %>
<%
    if(session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String orderID = request.getParameter("orderID");
    String paymentMethod = request.getParameter("paymentMethod");
    String paymentStatus = request.getParameter("paymentStatus");
    
    if(orderID == null) {
        response.sendRedirect("customerDashboard.jsp");
        return;
    }
    
    if(paymentMethod == null) paymentMethod = "Cash";
    if(paymentStatus == null) paymentStatus = "Pending";
    
    String customerName = (String) session.getAttribute("username");
    double totalAmount = 0.00;
    String orderDate = "";
    
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dassystem", "root", "admin");
        
        String sql = "SELECT o.orderDate, COALESCE((SELECT SUM(subtotal) FROM orderItem WHERE orderID = o.orderID), 0) as total " +
                     "FROM orders o WHERE o.orderID = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setInt(1, Integer.parseInt(orderID));
        rs = pstmt.executeQuery();
        
        if(rs.next()) {
            totalAmount = rs.getDouble("total");
            java.sql.Date dateSql = rs.getDate("orderDate");
            if(dateSql != null) {
                java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd MMM yyyy, hh:mm a");
                orderDate = sdf.format(dateSql);
            }
        }
    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        try { if(rs != null) rs.close(); if(pstmt != null) pstmt.close(); if(conn != null) conn.close(); } catch(Exception e) {}
    }
    
    String transactionRef = "TP" + System.currentTimeMillis();
    
    boolean isCash = "Cash".equalsIgnoreCase(paymentMethod);
    boolean isPaid = "Paid".equalsIgnoreCase(paymentStatus);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Order Confirmation - DAS Coffee</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .success-container {
            max-width: 520px;
            margin: 50px auto;
            background: #f5efe9;
            border-radius: 32px;
            padding: 40px;
            text-align: center;
            box-shadow: 0 12px 40px rgba(0,0,0,0.12);
            border: 1px solid #eee5dc;
        }
        .success-icon {
            font-size: 72px;
            margin-bottom: 10px;
        }
        .success-container h2 {
            color: #3e2c1f;
            font-size: 26px;
            font-weight: 700;
            margin-bottom: 4px;
        }
        .success-container .sub-title {
            color: #7a5a44;
            font-size: 14px;
            margin-bottom: 20px;
        }
        .order-number {
            font-size: 44px;
            font-weight: 800;
            color: #6d4c3d;
            margin: 10px 0 20px;
            letter-spacing: -1px;
            background: white;
            padding: 10px 20px;
            border-radius: 16px;
            display: inline-block;
            border: 2px solid #d6c8bc;
        }
        .order-details {
            text-align: left;
            background: white;
            border-radius: 16px;
            padding: 20px 24px;
            margin: 20px 0;
            border: 1px solid #eee5dc;
        }
        .order-details .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid #f0e8e0;
            font-size: 14px;
        }
        .order-details .detail-row:last-child {
            border-bottom: none;
        }
        .order-details .label {
            color: #7a5a44;
            font-weight: 600;
        }
        .order-details .value {
            color: #3e2c1f;
            font-weight: 600;
        }
        .order-details .value.status-success {
            color: #3e8e5e;
        }
        .order-details .value.status-pending {
            color: #b06a2e;
        }
        .instruction-box {
            padding: 18px 22px;
            border-radius: 16px;
            margin: 20px 0;
            text-align: left;
        }
        .instruction-box.cash-box {
            background: #fff0e0;
            border-left: 5px solid #b06a2e;
        }
        .instruction-box.cash-box h4 {
            color: #5a3a2a;
            margin-bottom: 8px;
            font-size: 15px;
        }
        .instruction-box.cash-box p {
            margin: 4px 0;
            color: #5a3a2a;
            font-size: 14px;
        }
        .instruction-box.success-box {
            background: #e6f2e9;
            border-left: 5px solid #3e8e5e;
        }
        .instruction-box.success-box h4 {
            color: #1c5a3a;
            margin-bottom: 8px;
            font-size: 15px;
        }
        .instruction-box.success-box p {
            margin: 4px 0;
            color: #1c5a3a;
            font-size: 14px;
        }
        .action-buttons {
            display: flex;
            gap: 12px;
            justify-content: center;
            flex-wrap: wrap;
            margin-top: 25px;
        }
        .btn-dashboard {
            background: #6d4c3d;
            color: white;
            padding: 12px 28px;
            border-radius: 40px;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            transition: background 0.2s;
            box-shadow: 0 4px 14px rgba(109, 76, 61, 0.25);
            display: inline-block;
        }
        .btn-dashboard:hover {
            background: #5a3f32;
        }
        .btn-order-more {
            background: #c7783c;
            color: white;
            padding: 12px 28px;
            border-radius: 40px;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            transition: background 0.2s;
            box-shadow: 0 4px 14px rgba(199, 120, 60, 0.25);
            display: inline-block;
        }
        .btn-order-more:hover {
            background: #b0642e;
        }
        .header {
            background: #3e2c1f;
            color: white;
            padding: 28px 24px;
            text-align: center;
            border-bottom: 3px solid #7a5a44;
            box-shadow: 0 4px 20px rgba(0,0,0,0.20);
        }
        .header h1 {
            font-size: 30px;
            font-weight: 700;
            letter-spacing: -0.5px;
        }
        .footer {
            background: #3e2c1f;
            color: #d6c8bc;
            text-align: center;
            padding: 28px 20px;
            margin-top: 50px;
            border-top: 2px solid #7a5a44;
            font-size: 14px;
        }
        @media (max-width: 480px) {
            .success-container { padding: 24px 20px; margin: 20px 16px; }
            .order-number { font-size: 32px; }
            .action-buttons { flex-direction: column; align-items: center; }
            .action-buttons a { width: 100%; text-align: center; }
        }
    </style>
</head>
<body>

<div class="header">
    <h1>Order Confirmation</h1>
</div>

<div class="success-container">
    
    <!-- ICON BERBEZA -->
    <% if(isCash) { %>
        <div class="success-icon">?</div>
        <h2>Order Received!</h2>
        <p class="sub-title">Your order has been placed successfully</p>
    <% } else { %>
        <div class="success-icon">?</div>
        <h2>Payment Successful!</h2>
        <p class="sub-title">Your order has been confirmed</p>
    <% } %>
    
    <div class="order-number">#<%= orderID %></div>
    
    <div class="order-details">
        <div class="detail-row">
            <span class="label">Guest</span>
            <span class="value"><%= customerName %></span>
        </div>
        <div class="detail-row">
            <span class="label">Order</span>
            <span class="value">Coffee Order</span>
        </div>
        <div class="detail-row">
            <span class="label">Transaction</span>
            <span class="value"><%= transactionRef %></span>
        </div>
        <div class="detail-row">
            <span class="label">Total Amount</span>
            <span class="value">RM <%= String.format("%.2f", totalAmount) %></span>
        </div>
        <div class="detail-row">
            <span class="label">Date</span>
            <span class="value"><%= orderDate %></span>
        </div>
        <div class="detail-row">
            <span class="label">Payment Method</span>
            <span class="value"><%= paymentMethod %></span>
        </div>
        <div class="detail-row">
            <span class="label">Status</span>
            <% if(isCash) { %>
                <span class="value status-pending">? Pending Payment</span>
            <% } else { %>
                <span class="value status-success">? Payment Successful!</span>
            <% } %>
        </div>
    </div>
    
    <!-- NOTIFICATION BERBEZA -->
    <% if(isCash) { %>
        <div class="instruction-box cash-box">
            <h4>? What happens next?</h4>
            <p>1?? Barista will prepare your order</p>
            <p>2?? When ready, proceed to Cashier Counter</p>
            <p>3?? Pay with <strong>Cash</strong> and collect your drinks</p>
            <p style="margin-top: 8px; font-weight: 600; color: #b06a2e;">?? Please bring your Order ID (#<%= orderID %>) for payment reference</p>
        </div>
    <% } else { %>
        <div class="instruction-box success-box">
            <h4>? Payment Confirmed!</h4>
            <p>Your payment has been successfully processed.</p>
            <p>Barista will prepare your order shortly.</p>
            <p style="margin-top: 8px;">? A confirmation email has been sent to your registered email address.</p>
        </div>
    <% } %>
    
    <div class="action-buttons">
        <a href="customerDashboard.jsp" class="btn-dashboard">? My Dashboard</a>
        <a href="product.jsp" class="btn-order-more">? Order More</a>
    </div>
</div>

<div class="footer">
    <p>&copy; 2026 DAS Coffee System - Serving the best beverages</p>
</div>

</body>
</html>