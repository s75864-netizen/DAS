<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Barista Dashboard - Coffee Shop</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css">
    <style>
    .form-group { 
        margin-bottom: 18px; 
    }
    .form-group label { 
        display: block; 
        margin-bottom: 8px; 
        font-weight: 700; 
        color: #3e2c1f; 
        font-size: 14px;
    }
    .form-group input, .form-group select { 
        width: 100%; 
        padding: 13px 16px; 
        border: 2px solid #d6c8bc; 
        border-radius: 14px; 
        background: white;
        transition: border-color 0.2s, box-shadow 0.2s;
        font-size: 14px;
        color: #1f130e;
    }
    .form-group input:focus, .form-group select:focus {
        outline: none;
        border-color: #7a5a44;
        box-shadow: 0 0 0 4px rgba(122, 90, 68, 0.12);
    }
    .btn-submit { 
        background: #6d4c3d; 
        color: white; 
        padding: 15px 22px; 
        border: none; 
        border-radius: 50px; 
        cursor: pointer; 
        width: 100%; 
        font-weight: 700;
        font-size: 15px;
        transition: background 0.2s, transform 0.15s;
        box-shadow: 0 4px 14px rgba(109, 76, 61, 0.25);
    }
    .btn-submit:hover {
        background: #5a3f32;
        transform: translateY(-1px);
    }
    .modal { 
        display: none; 
        position: fixed; 
        z-index: 1000; 
        left: 0; 
        top: 0; 
        width: 100%; 
        height: 100%; 
        background-color: rgba(30, 18, 12, 0.65);
        backdrop-filter: blur(4px);
    }
    .modal-content { 
        background-color: #f5efe9; 
        margin: 5% auto; 
        padding: 34px 36px; 
        border-radius: 32px; 
        width: 90%; 
        max-width: 550px; 
        max-height: 90%; 
        overflow-y: auto;
        box-shadow: 0 30px 60px rgba(0,0,0,0.40);
        animation: modalIn 0.25s ease;
    }
    @keyframes modalIn {
        from { opacity: 0; transform: scale(0.96) translateY(10px); }
        to { opacity: 1; transform: scale(1) translateY(0); }
    }
    .modal-header { 
        display: flex;
        justify-content: space-between; 
        align-items: center; 
        border-bottom: 2px solid #e4d7cc; 
        padding-bottom: 16px; 
        margin-bottom: 28px;
    }
    .modal-header h3 {
        color: #3e2c1f;
        font-size: 22px;
        font-weight: 700;
    }
    .close { 
        font-size: 34px; 
        cursor: pointer; 
        color: #7a5a44;
        transition: color 0.2s, transform 0.2s;
    }
    .close:hover {
        color: #4a2c1e;
        transform: rotate(90deg);
    }
    .image-preview { 
        margin-top: 12px; 
        text-align: center; 
    }
    .image-preview img { 
        max-width: 150px; 
        max-height: 150px; 
        border-radius: 14px; 
        border: 2px solid #d6c8bc; 
        padding: 5px; 
        background: white; 
    }
    .image-hint { 
        font-size: 12px; 
        color: #8a7a6a; 
        margin-top: 6px; 
    }
    .table-image { 
        width: 50px; 
        height: 50px; 
        object-fit: cover; 
        border-radius: 10px; 
    }
    .status-out { 
        color: #c94a36; 
        font-weight: 700; 
    }
    .status-available { 
        color: #3e8e5e; 
        font-weight: 700; 
    }
    .btn-delete { 
        background: #d4893b; 
    }
    .btn-delete:hover { 
        background: #bc7832; 
    }
    .btn-edit {
        background: #d4893b;
        color: white;
        border: none;
        padding: 7px 16px;
        border-radius: 25px;
        cursor: pointer;
        font-weight: 600;
        font-size: 12px;
        transition: background 0.2s, transform 0.15s;
    }
    .btn-edit:hover {
        background: #bc7832;
        transform: translateY(-1px);
    }
</style>
</head>
<body>

<div class="header">
    <h1>Barista Dashboard</h1>
    <p>Accept orders and prepare beverages</p>
</div>

