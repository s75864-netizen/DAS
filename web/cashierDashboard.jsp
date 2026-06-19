<%@ page import="java.sql.*, java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cashier Dashboard - Coffee Shop</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css">
    <style>
    .alert-warning { background: #fff0e0; border-left: 5px solid #b06a2e; padding: 14px 18px; border-radius: 14px; margin: 12px 0; color: #8a5a2a; font-weight: 500; }
    .orders-table { width: 100%; border-collapse: collapse; background: white; border-radius: 18px; overflow: hidden; box-shadow: 0 2px 12px rgba(0,0,0,0.04); }
    .orders-table th { background: #e8ddd4; color: #3e2c1f; padding: 15px 18px; text-align: left; font-weight: 700; font-size: 13px; letter-spacing: 0.4px; text-transform: uppercase; }
    .orders-table td { padding: 15px 18px; border-bottom: 1px solid #eee5dc; color: #3e2c1f; font-size: 14px; }
    .orders-table tr:last-child td { border-bottom: none; }
    .orders-table tr:hover { background: #faf6f2; }
    .btn-confirm { background: #3e8e5e; color: white; border: none; padding: 9px 22px; border-radius: 30px; cursor: pointer; font-weight: 600; font-size: 13px; transition: background 0.2s, transform 0.15s; box-shadow: 0 2px 10px rgba(62, 142, 94, 0.20); }
    .btn-confirm:hover { background: #2f7a4d; transform: translateY(-1px); }
    .logout-btn { background: #7a5a44; color: white; padding: 11px 26px; text-decoration: none; border-radius: 40px; display: inline-block; font-weight: 600; font-size: 14px; transition: background 0.25s, transform 0.15s; }
    .logout-btn:hover { background: #634b38; transform: translateY(-1px); }
    .tab-btn { background: #f5efe9; border: none; padding: 13px 32px; border-radius: 50px; cursor: pointer; font-weight: 600; color: #3e2c1f; font-size: 14px; transition: background 0.2s, transform 0.15s, box-shadow 0.2s; box-shadow: 0 2px 6px rgba(0,0,0,0.04); }
    .tab-btn:hover { background: #e8ddd4; transform: translateY(-1px); }
    .tab-btn.active { background: #6d4c3d; color: white; box-shadow: 0 4px 14px rgba(109, 76, 61, 0.30); }
    .tab-content { display: none; background: #f5efe9; border-radius: 24px; padding: 28px; overflow-x: auto; box-shadow: 0 6px 24px rgba(0,0,0,0.06); }
    .tab-content.active { display: block; }
    .tabs { display: flex; gap: 14px; margin-bottom: 28px; flex-wrap: wrap; align-items: center; }
    .header { background: #3e2c1f; color: white; padding: 28px 24px; text-align: center; border-bottom: 3px solid #7a5a44; box-shadow: 0 4px 20px rgba(0,0,0,0.20); }
    .container { max-width: 1400px; margin: 32px auto; padding: 0 28px; }
    .welcome { background: linear-gradient(145deg, #7a5a44, #4a3225); color: white; padding: 34px 32px; border-radius: 24px; margin-bottom: 32px; text-align: center; box-shadow: 0 8px 28px rgba(0,0,0,0.18); }
    .message { padding: 13px 18px; border-radius: 14px; margin-bottom: 20px; font-size: 14px; font-weight: 500; }
    .message.success { background: #e6f2e9; color: #1c5a3a; border-left: 5px solid #3e8e5e; }
    .footer { background: #3e2c1f; color: #d6c8bc; text-align: center; padding: 28px 20px; margin-top: 50px; border-top: 2px solid #7a5a44; font-size: 14px; }
</style>
</head>
<body>

<div class="header">
    <h1>Cashier Dashboard</h1>
    <p>Manage payments for completed orders</p>
</div>

<div class="container">
    <%
        if(session.getAttribute("username") == null || !"cashier".equals(session.getAttribute("role"))) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String cashierName = (String) session.getAttribute("username");
        String message = request.getParameter("message");
        String error = request.getParameter("error");
        SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");
    %>
    
    <div class="welcome">
        <h2>Welcome, <%= cashierName %></h2>
        <p>Orders that are ready for pickup and payment</p>
    </div>
    
    <% if(message != null) { %>
        <div class="message success"><%= message %></div>
    <% } %>
    <% if(error != null) { %>
        <div class="alert-warning">?? <%= error %></div>
    <% } %>
    
    <div class="tabs">
        <button class="tab-btn active" onclick="showTab('ready')">Ready for Payment</button>
        <button class="tab-btn" onclick="showTab('all')">All Orders</button>
        <a href="logout.jsp" class="logout-btn" style="margin-left: auto;">Logout</a>
    </div>
    
    <!-- READY FOR PAYMENT TAB -->
    <div id="readyTab" class="tab-content active">
        <h3>Orders Ready for Pickup &amp; Payment (Cash Only)</h3>
        <table class="orders-table">
            <thead><tr><th>Order ID</th><th>Customer</th><th>Date</th><th>Total (RM)</th><th>Payment Method</th><th>Action</th></tr></thead>
            <tbody>
            <%
                Connection conn = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dassystem", "root", "admin");
                    
                    String sql = "SELECT o.orderID, o.orderDate, c.username as customerName, " +
                                "COALESCE((SELECT SUM(subtotal) FROM orderItem WHERE orderID = o.orderID), 0) as total, " +
                                "p.paymentType " +
                                "FROM orders o " +
                                "JOIN customer c ON o.userID = c.userID " +
                                "LEFT JOIN payment p ON o.orderID = p.orderID " +
                                "WHERE o.orderStatus = 'Completed' " +
                                "AND p.paymentStatus = 'Pending' " +
                                "AND p.paymentType = 'Cash' " +
                                "ORDER BY o.orderID DESC";
                    
                    pstmt = conn.prepareStatement(sql);
                    rs = pstmt.executeQuery();
                    boolean hasRows = false;
                    while(rs.next()) {
                        hasRows = true;
                        java.sql.Date orderDateSql = rs.getDate("orderDate");
                        String formattedDate = (orderDateSql != null) ? sdf.format(orderDateSql) : "-";
            %>
                        <tr>
                            <td><%= rs.getInt("orderID") %></td>
                            <td><%= rs.getString("customerName") %></td>
                            <td><%= formattedDate %></td>
                            <td>RM <%= String.format("%.2f", rs.getDouble("total")) %></td>
                            <td>Cash</a></td>
                            <td><button class="btn-confirm" onclick="confirmPayment(<%= rs.getInt("orderID") %>, '<%= rs.getString("customerName") %>', <%= rs.getDouble("total") %>, 'Cash')">Confirm Payment</button></a></td>
                        </tr>
            <%
                    }
                    if(!hasRows) out.println("<tr><td colspan='6' style='text-align:center; padding:30px;'>No cash payments pending.</a></td>");
                } catch(Exception e) { out.println("<tr><td colspan='6' style='color:red;'>Error: " + e.getMessage() + "</a></tr>");
                } finally { try { if(rs != null) rs.close(); if(pstmt != null) pstmt.close(); if(conn != null) conn.close(); } catch(Exception e) {} }
            %>
            </tbody>
        </table>
    </div>
    
    <!-- ALL ORDERS TAB -->
    <div id="allTab" class="tab-content">
        <h3>All Orders</h3>
        <table class="orders-table">
            <thead><tr><th>Order ID</th><th>Customer</th><th>Date</th><th>Total (RM)</th><th>Order Status</th><th>Payment Method</th><th>Payment Status</th></tr></thead>
            <tbody>
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dassystem", "root", "admin");
                    
                    // FIXED QUERY - menggunakan subquery untuk total (tak guna JOIN orderItem)
                    String sql = "SELECT o.orderID, o.orderDate, o.orderStatus, c.username as customerName, " +
                                "COALESCE((SELECT SUM(subtotal) FROM orderItem WHERE orderID = o.orderID), 0) as total, " +
                                "p.paymentType, p.paymentStatus " +
                                "FROM orders o " +
                                "JOIN customer c ON o.userID = c.userID " +
                                "LEFT JOIN payment p ON o.orderID = p.orderID " +
                                "ORDER BY o.orderID DESC LIMIT 50";
                    
                    pstmt = conn.prepareStatement(sql);
                    rs = pstmt.executeQuery();
                    boolean hasRows = false;
                    while(rs.next()) {
                        hasRows = true;
                        String payStatus = rs.getString("paymentStatus");
                        String paymentType = rs.getString("paymentType");
                        if(payStatus == null) payStatus = "Pending";
                        if(paymentType == null) paymentType = "-";
                        java.sql.Date orderDateSql = rs.getDate("orderDate");
                        String formattedDate = (orderDateSql != null) ? sdf.format(orderDateSql) : "-";
            %>
                        <tr>
                            <td><%= rs.getInt("orderID") %></td>
                            <td><%= rs.getString("customerName") %></td>
                            <td><%= formattedDate %></td>
                            <td>RM <%= String.format("%.2f", rs.getDouble("total")) %></td>
                            <td><%= rs.getString("orderStatus") %></td>
                            <td><%= paymentType %></td>
                            <td><%= payStatus %></td>
                        </tr>
            <%
                    }
                    if(!hasRows) out.println("<tr><td colspan='7' style='text-align:center; padding:30px;'>No orders found.</a></tr>");
                } catch(Exception e) { out.println("<tr><td colspan='7' style='color:red; text-align:center;'>Error: " + e.getMessage() + "</a></tr>");
                } finally { try { if(rs != null) rs.close(); if(pstmt != null) pstmt.close(); if(conn != null) conn.close(); } catch(Exception e) {} }
            %>
            </tbody>
        </table>
    </div>
</div>

<script>
    function showTab(tab) {
        document.querySelectorAll('.tab-btn').forEach(btn => btn.classList.remove('active'));
        event.target.classList.add('active');
        document.getElementById('readyTab').classList.remove('active');
        document.getElementById('allTab').classList.remove('active');
        if(tab === 'ready') document.getElementById('readyTab').classList.add('active');
        else if(tab === 'all') document.getElementById('allTab').classList.add('active');
    }
    
    function confirmPayment(orderID, customerName, total, paymentType) {
        if(confirm('Confirm payment for Order #' + orderID + ' from ' + customerName + '?\nAmount: RM ' + total.toFixed(2) + '\nPayment Method: ' + paymentType)) {
            window.location.href = 'ConfirmCashierPaymentServlet?orderID=' + orderID + '&paymentMethod=' + encodeURIComponent(paymentType);
        }
    }
</script>

<div class="footer">
    <p>&copy; 2026 DAS Coffee System - Serving the best beverages</p>
</div>

</body>
</html>