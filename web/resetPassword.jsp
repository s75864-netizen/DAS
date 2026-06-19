<%@ page import="java.sql.*" %>
<%
    String token = request.getParameter("token");
    String userIDParam = request.getParameter("userID");
    String message = "";
    String messageType = "error";
    boolean isValidToken = false;
    String username = "";
    int userID = 0;
    
    if (token != null && userIDParam != null && !token.isEmpty() && !userIDParam.isEmpty()) {
        try {
            userID = Integer.parseInt(userIDParam);
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dassystem", "root", "admin");
                
                String sql = "SELECT pr.*, c.username FROM password_resets pr " +
                            "JOIN customer c ON pr.userID = c.userID " +
                            "WHERE pr.userID = ? AND pr.token = ? AND pr.expiry_time > NOW()";
                pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, userID);
                pstmt.setString(2, token);
                rs = pstmt.executeQuery();
                
                if (rs.next()) {
                    isValidToken = true;
                    username = rs.getString("username");
                    message = "Please enter your new password below for user: " + username;
                    messageType = "success";
                } else {
                    message = "Invalid or expired reset link. Please request a new password reset.";
                    messageType = "error";
                }
                
            } catch (Exception e) {
                e.printStackTrace();
                message = "Database error occurred: " + e.getMessage();
                messageType = "error";
            } finally {
                try { if(rs != null) rs.close(); if(pstmt != null) pstmt.close(); if(conn != null) conn.close(); } catch(Exception e) {}
            }
        } catch (NumberFormatException e) {
            message = "Invalid user ID format.";
            messageType = "error";
        }
    } else {
        message = "Invalid reset link. Please request a new password reset.";
        messageType = "error";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Reset Password - Coffee Shop</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css">
    <style>
    .reset-container {
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        background: linear-gradient(145deg, #2c1810, #4a2c1e);
        padding: 20px;
    }
    .reset-card {
        background: #f5efe9;
        border-radius: 32px;
        padding: 44px 40px;
        width: 100%;
        max-width: 450px;
        box-shadow: 0 30px 60px rgba(0,0,0,0.45);
    }
    .reset-header {
        text-align: center;
        margin-bottom: 32px;
    }
    .reset-header h2 {
        color: #3e2c1f;
        font-size: 28px;
        font-weight: 700;
        letter-spacing: -0.3px;
    }
    .reset-header p {
        color: #7a5a44;
        font-size: 14px;
        margin-top: 4px;
    }
    .coffee-icon {
        font-size: 52px;
        margin-bottom: 12px;
        display: inline-block;
    }
    .form-group {
        margin-bottom: 22px;
    }
    .form-group label {
        display: block;
        margin-bottom: 8px;
        color: #3e2c1f;
        font-weight: 700;
        font-size: 14px;
    }
    .form-group input {
        width: 100%;
        padding: 14px 18px;
        border: 2px solid #d6c8bc;
        border-radius: 14px;
        font-size: 14px;
        background: white;
        transition: border-color 0.2s, box-shadow 0.2s;
        color: #1f130e;
    }
    .form-group input:focus {
        outline: none;
        border-color: #7a5a44;
        box-shadow: 0 0 0 4px rgba(122, 90, 68, 0.12);
    }
    .password-requirements {
        font-size: 12px;
        color: #8a7a6a;
        margin-top: 6px;
    }
    .btn-update {
        width: 100%;
        background: #6d4c3d;
        color: white;
        border: none;
        padding: 15px;
        border-radius: 50px;
        font-size: 16px;
        font-weight: 700;
        cursor: pointer;
        transition: background 0.25s, transform 0.15s, box-shadow 0.25s;
        box-shadow: 0 4px 14px rgba(109, 76, 61, 0.30);
        margin-top: 10px;
    }
    .btn-update:hover {
        background: #5a3f32;
        transform: translateY(-1px);
        box-shadow: 0 6px 20px rgba(109, 76, 61, 0.35);
    }
    .message {
        padding: 13px 18px;
        border-radius: 14px;
        margin-bottom: 22px;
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
    .back-link {
        text-align: center;
        margin-top: 22px;
        padding-top: 22px;
        border-top: 2px solid #e4d7cc;
    }
    .back-link a {
        color: #7a5a44;
        text-decoration: none;
        font-weight: 600;
        transition: color 0.2s;
    }
    .back-link a:hover {
        color: #4a2c1e;
        text-decoration: underline;
    }
    .user-info {
        background: #e8ddd4;
        padding: 14px 18px;
        border-radius: 14px;
        text-align: center;
        margin-bottom: 22px;
    }
    .user-info p {
        margin: 0;
        color: #3e2c1f;
        font-weight: 500;
    }
</style>
</head>
<body>

<div class="reset-container">
    <div class="reset-card">
        <div class="reset-header">
            <div class="coffee-icon"></div>
            <h2>Reset Password</h2>
            <p>Create a new password for your account</p>
        </div>
        
        <div class="message <%= messageType %>">
            <%= message %>
        </div>
        
        <% if (isValidToken) { %>
            <div class="user-info">
                <p> Resetting password for: <strong><%= username %></strong></p>
            </div>
            
            <form action="UpdatePasswordServlet" method="post" onsubmit="return validateForm()">
                <input type="hidden" name="userID" value="<%= userID %>">
                <input type="hidden" name="token" value="<%= token %>">
                
                <div class="form-group">
                    <label>New Password</label>
                    <input type="password" name="newPassword" id="newPassword" placeholder="Enter new password" required>
                    <div class="password-requirements"> Password must be 6-8 characters</div>
                </div>
                
                <div class="form-group">
                    <label>Confirm New Password</label>
                    <input type="password" name="confirmPassword" id="confirmPassword" placeholder="Confirm your new password" required>
                </div>
                
                <button type="submit" class="btn-update">Update Password</button>
            </form>
        <% } %>
        
        <div class="back-link">
            <a href="login.jsp"> Back to Login</a>
        </div>
    </div>
</div>

<script>
    function validateForm() {
        var newPass = document.getElementById('newPassword').value;
        var confirmPass = document.getElementById('confirmPassword').value;
        
        if(newPass.length < 6 || newPass.length > 8) {
            alert('Password must be between 6 to 8 characters long!');
            return false;
        }
        
        if(newPass !== confirmPass) {
            alert('New password and confirm password do not match!');
            return false;
        }
        
        return true;
    }
</script>

</body>
</html>