<div class="container">
    <%
        if(session.getAttribute("username") == null || !"barista".equals(session.getAttribute("role"))) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String username = (String) session.getAttribute("username");
        String message = request.getParameter("message");
        String error = request.getParameter("error");
        
        String action = request.getParameter("action");
        String productMessage = "";
        String productMessageType = "";
        
        if(action != null) {
            Connection conn = null;
            PreparedStatement pstmt = null;
            
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dassystem", "root", "admin");
                
                if(action.equals("addProduct")) {
                    String productName = request.getParameter("productName");
                    String price = request.getParameter("price");
                    String size = request.getParameter("size");
                    String imageUrl = request.getParameter("imageUrl");
                    
                    if(imageUrl == null || imageUrl.trim().isEmpty()) {
                        imageUrl = "https://cdn-icons-png.flaticon.com/512/1047/1047503.png";
                    }
                    
                    String sql = "INSERT INTO product (productName, price, size, availability_status, image_url) VALUES (?, ?, ?, 'Available', ?)";
                    pstmt = conn.prepareStatement(sql);
                    pstmt.setString(1, productName);
                    pstmt.setDouble(2, Double.parseDouble(price));
                    pstmt.setString(3, size);
                    pstmt.setString(4, imageUrl);
                    pstmt.executeUpdate();
                    productMessage = "Product added successfully!";
                    productMessageType = "success";
                    
                } else if(action.equals("editProduct")) {
                    int productID = Integer.parseInt(request.getParameter("productID"));
                    String productName = request.getParameter("productName");
                    String price = request.getParameter("price");
                    String size = request.getParameter("size");
                    String status = request.getParameter("status");
                    String imageUrl = request.getParameter("imageUrl");
                    
                    String sql = "UPDATE product SET productName=?, price=?, size=?, availability_status=?, image_url=? WHERE productID=?";
                    pstmt = conn.prepareStatement(sql);
                    pstmt.setString(1, productName);
                    pstmt.setDouble(2, Double.parseDouble(price));
                    pstmt.setString(3, size);
                    pstmt.setString(4, status);
                    pstmt.setString(5, imageUrl);
                    pstmt.setInt(6, productID);
                    pstmt.executeUpdate();
                    productMessage = "Product updated successfully!";
                    productMessageType = "success";
                    
                } else if(action.equals("deleteProduct")) {
                    // SOFT DELETE - Just update status to 'Out of Stock'
                    int productID = Integer.parseInt(request.getParameter("productID"));
                    String sql = "UPDATE product SET availability_status = 'Out of Stock' WHERE productID=?";
                    pstmt = conn.prepareStatement(sql);
                    pstmt.setInt(1, productID);
                    pstmt.executeUpdate();
                    productMessage = "Product moved to Out of Stock! (It will no longer appear in customer menu)";
                    productMessageType = "success";
                }
            } catch(Exception e) {
                productMessage = "Error: " + e.getMessage();
                productMessageType = "error";
            } finally {
                try { if(pstmt != null) pstmt.close(); if(conn != null) conn.close(); } catch(Exception e) {}
            }
        }
    %>
    
    <div class="welcome">
        <h2>Welcome, <%= username %></h2>
        <p>Accept orders and prepare beverages</p>
    </div>
    
    <% if(message != null) { %>
        <div class="message success"><%= message %></div>
    <% } %>
    <% if(error != null) { %>
        <div class="message error"><%= error %></div>
    <% } %>
    <% if(!productMessage.isEmpty()) { %>
        <div class="message <%= productMessageType %>"><%= productMessage %></div>
    <% } %>
    
    <div class="tabs">
        <button class="tab-btn active" onclick="showTab('pending')">New Orders (Accept)</button>
        <button class="tab-btn" onclick="showTab('processing')">Preparing Orders</button>
        <button class="tab-btn" onclick="showTab('products')">Manage Menu</button>
        <a href="logout.jsp" class="logout-btn" style="margin-left: auto;">Logout</a>
    </div>
    
    <div id="pendingTab" class="tab-content active">
        <h3>New Orders - Accept or Reject</h3>
        <div id="pendingOrders">
            <jsp:include page="getBaristaOrders.jsp">
                <jsp:param name="status" value="Pending"/>
            </jsp:include>
        </div>
    </div>
    
    <div id="processingTab" class="tab-content">
        <h3>Orders Being Prepared</h3>
        <div id="processingOrders">
            <jsp:include page="getBaristaOrders.jsp">
                <jsp:param name="status" value="Processing"/>
            </jsp:include>
        </div>
    </div>
    
    <div id="productsTab" class="tab-content">
        <h3>Menu Management</h3>
        <button class="btn-add" onclick="openAddProductModal()">+ Add New Product</button>
        
        <table class="products-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Image</th>
                    <th>Product Name</th>
                    <th>Price (RM)</th>
                    <th>Size</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection connProducts = null;
                    Statement stmtProducts = null;
                    ResultSet rsProducts = null;
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        connProducts = DriverManager.getConnection("jdbc:mysql://localhost:3306/dassystem", "root", "admin");
                        stmtProducts = connProducts.createStatement();
                        rsProducts = stmtProducts.executeQuery("SELECT productID, productName, price, size, availability_status, image_url FROM product ORDER BY productID");
                        while(rsProducts.next()) {
                            String imgUrl = rsProducts.getString("image_url");
                            if(imgUrl == null || imgUrl.isEmpty()) {
                                imgUrl = "https://cdn-icons-png.flaticon.com/512/1047/1047503.png";
                            }
                            String status = rsProducts.getString("availability_status");
                            String statusClass = "Available".equals(status) ? "status-available" : "status-out";
                %>
                            <tr>
                                <td><%= rsProducts.getInt("productID") %></a></td>
                                <td><img src="<%= imgUrl %>" class="table-image" onerror="this.src='https://cdn-icons-png.flaticon.com/512/1047/1047503.png'"></a></td>
                                <td><%= rsProducts.getString("productName") %></a></td>
                                <td>RM <%= String.format("%.2f", rsProducts.getDouble("price")) %></a></td>
                                <td><%= rsProducts.getString("size") %></a></td>
                                <td><span class="<%= statusClass %>"><%= status %></span></a></td>
                                <td>
                                    <button class="btn-edit" onclick="openEditProductModal(<%= rsProducts.getInt("productID") %>, '<%= rsProducts.getString("productName") %>', <%= rsProducts.getDouble("price") %>, '<%= rsProducts.getString("size") %>', '<%= status %>', '<%= imgUrl %>')">Edit</button>
                                    <button class="btn-delete" onclick="deleteProduct(<%= rsProducts.getInt("productID") %>)">Remove</button>
                                 </a></td>
                            </tr>
                <%
                        }
                    } catch(Exception e) {
                        out.println("<td><td colspan='7' style='color:red'>Error: " + e.getMessage() + "</a></tr>");
                    } finally {
                        try { if(rsProducts != null) rsProducts.close(); if(stmtProducts != null) stmtProducts.close(); if(connProducts != null) connProducts.close(); } catch(Exception e) {}
                    }
                %>
            </tbody>
        </table>
        <div class="image-hint" style="margin-top: 15px; text-align: center;">
             Note: Click "Remove" will move product to Out of Stock. It will no longer appear in customer menu.
        </div>
    </div>
