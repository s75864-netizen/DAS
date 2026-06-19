<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%
    if(session.getAttribute("username") == null || !"customer".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String username = (String) session.getAttribute("username");
    Integer userID = (Integer) session.getAttribute("userID");
    
    // Get customer profile from database
    String customerEmail = "";
    String customerPhone = "";
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dassystem", "root", "admin");
        PreparedStatement pstmt = conn.prepareStatement("SELECT email, phoneNumber FROM customer WHERE userID = ?");
        pstmt.setInt(1, userID);
        ResultSet rs = pstmt.executeQuery();
        if(rs.next()) {
            customerEmail = rs.getString("email");
            customerPhone = rs.getString("phoneNumber");
            if(customerPhone == null) customerPhone = "-";
        }
        rs.close();
        pstmt.close();
        conn.close();
    } catch(Exception e) {
        e.printStackTrace();
    }
    
    // Handle profile update
    String updateMessage = "";
    String updateType = "";
    String action = request.getParameter("action");
    
    if("updateProfile".equals(action)) {
        String newEmail = request.getParameter("email");
        String newPhone = request.getParameter("phoneNumber");
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dassystem", "root", "admin");
            PreparedStatement pstmt = conn.prepareStatement("UPDATE customer SET email = ?, phoneNumber = ? WHERE userID = ?");
            pstmt.setString(1, newEmail);
            pstmt.setString(2, newPhone);
            pstmt.setInt(3, userID);
            int updated = pstmt.executeUpdate();
            pstmt.close();
            conn.close();
            
            if(updated > 0) {
                updateMessage = "Profile updated successfully!";
                updateType = "success";
                customerEmail = newEmail;
                customerPhone = newPhone;
            } else {
                updateMessage = "Failed to update profile.";
                updateType = "error";
            }
        } catch(Exception e) {
            updateMessage = "Error: " + e.getMessage();
            updateType = "error";
        }
    }
    
    // Handle change password
    String passwordMessage = "";
    String passwordType = "";
    
    if("changePassword".equals(action)) {
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");
        
        // Validation
        if(newPassword.length() < 6 || newPassword.length() > 8) {
            passwordMessage = "Password must be 6-8 characters!";
            passwordType = "error";
        } else if(!newPassword.equals(confirmPassword)) {
            passwordMessage = "New password and confirm password do not match!";
            passwordType = "error";
        } else {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dassystem", "root", "admin");
                
                // Verify current password
                PreparedStatement pstmt = conn.prepareStatement("SELECT password FROM customer WHERE userID = ? AND password = ?");
                pstmt.setInt(1, userID);
                pstmt.setString(2, currentPassword);
                ResultSet rs = pstmt.executeQuery();
                
                if(rs.next()) {
                    // Update to new password
                    pstmt = conn.prepareStatement("UPDATE customer SET password = ? WHERE userID = ?");
                    pstmt.setString(1, newPassword);
                    pstmt.setInt(2, userID);
                    int updated = pstmt.executeUpdate();
                    
                    if(updated > 0) {
                        passwordMessage = "Password changed successfully! Please login again.";
                        passwordType = "success";
                        
                    } else {
                        passwordMessage = "Failed to change password.";
                        passwordType = "error";
                    }
                } else {
                    passwordMessage = "Current password is incorrect!";
                    passwordType = "error";
                }
                rs.close();
                pstmt.close();
                conn.close();
            } catch(Exception e) {
                passwordMessage = "Error: " + e.getMessage();
                passwordType = "error";
            }
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Dashboard - Coffee Shop</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css">
    <style>
    .profile-info {
        background: white;
        border-radius: 18px;
        padding: 24px;
        margin-bottom: 22px;
        box-shadow: 0 2px 12px rgba(0,0,0,0.04);
        border: 1px solid #eee5dc;
    }
    .profile-field {
        margin-bottom: 16px;
        padding-bottom: 12px;
        border-bottom: 1px solid #eee5dc;
    }
    .profile-field:last-child {
        border-bottom: none;
        margin-bottom: 0;
        padding-bottom: 0;
    }
    .profile-field label {
        font-weight: 700;
        color: #3e2c1f;
        width: 130px;
        display: inline-block;
        font-size: 14px;
    }
    .profile-field span {
        color: #7a5a44;
        font-weight: 500;
    }
    .edit-form, .password-form {
        background: white;
        border-radius: 18px;
        padding: 24px;
        margin-top: 22px;
        display: none;
        border: 1px solid #eee5dc;
        box-shadow: 0 2px 12px rgba(0,0,0,0.04);
    }
    .edit-form .form-group, .password-form .form-group {
        margin-bottom: 18px;
    }
    .edit-form label, .password-form label {
        display: block;
        margin-bottom: 8px;
        font-weight: 700;
        color: #3e2c1f;
        font-size: 14px;
    }
    .edit-form input, .password-form input {
        width: 100%;
        padding: 13px 16px;
        border: 2px solid #d6c8bc;
        border-radius: 14px;
        font-size: 14px;
        background: white;
        transition: border-color 0.2s, box-shadow 0.2s;
        color: #1f130e;
    }
    .edit-form input:focus, .password-form input:focus {
        outline: none;
        border-color: #7a5a44;
        box-shadow: 0 0 0 4px rgba(122, 90, 68, 0.12);
    }
    .btn-edit-profile {
        background: #d4893b;
        color: white;
        border: none;
        padding: 11px 24px;
        border-radius: 30px;
        cursor: pointer;
        margin-right: 12px;
        font-weight: 600;
        transition: background 0.2s, transform 0.15s;
    }
    .btn-edit-profile:hover {
        background: #bc7832;
        transform: translateY(-1px);
    }
    .btn-change-password {
        background: #3a7eb0;
        color: white;
        border: none;
        padding: 11px 24px;
        border-radius: 30px;
        cursor: pointer;
        margin-right: 12px;
        font-weight: 600;
        transition: background 0.2s, transform 0.15s;
    }
    .btn-change-password:hover {
        background: #2d6a96;
        transform: translateY(-1px);
    }
    .btn-save {
        background: #3e8e5e;
        color: white;
        border: none;
        padding: 11px 24px;
        border-radius: 30px;
        cursor: pointer;
        font-weight: 600;
        transition: background 0.2s, transform 0.15s;
        box-shadow: 0 4px 12px rgba(62, 142, 94, 0.20);
    }
    .btn-save:hover {
        background: #2f7a4d;
        transform: translateY(-1px);
    }
    .btn-cancel {
        background: #7a5a44;
        color: white;
        border: none;
        padding: 11px 24px;
        border-radius: 30px;
        cursor: pointer;
        font-weight: 600;
        transition: background 0.2s, transform 0.15s;
    }
    .btn-cancel:hover {
        background: #634b38;
        transform: translateY(-1px);
    }
    .password-requirements {
        font-size: 12px;
        color: #8a7a6a;
        margin-top: 6px;
    }
    .section-title {
        font-size: 20px;
        font-weight: 700;
        color: #3e2c1f;
        margin: 22px 0 16px 0;
        padding-bottom: 12px;
        border-bottom: 2px solid #e4d7cc;
    }
    .message {
        padding: 13px 18px;
        border-radius: 14px;
        margin-bottom: 20px;
        font-size: 14px;
        font-weight: 500;
    }
    .message.success {
        background: #e6f2e9;
        color: #1c5a3a;
        border-left: 5px solid #3e8e5e;
    }
    .message.error {
        background: #f8e8e6;
        color: #8a2e1e;
        border-left: 5px solid #c94a36;
    }
</style>
</head>
<body>
<div class="app-container">
    <div class="sidebar">
        <div class="sidebar-header">
            <div class="user-avatar"></div>
            <div class="user-name-sidebar"><%= username %></div>
        </div>
        <div class="nav-menu">
            <div class="nav-item" data-page="dashboard"> Dashboard</div>
            <div class="nav-item" data-page="orders"> My Orders</div>
            <div class="nav-item" data-page="track"> Track Order</div>
            <div class="nav-item active" data-page="profile"> My Profile</div>
            <div class="nav-item" data-page="logout"> Logout</div>
        </div>
    </div>
    
    <div class="main-content">
        <div class="top-header">
            <h1 class="page-title">Customer Dashboard</h1>
        </div>
        
        <div id="dashboardPage" style="display:none;">
            <div class="welcome-card">
                <h2>Welcome back, <%= username %>!</h2>
                <p>What would you like to order today?</p>
            </div>
            <div class="menu-grid">
                <div class="menu-card" onclick="window.location.href='product.jsp'">
                    <div class="menu-icon"></div>
                    <h3>Our Menu</h3>
                    <p>Browse all products and place order</p>
                </div>
                <div class="menu-card" onclick="goToOrders()">
                    <div class="menu-icon"></div>
                    <h3>My Orders</h3>
                    <p>View your order history</p>
                </div>
                <div class="menu-card" onclick="goToTrack()">
                    <div class="menu-icon"></div>
                    <h3>Track Order</h3>
                    <p>Track your current order status</p>
                </div>
            </div>
        </div>
        
        <div id="ordersPage" style="display:none;">
            <div style="background:#efebe9; border-radius:12px; padding:20px;">
                <h3>My Order History</h3>
                <div id="ordersList" style="margin-top:15px;">
                    <p style="text-align:center; padding:40px;">Loading orders...</p>
                </div>
            </div>
        </div>
        
        <div id="trackPage" style="display:none;">
            <div style="background:#efebe9; border-radius:12px; padding:20px;">
                <h3>Track Your Order</h3>
                <div class="form-group">
                    <label>Enter Order ID:</label>
                    <input type="number" id="trackOrderID" placeholder="Enter Order ID">
                </div>
                <button class="btn-submit" onclick="trackOrder()">Track Order</button>
                <div id="trackResult" style="margin-top:20px;"></div>
            </div>
        </div>
        
        <div id="profilePage" style="display:block;">
            <div style="background:#efebe9; border-radius:12px; padding:25px;">
                <h3 style="margin-bottom:20px;">My Profile</h3>
                
                <% if(!updateMessage.isEmpty()) { %>
                    <div class="message <%= updateType %>"><%= updateMessage %></div>
                <% } %>
                
                <% if(!passwordMessage.isEmpty()) { %>
                    <div class="message <%= passwordType %>"><%= passwordMessage %></div>
                <% } %>
                
                <!-- Display Profile Info -->
                <div class="profile-info">
                    <div class="profile-field">
                        <label>Username:</label>
                        <span><%= username %></span>
                    </div>
                    <div class="profile-field">
                        <label>Email:</label>
                        <span id="displayEmail"><%= customerEmail %></span>
                    </div>
                    <div class="profile-field">
                        <label>Phone Number:</label>
                        <span id="displayPhone"><%= customerPhone %></span>
                    </div>
                </div>
                
                <button class="btn-edit-profile" onclick="showEditForm()"> Edit Profile</button>
                <button class="btn-change-password" onclick="showPasswordForm()"> Change Password</button>
                
                <!-- Edit Profile Form -->
                <div id="editForm" class="edit-form">
                    <h4 style="margin-bottom:15px;">Edit Profile</h4>
                    <form method="post" action="customerDashboard.jsp">
                        <input type="hidden" name="action" value="updateProfile">
                        <div class="form-group">
                            <label>Email:</label>
                            <input type="email" name="email" value="<%= customerEmail %>" required>
                        </div>
                        <div class="form-group">
                            <label>Phone Number:</label>
                            <input type="text" name="phoneNumber" value="<%= customerPhone %>" placeholder="0123456789">
                        </div>
                        <button type="submit" class="btn-save"> Save Changes</button>
                        <button type="button" class="btn-cancel" onclick="hideEditForm()"> Cancel</button>
                    </form>
                </div>
                
                <!-- Change Password Form -->
                <div id="passwordForm" class="password-form">
                    <h4 style="margin-bottom:15px;">Change Password</h4>
                    <form method="post" action="customerDashboard.jsp" onsubmit="return validatePasswordForm()">
                        <input type="hidden" name="action" value="changePassword">
                        <div class="form-group">
                            <label>Current Password:</label>
                            <input type="password" name="currentPassword" id="currentPassword" required>
                        </div>
                        <div class="form-group">
                            <label>New Password:</label>
                            <input type="password" name="newPassword" id="newPassword" required>
                            <div class="password-requirements">Password must be 6-8 characters</div>
                        </div>
                        <div class="form-group">
                            <label>Confirm New Password:</label>
                            <input type="password" name="confirmPassword" id="confirmPassword" required>
                        </div>
                        <button type="submit" class="btn-save"> Change Password</button>
                        <button type="button" class="btn-cancel" onclick="hidePasswordForm()"> Cancel</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    var currentUserID = <%= userID != null ? userID : 0 %>;
    
    // Navigation
    document.querySelectorAll('.nav-item').forEach(function(item) {
        item.addEventListener('click', function() {
            var page = this.getAttribute('data-page');
            if(page === 'logout') { window.location.href = 'logout.jsp'; return; }
            
            document.querySelectorAll('.nav-item').forEach(n => n.classList.remove('active'));
            this.classList.add('active');
            
            document.getElementById('dashboardPage').style.display = 'none';
            document.getElementById('ordersPage').style.display = 'none';
            document.getElementById('trackPage').style.display = 'none';
            document.getElementById('profilePage').style.display = 'none';
            
            if(page === 'dashboard') document.getElementById('dashboardPage').style.display = 'block';
            else if(page === 'orders') { 
                document.getElementById('ordersPage').style.display = 'block'; 
                loadMyOrders(); 
            }
            else if(page === 'track') document.getElementById('trackPage').style.display = 'block';
            else if(page === 'profile') document.getElementById('profilePage').style.display = 'block';
        });
    });
    
    function goToOrders() { document.querySelector('.nav-item[data-page="orders"]').click(); }
    function goToTrack() { document.querySelector('.nav-item[data-page="track"]').click(); }
    
    function showEditForm() {
        document.getElementById('editForm').style.display = 'block';
        document.getElementById('passwordForm').style.display = 'none';
    }
    
    function hideEditForm() {
        document.getElementById('editForm').style.display = 'none';
    }
    
    function showPasswordForm() {
        document.getElementById('passwordForm').style.display = 'block';
        document.getElementById('editForm').style.display = 'none';
    }
    
    function hidePasswordForm() {
        document.getElementById('passwordForm').style.display = 'none';
    }
    
    function validatePasswordForm() {
        var newPass = document.getElementById('newPassword').value;
        var confirmPass = document.getElementById('confirmPassword').value;
        
        if(newPass.length < 6 || newPass.length > 8) {
            alert('Password must be 6-8 characters!');
            return false;
        }
        
        if(newPass !== confirmPass) {
            alert('New password and confirm password do not match!');
            return false;
        }
        
        return true;
    }
    
    function loadMyOrders() {
    fetch('GetCustomerOrdersServlet?userID=' + currentUserID)
        .then(response => response.json())
        .then(data => {
            if(data.length === 0) {
                document.getElementById('ordersList').innerHTML = '<p style="text-align:center; padding:40px;">No orders found.</p>';
                return;
            }
            
            var html = '<table class="orders-table" style="width:100%; border-collapse:collapse;">';
            html += '<thead>';
            html += '<tr style="background:#d7ccc8;">';
            html += '<th style="padding:12px; text-align:left; border-bottom:2px solid #c4a582;">Order ID</th>';
            html += '<th style="padding:12px; text-align:left; border-bottom:2px solid #c4a582;">Date</th>';
            html += '<th style="padding:12px; text-align:left; border-bottom:2px solid #c4a582;">Total (RM)</th>';
            html += '<th style="padding:12px; text-align:left; border-bottom:2px solid #c4a582;">Status</th>';
            html += '</tr></thead><tbody>';
            
            for(var i = 0; i < data.length; i++) {
                var statusClass = '';
                var statusText = data[i].orderStatus;
                
                if(statusText === 'Pending') statusClass = 'status-pending';
                else if(statusText === 'Processing') statusClass = 'status-processing';
                else if(statusText === 'Completed') statusClass = 'status-completed';
                
                html += '<tr style="border-bottom:1px solid #e0d6ce;">';
                html += '<td style="padding:12px;">' + data[i].orderID + '</td>';
                html += '<td style="padding:12px;">' + data[i].orderDate + '</td>';
                html += '<td style="padding:12px;">RM ' + (data[i].total || 0).toFixed(2) + '</td>';
                html += '<td style="padding:12px;"><span class="' + statusClass + '">' + statusText + '</span></td>';
                html += '</tr>';
            }
            
            html += '</tbody></table>';
            document.getElementById('ordersList').innerHTML = html;
        })
        .catch(() => { 
            document.getElementById('ordersList').innerHTML = '<p style="text-align:center; padding:40px; color:red;">Error loading orders.</p>';
        });
}
    
    function trackOrder() {
        var orderID = document.getElementById('trackOrderID').value;
        if(!orderID) { alert('Please enter Order ID'); return; }
        fetch('TrackOrderServlet?orderID=' + orderID + '&userID=' + currentUserID)
            .then(response => response.json())
            .then(data => {
                if(data.found) {
                    document.getElementById('trackResult').innerHTML = '<div class="track-result"><h4>Order #' + data.orderID + '</h4><p>Date: ' + data.orderDate + '</p><p>Status: ' + data.orderStatus + '</p><p>Total: RM ' + (data.total || 0).toFixed(2) + '</p></div>';
                } else {
                    document.getElementById('trackResult').innerHTML = '<div class="track-result" style="background:#ffebee;"><p style="color:red;">Order not found.</p></div>';
                }
            });
    }
</script>

<div class="footer">
    <p>&copy; 2026 DAS Coffee System - Serving the best beverages</p>
</div>

</body>
</html>