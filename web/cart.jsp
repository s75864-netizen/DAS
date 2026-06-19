<%@ page import="java.util.*" %>
<%
    if(session.getAttribute("username") == null || !"customer".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String removeIndex = request.getParameter("remove");
    if(removeIndex != null) {
        List<Map<String, Object>> cart = (List<Map<String, Object>>) session.getAttribute("cart");
        if(cart != null) {
            try {
                int index = Integer.parseInt(removeIndex);
                if(index >= 0 && index < cart.size()) {
                    cart.remove(index);
                    session.setAttribute("cart", cart);
                }
            } catch(NumberFormatException e) {}
        }
        response.sendRedirect("cart.jsp");
        return;
    }
    
    String updateIndex = request.getParameter("update");
    if(updateIndex != null) {
        List<Map<String, Object>> cart = (List<Map<String, Object>>) session.getAttribute("cart");
        if(cart != null) {
            try {
                int index = Integer.parseInt(updateIndex);
                if(index >= 0 && index < cart.size()) {
                    Map<String, Object> item = cart.get(index);
                    
                    int newQuantity = Integer.parseInt(request.getParameter("edit_quantity"));
                    String newSize = request.getParameter("edit_size");
                    String newTemperature = request.getParameter("edit_temperature");
                    String[] newAddons = request.getParameterValues("edit_addons");
                    
                    double currentPrice = (double) item.get("price");
                    double basePrice = currentPrice;
                    
                    if("Large".equals(item.get("size"))) basePrice -= 2.00;
                    if("Cold".equals(item.get("temperature"))) basePrice -= 1.00;
                    
                    double newPrice = basePrice;
                    if ("Large".equals(newSize)) newPrice += 2.00;
                    if ("Cold".equals(newTemperature)) newPrice += 1.00;
                    
                    StringBuilder addonsText = new StringBuilder();
                    if (newAddons != null) {
                        for (String addon : newAddons) {
                            if (addonsText.length() > 0) addonsText.append(", ");
                            addonsText.append(addon);
                            switch(addon) {
                                case "Whipped Cream": newPrice += 1.50; break;
                                case "Extra Shot": newPrice += 2.00; break;
                                case "Caramel Syrup": newPrice += 1.50; break;
                                case "Vanilla Syrup": newPrice += 1.50; break;
                                case "Almond Milk": newPrice += 2.00; break;
                            }
                        }
                    }
                    
                    double newSubtotal = newPrice * newQuantity;
                    
                    item.put("size", newSize);
                    item.put("temperature", newTemperature);
                    item.put("quantity", newQuantity);
                    item.put("price", newPrice);
                    item.put("subtotal", newSubtotal);
                    item.put("addons", addonsText.toString());
                    
                    session.setAttribute("cart", cart);
                }
            } catch(Exception e) {
                e.printStackTrace();
            }
        }
        response.sendRedirect("cart.jsp");
        return;
    }
    
    List<Map<String, Object>> cart = (List<Map<String, Object>>) session.getAttribute("cart");
    if(cart == null) cart = new ArrayList<>();
    
    double grandTotal = 0;
    for(Map<String, Object> item : cart) {
        grandTotal += (double) item.get("subtotal");
    }
    
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Cart - DAS Coffee</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #2c1810; min-height: 100vh; }
        .header { background: #3e2c1f; color: white; padding: 28px 24px; text-align: center; border-bottom: 3px solid #7a5a44; box-shadow: 0 4px 20px rgba(0,0,0,0.20); }
        .header h1 { font-size: 30px; font-weight: 700; letter-spacing: -0.5px; }
        .header p { font-size: 14px; opacity: 0.80; margin-top: 8px; }
        .header-actions { margin-top: 18px; display: flex; justify-content: center; gap: 16px; flex-wrap: wrap; }
        .back-btn, .cart-btn { background: #7a5a44; color: white; padding: 10px 26px; text-decoration: none; border-radius: 40px; display: inline-block; font-weight: 600; font-size: 14px; transition: background 0.25s, transform 0.15s; box-shadow: 0 2px 10px rgba(0,0,0,0.12); }
        .back-btn:hover { background: #634b38; transform: translateY(-1px); }
        .cart-btn { background: #c7783c; }
        .cart-btn:hover { background: #b0642e; transform: translateY(-1px); }
        .container { max-width: 1400px; margin: 32px auto; padding: 0 28px; }
        .cart-container { background: #f5efe9; border-radius: 24px; padding: 28px; overflow-x: auto; box-shadow: 0 6px 24px rgba(0,0,0,0.06); }
        .cart-table { width: 100%; border-collapse: collapse; background: white; border-radius: 18px; overflow: hidden; margin-bottom: 28px; box-shadow: 0 2px 12px rgba(0,0,0,0.04); }
        .cart-table th { background: #e8ddd4; color: #3e2c1f; padding: 15px 18px; text-align: left; font-weight: 700; font-size: 13px; letter-spacing: 0.4px; text-transform: uppercase; }
        .cart-table td { padding: 15px 18px; border-bottom: 1px solid #eee5dc; vertical-align: middle; color: #3e2c1f; font-size: 14px; }
        .cart-table tr:last-child td { border-bottom: none; }
        .cart-table tr:hover { background: #faf6f2; }
        .grand-total { text-align: right; font-size: 18px; font-weight: 700; padding: 16px 22px; background: #e8ddd4; border-radius: 14px; margin: 22px 0; color: #3e2c1f; }
        .grand-total span { color: #7a5a44; font-size: 20px; }
        .cart-actions { display: flex; justify-content: center; gap: 20px; margin-top: 28px; flex-wrap: wrap; }
        .btn-add-more { background: #7a5a44; color: white; padding: 12px 28px; border-radius: 40px; text-decoration: none; font-weight: 600; transition: 0.25s; display: inline-block; text-align: center; border: none; cursor: pointer; font-size: 14px; min-width: 180px; box-shadow: 0 2px 10px rgba(0,0,0,0.10); }
        .btn-add-more:hover { background: #634b38; transform: scale(1.02); }
        .btn-checkout { background: #3e8e5e; color: white; padding: 12px 28px; border-radius: 40px; text-decoration: none; font-weight: 600; transition: 0.25s; display: inline-block; text-align: center; border: none; cursor: pointer; font-size: 15px; min-width: 180px; box-shadow: 0 4px 14px rgba(62, 142, 94, 0.30); }
        .btn-checkout:hover { background: #2f7a4d; transform: scale(1.02); }
        .btn-edit { background: #d4893b; color: white; border: none; padding: 8px 20px; border-radius: 25px; cursor: pointer; font-weight: 600; font-size: 12px; transition: background 0.2s, transform 0.15s; min-width: 80px; }
        .btn-edit:hover { background: #bc7832; transform: translateY(-1px); }
        .btn-remove { background: #c94a36; color: white; border: none; padding: 8px 20px; border-radius: 25px; cursor: pointer; font-weight: 600; font-size: 12px; transition: background 0.2s, transform 0.15s; min-width: 80px; margin-left: 8px; text-decoration: none; display: inline-block; text-align: center; }
        .btn-remove:hover { background: #b03d2b; transform: translateY(-1px); }
        .empty-cart { text-align: center; padding: 60px 20px; background: #f5efe9; border-radius: 22px; }
        .empty-cart h3 { color: #3e2c1f; margin-bottom: 16px; font-size: 24px; }
        .addons-text { font-size: 12px; color: #7a5a44; max-width: 180px; line-height: 1.4; }
        .footer { background: #3e2c1f; color: #d6c8bc; text-align: center; padding: 28px 20px; margin-top: 50px; border-top: 2px solid #7a5a44; font-size: 14px; }
        .modal { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(30, 18, 12, 0.65); backdrop-filter: blur(4px); }
        .modal-content { background-color: #f5efe9; margin: 8% auto; padding: 34px 36px; border-radius: 32px; width: 90%; max-width: 500px; max-height: 85%; overflow-y: auto; box-shadow: 0 30px 60px rgba(0,0,0,0.40); animation: modalIn 0.25s ease; }
        @keyframes modalIn { from { opacity: 0; transform: scale(0.96) translateY(10px); } to { opacity: 1; transform: scale(1) translateY(0); } }
        .modal-header { display: flex; justify-content: space-between; align-items: center; border-bottom: 2px solid #e4d7cc; padding-bottom: 16px; margin-bottom: 28px; }
        .modal-header h3 { color: #3e2c1f; font-size: 22px; font-weight: 700; }
        .close { font-size: 34px; cursor: pointer; color: #7a5a44; transition: color 0.2s, transform 0.2s; }
        .close:hover { color: #4a2c1e; transform: rotate(90deg); }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 700; color: #3e2c1f; font-size: 14px; }
        .form-group select, .form-group input { width: 100%; padding: 13px 16px; border: 2px solid #d6c8bc; border-radius: 14px; background: white; font-size: 14px; transition: border-color 0.2s, box-shadow 0.2s; color: #1f130e; }
        .form-group select:focus, .form-group input:focus { outline: none; border-color: #7a5a44; box-shadow: 0 0 0 4px rgba(122, 90, 68, 0.12); }
        .checkbox-group { background: white; padding: 14px; border-radius: 14px; border: 2px solid #d6c8bc; display: flex; flex-wrap: wrap; gap: 14px; }
        .checkbox-group label { display: inline-flex; align-items: center; gap: 6px; font-weight: 500; font-size: 13px; margin: 0; color: #3e2c1f; }
        .checkbox-group input { width: 18px; height: 18px; margin: 0; accent-color: #7a5a44; }
        .btn-save { background: #3e8e5e; color: white; border: none; padding: 15px; border-radius: 50px; cursor: pointer; width: 100%; font-weight: 700; font-size: 16px; margin-top: 12px; transition: background 0.2s, transform 0.15s; box-shadow: 0 4px 14px rgba(62, 142, 94, 0.25); }
        .btn-save:hover { background: #2f7a4d; transform: translateY(-1px); }
        @media (max-width: 768px) { .container { padding: 0 16px; } .cart-table th, .cart-table td { padding: 10px 10px; font-size: 12px; } .btn-edit, .btn-remove { padding: 6px 14px; min-width: 65px; font-size: 11px; } .addons-text { max-width: 120px; font-size: 10px; } }
        @media (max-width: 480px) { .cart-table th, .cart-table td { padding: 8px 6px; font-size: 10px; } .btn-edit, .btn-remove { padding: 5px 10px; min-width: 55px; font-size: 10px; } .grand-total { font-size: 14px; } }
    </style>
</head>
<body>

<div class="header">
    <h1>? My Cart</h1>
    <p>Review your order before checkout</p>
    <div class="header-actions">
        <a href="product.jsp" class="back-btn">? Continue Shopping</a>
        <a href="customerDashboard.jsp" class="cart-btn">? Dashboard</a>
    </div>
</div>

<div class="container">
    <% if(cart.isEmpty()) { %>
        <div class="empty-cart">
            <div style="font-size: 64px;">?</div>
            <h3>Your cart is empty</h3>
            <p style="color: #7a5a44; margin-bottom: 20px;">Go add some delicious coffee!</p>
            <a href="product.jsp" class="btn-add-more">Browse Menu</a>
        </div>
    <% } else { %>
        <div class="cart-container">
            <table class="cart-table">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Size</th>
                        <th>Temp</th>
                        <th>Add-ons</th>
                        <th>Price (RM)</th>
                        <th>Qty</th>
                        <th>Subtotal (RM)</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% for(int i = 0; i < cart.size(); i++) { 
                        Map<String, Object> item = cart.get(i);
                        double subtotal = (double) item.get("subtotal");
                        double price = (double) item.get("price");
                        int quantity = (int) item.get("quantity");
                        String addons = item.get("addons") != null ? item.get("addons").toString() : "-";
                        if(addons == null || addons.isEmpty()) addons = "-";
                        String temperature = item.get("temperature") != null ? item.get("temperature").toString() : "Hot";
                        String size = item.get("size") != null ? item.get("size").toString() : "Regular";
                        String productName = (String) item.get("name");
                    %>
                        <tr>
                            <td style="font-weight: 600;"><%= productName %></td>
                            <td><%= size %></td>
                            <td><%= temperature %></td>
                            <td class="addons-text"><%= addons %></td>
                            <td>RM <%= String.format("%.2f", price) %></td>
                            <td><%= quantity %></td>
                            <td>RM <%= String.format("%.2f", subtotal) %></td>
                            <td>
                                <button class="btn-edit" onclick="openEditModal(<%= i %>, '<%= productName %>', '<%= size %>', '<%= temperature %>', <%= quantity %>, '<%= addons %>')">Edit</button>
                                <a href="cart.jsp?remove=<%= i %>" class="btn-remove" onclick="return confirm('Remove this item from cart?')">Remove</a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
            
            <div class="grand-total">
                Grand Total: <span>RM <%= String.format("%.2f", grandTotal) %></span>
            </div>
            
            <div class="cart-actions">
                <a href="product.jsp" class="btn-add-more">? Add More Items</a>
                
                <!-- FIXED: Redirect to payment.jsp instead of direct to servlet -->
                <a href="payment.jsp" class="btn-checkout">? Proceed to Checkout</a>
            </div>
        </div>
    <% } %>
</div>

<!-- Modal for Edit -->
<div id="editModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>?? Edit Item</h3>
            <span class="close" onclick="closeModal()">&times;</span>
        </div>
        <form method="post" action="cart.jsp">
            <input type="hidden" name="update" id="editIndex">
            
            <div class="form-group">
                <label>Product Name</label>
                <input type="text" id="editProductName" readonly style="background:#e0d6ce; font-weight:600;">
            </div>
            
            <div class="form-group">
                <label>Size:</label>
                <select id="editSize" name="edit_size">
                    <option value="Regular">Regular</option>
                    <option value="Large">Large (+RM2.00)</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Temperature:</label>
                <select id="editTemperature" name="edit_temperature">
                    <option value="Hot">Hot</option>
                    <option value="Cold">Cold (+RM1.00)</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Quantity:</label>
                <input type="number" id="editQuantity" name="edit_quantity" min="1" max="10">
            </div>
            
            <div class="form-group">
                <label>Add-ons (extra charge):</label>
                <div class="checkbox-group" id="editAddons">
                    <label><input type="checkbox" name="edit_addons" value="Whipped Cream"> Whipped Cream (+RM1.50)</label>
                    <label><input type="checkbox" name="edit_addons" value="Extra Shot"> Extra Shot (+RM2.00)</label>
                    <label><input type="checkbox" name="edit_addons" value="Caramel Syrup"> Caramel Syrup (+RM1.50)</label>
                    <label><input type="checkbox" name="edit_addons" value="Vanilla Syrup"> Vanilla Syrup (+RM1.50)</label>
                    <label><input type="checkbox" name="edit_addons" value="Almond Milk"> Almond Milk (+RM2.00)</label>
                </div>
            </div>
            
            <button type="submit" class="btn-save">? Save Changes</button>
        </form>
    </div>
</div>

<script>
    function openEditModal(index, name, size, temperature, quantity, addons) {
        document.getElementById('editIndex').value = index;
        document.getElementById('editProductName').value = name;
        document.getElementById('editSize').value = size;
        document.getElementById('editTemperature').value = temperature;
        document.getElementById('editQuantity').value = quantity;
        
        var checkboxes = document.querySelectorAll('#editAddons input');
        checkboxes.forEach(function(cb) { cb.checked = false; });
        
        if(addons && addons !== '-') {
            var addonList = addons.split(', ');
            checkboxes.forEach(function(cb) {
                if(addonList.includes(cb.value)) {
                    cb.checked = true;
                }
            });
        }
        
        document.getElementById('editModal').style.display = 'block';
    }
    
    function closeModal() {
        document.getElementById('editModal').style.display = 'none';
    }
    
    window.onclick = function(event) {
        if(event.target == document.getElementById('editModal')) {
            closeModal();
        }
    }
</script>

<div class="footer">
    <p>&copy; 2026 DAS Coffee System - Serving the best beverages</p>
</div>

</body>
</html>