<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="dao.OrderDAO" %>
<%
    if(session.getAttribute("username") == null || !"customer".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String orderID = request.getParameter("orderID");
    
    // If no orderID, create order from cart
    if(orderID == null || orderID.isEmpty()) {
        List<Map<String, Object>> cart = (List<Map<String, Object>>) session.getAttribute("cart");
        if(cart != null && !cart.isEmpty()) {
            int userID = (int) session.getAttribute("userID");
            OrderDAO orderDAO = new OrderDAO();
            int newOrderID = orderDAO.createOrderWithStatus(userID, "Pending");
            
            double grandTotal = 0;
            for(Map<String, Object> item : cart) {
                int productID = (int) item.get("productID");
                int quantity = (int) item.get("quantity");
                double subtotal = (double) item.get("subtotal");
                orderDAO.addOrderItem(newOrderID, productID, quantity, subtotal);
                grandTotal += subtotal;
            }
            
            orderDAO.createPendingPayment(newOrderID, userID, grandTotal);
            session.removeAttribute("cart");
            
            orderID = String.valueOf(newOrderID);
            response.sendRedirect("payment.jsp?orderID=" + orderID);
            return;
        } else {
            response.sendRedirect("cart.jsp");
            return;
        }
    }
    
    // Get total from database
    double totalAmount = 0;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dassystem", "root", "admin");
        PreparedStatement pstmt = conn.prepareStatement("SELECT COALESCE(SUM(subtotal), 0) as total FROM orderItem WHERE orderID = ?");
        pstmt.setInt(1, Integer.parseInt(orderID));
        ResultSet rs = pstmt.executeQuery();
        if(rs.next()) {
            totalAmount = rs.getDouble("total");
        }
        rs.close();
        pstmt.close();
        conn.close();
    } catch(Exception e) {
        e.printStackTrace();
    }
    
    String username = (String) session.getAttribute("username");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Payment - DAS Coffee</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .payment-container {
            max-width: 520px;
            margin: 50px auto;
            background: #f5efe9;
            border-radius: 32px;
            padding: 40px;
            box-shadow: 0 12px 40px rgba(0,0,0,0.12);
            border: 1px solid #eee5dc;
        }
        .payment-container h2 {
            color: #3e2c1f;
            text-align: center;
            margin-bottom: 6px;
            font-size: 26px;
        }
        .payment-container .sub-title {
            text-align: center;
            color: #7a5a44;
            margin-bottom: 28px;
            font-size: 14px;
        }
        .order-summary {
            background: white;
            border-radius: 16px;
            padding: 18px 20px;
            margin-bottom: 28px;
            border: 1px solid #eee5dc;
        }
        .order-summary .row {
            display: flex;
            justify-content: space-between;
            padding: 6px 0;
            font-size: 14px;
            color: #3e2c1f;
        }
        .order-summary .row.total {
            border-top: 2px solid #e4d7cc;
            padding-top: 12px;
            margin-top: 8px;
            font-weight: 700;
            font-size: 18px;
        }
        .order-summary .row.total .amount {
            color: #6d4c3d;
        }
        .payment-options {
            display: flex;
            flex-direction: column;
            gap: 12px;
            margin-bottom: 28px;
        }
        .payment-option {
            background: white;
            border: 2px solid #d6c8bc;
            border-radius: 16px;
            padding: 16px 20px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 16px;
            transition: border-color 0.2s, box-shadow 0.2s, background 0.2s;
        }
        .payment-option:hover {
            border-color: #b09a88;
        }
        .payment-option.selected {
            border-color: #3e8e5e;
            background: #eef6f1;
            box-shadow: 0 0 0 4px rgba(62, 142, 94, 0.10);
        }
        .payment-option input[type="radio"] {
            width: 20px;
            height: 20px;
            accent-color: #6d4c3d;
            cursor: pointer;
            flex-shrink: 0;
        }
        .payment-option .option-icon {
            font-size: 32px;
            flex-shrink: 0;
        }
        .payment-option .option-info {
            flex: 1;
        }
        .payment-option .option-info .option-title {
            font-weight: 700;
            color: #3e2c1f;
            font-size: 16px;
        }
        .payment-option .option-info .option-desc {
            font-size: 12px;
            color: #7a5a44;
            margin-top: 2px;
        }
        
        /* ONLINE BANKING FORM */
        .bank-form {
            display: none;
            background: white;
            padding: 24px;
            border-radius: 20px;
            margin-top: 20px;
            border: 2px solid #d6c8bc;
        }
        .bank-form h4 {
            color: #3e2c1f;
            margin-bottom: 15px;
            font-size: 16px;
        }
        .form-group {
            margin-bottom: 18px;
        }
        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
            color: #3e2c1f;
            font-size: 14px;
        }
        .form-group select, .form-group input {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #d6c8bc;
            border-radius: 14px;
            font-size: 14px;
            background: white;
            transition: border-color 0.2s;
            color: #1f130e;
        }
        .form-group select:focus, .form-group input:focus {
            outline: none;
            border-color: #7a5a44;
            box-shadow: 0 0 0 4px rgba(122, 90, 68, 0.12);
        }
        .bank-logos {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
            margin-bottom: 15px;
        }
        .bank-logos span {
            background: #f5efe9;
            padding: 4px 14px;
            border-radius: 20px;
            font-size: 11px;
            color: #3e2c1f;
            border: 1px solid #d6c8bc;
        }
        .btn-pay {
            width: 100%;
            background: #3e8e5e;
            color: white;
            border: none;
            padding: 16px;
            border-radius: 50px;
            font-size: 17px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s, transform 0.15s;
            box-shadow: 0 4px 14px rgba(62, 142, 94, 0.30);
        }
        .btn-pay:hover {
            background: #2f7a4d;
            transform: translateY(-1px);
        }
        .btn-pay:disabled {
            background: #b09a88;
            cursor: not-allowed;
            box-shadow: none;
        }
        .btn-back {
            background: #7a5a44;
            color: white;
            padding: 12px 24px;
            border-radius: 40px;
            text-decoration: none;
            display: inline-block;
            font-weight: 600;
            font-size: 14px;
            transition: background 0.2s;
            text-align: center;
            border: none;
            cursor: pointer;
        }
        .btn-back:hover {
            background: #634b38;
        }
        .btn-back-sm {
            background: none;
            border: none;
            color: #7a5a44;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
            padding: 8px 0;
        }
        .btn-back-sm:hover {
            color: #4a2c1e;
            text-decoration: underline;
        }
        .action-row {
            display: flex;
            gap: 12px;
            margin-top: 20px;
        }
        .action-row .btn-back {
            flex: 1;
        }
        .action-row .btn-pay {
            flex: 2;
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
        .error-msg {
            background: #f8e8e6;
            color: #8a2e1e;
            padding: 12px 16px;
            border-radius: 14px;
            margin-bottom: 18px;
            border-left: 5px solid #c94a36;
            font-size: 14px;
        }
        .info-note {
            font-size: 12px;
            color: #8a7a6a;
            text-align: center;
            margin-top: 12px;
        }
        @media (max-width: 480px) {
            .payment-container { padding: 24px 20px; margin: 20px 16px; }
            .action-row { flex-direction: column; }
            .payment-option { padding: 12px 16px; }
        }
    </style>
</head>
<body>

<div class="header">
    <h1>? Payment</h1>
</div>

<div class="payment-container">
    <h2>Choose Payment Method</h2>
    <p class="sub-title">Select how you'd like to pay for your order</p>
    
    <% if(error != null) { %>
        <div class="error-msg">?? <%= error %></div>
    <% } %>
    
    <div class="order-summary">
        <div class="row">
            <span>Order ID</span>
            <span><strong>#<%= orderID %></strong></span>
        </div>
        <div class="row">
            <span>Customer</span>
            <span><%= username %></span>
        </div>
        <div class="row total">
            <span>Total Amount</span>
            <span class="amount">RM <%= String.format("%.2f", totalAmount) %></span>
        </div>
    </div>
    
    <!-- PAYMENT OPTIONS -->
    <div id="methodSelection">
        <div class="payment-options">
            <!-- CASH -->
            <div class="payment-option" onclick="selectPayment('cash')">
                <input type="radio" name="paymentMethod" id="cashRadio">
                <span class="option-icon">?</span>
                <div class="option-info">
                    <div class="option-title">Cash</div>
                    <div class="option-desc">Pay at the counter when collecting your order</div>
                </div>
            </div>
            
            <!-- ONLINE BANKING -->
            <div class="payment-option" onclick="selectPayment('online')">
                <input type="radio" name="paymentMethod" id="onlineRadio">
                <span class="option-icon">?</span>
                <div class="option-info">
                    <div class="option-title">Online Banking (FPX)</div>
                    <div class="option-desc">Pay instantly via online banking</div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- CASH FORM (Simple) -->
    <div id="cashForm" style="display:none; margin-top:20px;">
        <form action="PlaceOrderServlet" method="post">
            <input type="hidden" name="orderID" value="<%= orderID %>">
            <input type="hidden" name="paymentMethod" value="Cash">
            <button type="submit" class="btn-pay">? Confirm Order with Cash</button>
        </form>
        <div style="text-align:center; margin-top:10px;">
            <button class="btn-back-sm" onclick="backToSelection()">? Back</button>
        </div>
    </div>
    
    <!-- ONLINE BANKING FORM -->
    <div id="onlineForm" class="bank-form">
        <h4>? Online Banking Login</h4>
        
        <div class="bank-logos">
            <span>Maybank</span>
            <span>CIMB</span>
            <span>RHB</span>
            <span>Public Bank</span>
            <span>Hong Leong</span>
            <span>Bank Islam</span>
            <span>AmBank</span>
            <span>BSN</span>
        </div>
        
        <form action="PlaceOrderServlet" method="post" id="onlinePaymentForm">
            <input type="hidden" name="orderID" value="<%= orderID %>">
            <input type="hidden" name="paymentMethod" value="Online Banking">
            
            <div class="form-group">
                <label>Select Bank:</label>
                <select name="bank" required>
                    <option value="">-- Select Bank --</option>
                    <option value="Maybank">Maybank</option>
                    <option value="CIMB Bank">CIMB Bank</option>
                    <option value="RHB Bank">RHB Bank</option>
                    <option value="Public Bank">Public Bank</option>
                    <option value="Hong Leong Bank">Hong Leong Bank</option>
                    <option value="Bank Islam">Bank Islam</option>
                    <option value="Bank Rakyat">Bank Rakyat</option>
                    <option value="BSN">BSN</option>
                    <option value="AmBank">AmBank</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Username / ID:</label>
                <input type="text" name="onlineUsername" placeholder="Enter your online banking username" required>
            </div>
            
            <div class="form-group">
                <label>Password:</label>
                <input type="password" name="onlinePassword" placeholder="Enter your online banking password" required>
            </div>
            
            <button type="submit" class="btn-pay">? Pay Now</button>
        </form>
        
        <div class="info-note">
            ?? This is a simulation. No actual transaction will be processed.
        </div>
        
        <div style="text-align:center; margin-top:12px;">
            <button class="btn-back-sm" onclick="backToSelection()">? Back to payment options</button>
        </div>
    </div>
    
    <div class="action-row" style="margin-top:10px;">
        <a href="cart.jsp" class="btn-back">? Back to Cart</a>
    </div>
</div>

<script>
    function selectPayment(type) {
        // Hide all forms
        document.getElementById('cashForm').style.display = 'none';
        document.getElementById('onlineForm').style.display = 'none';
        document.getElementById('methodSelection').style.display = 'block';
        
        // Remove selected class from all options
        document.querySelectorAll('.payment-option').forEach(opt => {
            opt.classList.remove('selected');
        });
        
        if(type === 'cash') {
            document.getElementById('cashRadio').checked = true;
            document.getElementById('cashRadio').closest('.payment-option').classList.add('selected');
            document.getElementById('methodSelection').style.display = 'none';
            document.getElementById('cashForm').style.display = 'block';
        } else if(type === 'online') {
            document.getElementById('onlineRadio').checked = true;
            document.getElementById('onlineRadio').closest('.payment-option').classList.add('selected');
            document.getElementById('methodSelection').style.display = 'none';
            document.getElementById('onlineForm').style.display = 'block';
        }
    }
    
    function backToSelection() {
        document.getElementById('methodSelection').style.display = 'block';
        document.getElementById('cashForm').style.display = 'none';
        document.getElementById('onlineForm').style.display = 'none';
        document.getElementById('cashRadio').checked = false;
        document.getElementById('onlineRadio').checked = false;
        document.querySelectorAll('.payment-option').forEach(opt => {
            opt.classList.remove('selected');
        });
    }
</script>

<div class="footer">
    <p>&copy; 2026 DAS Coffee System - Serving the best beverages</p>
</div>

</body>
</html>