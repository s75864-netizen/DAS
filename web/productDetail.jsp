<%@ page import="java.sql.*" %>
<%
    if(session.getAttribute("username") == null || !"customer".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String productID = request.getParameter("productID");
    String productName = "";
    double price = 0;
    String size = "";
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dassystem", "root", "admin");
        PreparedStatement pstmt = conn.prepareStatement("SELECT productName, price, size FROM product WHERE productID = ?");
        pstmt.setInt(1, Integer.parseInt(productID));
        ResultSet rs = pstmt.executeQuery();
        if(rs.next()) {
            productName = rs.getString("productName");
            price = rs.getDouble("price");
            size = rs.getString("size");
        }
        rs.close();
        pstmt.close();
        conn.close();
    } catch(Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title><%= productName %> - Coffee Shop</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css">
    <style>
    .detail-container {
        max-width: 600px;
        margin: 0 auto;
        background: #f5efe9;
        border-radius: 32px;
        padding: 34px 36px;
        box-shadow: 0 12px 40px rgba(0,0,0,0.12);
    }
    .product-title {
        text-align: center;
        color: #3e2c1f;
        font-size: 30px;
        font-weight: 700;
        margin-bottom: 10px;
    }
    .product-price {
        text-align: center;
        color: #7a5a44;
        font-size: 26px;
        font-weight: 800;
        margin-bottom: 28px;
    }
    .form-group {
        margin-bottom: 22px;
    }
    .form-group label {
        display: block;
        margin-bottom: 8px;
        font-weight: 700;
        color: #3e2c1f;
        font-size: 14px;
    }
    .form-group select, 
    .form-group input,
    .form-group textarea {
        width: 100%;
        padding: 13px 16px;
        border: 2px solid #d6c8bc;
        border-radius: 14px;
        background: white;
        font-size: 14px;
        transition: border-color 0.2s, box-shadow 0.2s;
        color: #1f130e;
    }
    .form-group select:focus, 
    .form-group input:focus,
    .form-group textarea:focus {
        outline: none;
        border-color: #7a5a44;
        box-shadow: 0 0 0 4px rgba(122, 90, 68, 0.12);
    }
    .form-group textarea {
        resize: vertical;
        min-height: 80px;
    }
    .addons-group {
        background: white;
        padding: 16px 18px;
        border-radius: 14px;
        border: 2px solid #d6c8bc;
    }
    .addons-group label {
        display: inline-block;
        margin-right: 20px;
        font-weight: 500;
        font-size: 13px;
        color: #3e2c1f;
    }
    .addons-group input {
        width: auto;
        margin-right: 6px;
        accent-color: #7a5a44;
    }
    .btn-submit {
        width: 100%;
        background: #6d4c3d;
        color: white;
        border: none;
        padding: 15px;
        border-radius: 50px;
        font-size: 16px;
        font-weight: 700;
        cursor: pointer;
        margin-top: 12px;
        transition: background 0.2s, transform 0.15s;
        box-shadow: 0 4px 14px rgba(109, 76, 61, 0.25);
    }
    .btn-submit:hover {
        background: #5a3f32;
        transform: translateY(-1px);
    }
    .back-link {
        display: inline-block;
        margin-top: 22px;
        text-align: center;
        width: 100%;
    }
    .back-link a {
        color: #7a5a44;
        text-decoration: none;
        font-weight: 600;
    }
    .back-link a:hover {
        text-decoration: underline;
    }
    .row-2cols {
        display: flex;
        gap: 16px;
    }
    .row-2cols .form-group {
        flex: 1;
    }
    @media (max-width: 480px) {
        .row-2cols {
            flex-direction: column;
            gap: 0;
        }
    }
</style>
</head>
<body>

<div class="header">
    <h1><%= productName %></h1>
    <div class="header-actions">
        <a href="product.jsp" class="back-btn">Back to Menu</a>
        <a href="cart.jsp" class="cart-btn">Cart</a>
    </div>
</div>

<div class="container">
    <div class="detail-container">
        <div class="product-title"> <%= productName %></div>
        <div class="product-price">RM <%= String.format("%.2f", price) %></div>
        
        <form action="AddToCartServlet" method="post">
            <input type="hidden" name="productID" value="<%= productID %>">
            <input type="hidden" name="productName" value="<%= productName %>">
            <input type="hidden" name="basePrice" value="<%= price %>">
            
            <div class="row-2cols">
                <div class="form-group">
                    <label>Size:</label>
                    <select name="size" class="form-control">
                        <option value="Regular">Regular (RM <%= String.format("%.2f", price) %>)</option>
                        <option value="Large">Large (RM <%= String.format("%.2f", price + 2) %>)</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>Hot / Cold:</label>
                    <select name="temperature" class="form-control">
                        <option value="Hot">Hot</option>
                        <option value="Cold">Cold  (+RM1.00)</option>
                    </select>
                </div>
            </div>
            
            <div class="form-group">
                <label>Quantity:</label>
                <input type="number" name="quantity" value="1" min="1" max="10">
            </div>
            
            <div class="form-group">
                <label>Add-ons (extra charge):</label>
                <div class="addons-group">
                    <label><input type="checkbox" name="addons" value="Whipped Cream"> Whipped Cream (+RM1.50)</label>
                    <label><input type="checkbox" name="addons" value="Extra Shot"> Extra Shot (+RM2.00)</label>
                    <label><input type="checkbox" name="addons" value="Caramel Syrup"> Caramel Syrup (+RM1.50)</label>
                    <label><input type="checkbox" name="addons" value="Vanilla Syrup"> Vanilla Syrup (+RM1.50)</label>
                    <label><input type="checkbox" name="addons" value="Almond Milk"> Almond Milk (+RM2.00)</label>
                </div>
                <small style="color: #8d6e63;">Select any add-ons you want</small>
            </div>
            
            <div class="form-group">
                <label>Special Instructions:</label>
                <textarea name="instructions" rows="3" placeholder="Any special requests? (e.g., less sugar, extra hot, etc.)"></textarea>
            </div>
            
            <button type="submit" class="btn-submit">Add to Cart</button>
        </form>
        
        <div class="back-link">
            <a href="product.jsp"> Back to Menu</a>
        </div>
    </div>
</div>

<div class="footer">
    <p>&copy; 2026 DAS Coffee System - Serving the best beverages</p>
</div>

</body>
</html>