</div>

<!--  UNTUK ADD DAN EDIT PRODUCT -->
<div id="productModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h3 id="modalTitle">Add New Product</h3>
            <span class="close" onclick="closeProductModal()">&times;</span>
        </div>
        <form id="productForm" method="post" action="baristaDashboard.jsp">
            <input type="hidden" id="actionType" name="action">
            <input type="hidden" id="productID" name="productID">
            <input type="hidden" name="size" value="Regular">  <!-- Auto Regular -->
            
            <div class="form-group">
                <label>Product Name:</label>
                <input type="text" id="productName" name="productName" required>
            </div>
            
            <div class="form-group">
                <label>Price (RM):</label>
                <input type="number" step="0.01" id="price" name="price" required>
            </div>
            <div class="form-group">
    
</div>
            <!-- Size field removed - auto Regular -->
            
            <div class="form-group">
                <label>Image URL:</label>
                <input type="text" id="imageUrl" name="imageUrl" placeholder="https://...">
                <div class="image-hint"> Paste link gambar dari internet (Pinterest, Google, etc)</div>
            </div>
            
            <div id="imagePreview" class="image-preview" style="display:none;">
                <img id="previewImg" src="" alt="Preview">
                <div class="image-hint">Preview gambar</div>
            </div>
            
            <!-- Status field - Hanya nampak untuk EDIT sahaja -->
            <div class="form-group" id="statusGroup" style="display:none;">
                <label>Status:</label>
                <select id="status" name="status">
                    <option value="Available">Available</option>
                    <option value="Out of Stock">Out of Stock</option>
                </select>
            </div>
            
            <button type="submit" class="btn-submit">Save Product</button>
        </form>
    </div>
</div>

<script>
    function showTab(tab) {
        document.querySelectorAll('.tab-btn').forEach(btn => btn.classList.remove('active'));
        event.target.classList.add('active');
        
        document.getElementById('pendingTab').classList.remove('active');
        document.getElementById('processingTab').classList.remove('active');
        document.getElementById('productsTab').classList.remove('active');
        
        if(tab === 'pending') document.getElementById('pendingTab').classList.add('active');
        else if(tab === 'processing') document.getElementById('processingTab').classList.add('active');
        else if(tab === 'products') document.getElementById('productsTab').classList.add('active');
    }
    
    // Auto refresh every 10 seconds
    setInterval(function() {
        const activeTab = document.querySelector('.tab-content.active');
        if(activeTab && activeTab.id !== 'productsTab') {
            let status = '';
            if(activeTab.id === 'pendingTab') status = 'Pending';
            else if(activeTab.id === 'processingTab') status = 'Processing';
            
            if(status) {
                fetch('getBaristaOrders.jsp?status=' + status)
                    .then(response => response.text())
                    .then(html => {
                        const containerId = activeTab.id === 'pendingTab' ? 'pendingOrders' : 'processingOrders';
                        const container = document.getElementById(containerId);
                        if(container) container.innerHTML = html;
                    })
                    .catch(err => console.log('Refresh error:', err));
            }
        }
    }, 10000);
    
    // Image preview
    document.getElementById('imageUrl').addEventListener('input', function() {
        var url = this.value.trim();
        if(url) {
            document.getElementById('previewImg').src = url;
            document.getElementById('imagePreview').style.display = 'block';
        } else {
            document.getElementById('imagePreview').style.display = 'none';
        }
    });
    
    function openAddProductModal() {
    document.getElementById('modalTitle').innerHTML = 'Add New Product';
    document.getElementById('actionType').value = 'addProduct';
    document.getElementById('productID').value = '';
    document.getElementById('productName').value = '';
    document.getElementById('price').value = '';
    document.getElementById('imageUrl').value = '';
    // Size tak perlu set - hidden field already has value 'Regular'
    document.getElementById('imagePreview').style.display = 'none';
    document.getElementById('statusGroup').style.display = 'none';
    document.getElementById('productModal').style.display = 'block';
}

function openEditProductModal(id, name, price, size, status, imageUrl) {
    document.getElementById('modalTitle').innerHTML = 'Edit Product';
    document.getElementById('actionType').value = 'editProduct';
    document.getElementById('productID').value = id;
    document.getElementById('productName').value = name;
    document.getElementById('price').value = price;
    // Size tak perlu set - hidden field already has value 'Regular'
    document.getElementById('status').value = status;
    document.getElementById('imageUrl').value = imageUrl || '';
    
    if(imageUrl && imageUrl !== '') {
        document.getElementById('previewImg').src = imageUrl;
        document.getElementById('imagePreview').style.display = 'block';
    } else {
        document.getElementById('imagePreview').style.display = 'none';
    }
    
    document.getElementById('statusGroup').style.display = 'block';
    document.getElementById('productModal').style.display = 'block';
}
    
    function deleteProduct(id) {
        if(confirm('Move this product to Out of Stock?\n\nIt will no longer appear in customer menu.')) {
            window.location.href = 'baristaDashboard.jsp?action=deleteProduct&productID=' + id;
        }
    }
    
    function closeProductModal() {
        document.getElementById('productModal').style.display = 'none';
    }
    
    window.onclick = function(event) {
        if(event.target == document.getElementById('productModal')) {
            closeProductModal();
        }
    }
</script>

<div class="footer">
    <p>&copy; 2026 DAS Coffee System - Serving the best beverages</p>
</div>

</body>
</html>