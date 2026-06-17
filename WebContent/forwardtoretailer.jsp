<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="DBcon.dbconn" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("email") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Products To Distribute | SCM Distributor</title>
    
   
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        :root {
            --primary-color: #1a237e;
            --secondary-color: #3f51b5;
            --accent-color: #4caf50;
            --warning-color: #ff9800;
            --danger-color: #f44336;
            --light-color: #e8eaf6;
            --dark-color: #0d1b3e;
            --gradient-bg: linear-gradient(135deg, #3f51b5, #1a237e);
            --gradient-secondary: linear-gradient(135deg, #4caf50, #2e7d32);
            --gradient-warning: linear-gradient(135deg, #ff9800, #ff5722);
            --gradient-danger: linear-gradient(135deg, #f44336, #d32f2f);
            --card-shadow: 0 6px 20px rgba(26, 35, 126, 0.1);
            --hover-shadow: 0 15px 30px rgba(26, 35, 126, 0.15);
        }

        body {
            background-color: #f5f7ff;
            color: #333;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

       
        .main-content {
            flex: 1;
            max-width: 1400px;
            margin: 0 auto;
            padding: 2rem;
            width: 100%;
        }

        
        .page-header {
            background: var(--gradient-bg);
            border-radius: 20px;
            padding: 2.5rem 3rem;
            color: white;
            margin-bottom: 2rem;
            position: relative;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(26, 35, 126, 0.2);
        }

        .page-header::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 100%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 1px, transparent 1px);
            background-size: 50px 50px;
            transform: rotate(15deg);
            animation: float 20s linear infinite;
        }

        @keyframes float {
            0% { transform: rotate(15deg) translate(0, 0); }
            100% { transform: rotate(15deg) translate(100px, 100px); }
        }

        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: relative;
            z-index: 1;
            flex-wrap: wrap;
            gap: 2rem;
        }

        .header-text h2 {
            font-size: 2.2rem;
            margin-bottom: 0.8rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .header-text p {
            font-size: 1.1rem;
            opacity: 0.9;
            max-width: 600px;
            line-height: 1.6;
        }

        .header-actions {
            display: flex;
            gap: 1rem;
        }

        .back-btn {
            padding: 0.8rem 1.5rem;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
            backdrop-filter: blur(10px);
        }

        .back-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            border-color: rgba(255, 255, 255, 0.5);
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(255, 255, 255, 0.1);
        }

        .stats-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 1.5rem;
            min-width: 200px;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .stats-number {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            background: linear-gradient(to right, #ffffff, #e3f2fd);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .stats-label {
            font-size: 0.9rem;
            opacity: 0.9;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        
        .filter-section {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: var(--card-shadow);
            border-left: 5px solid var(--secondary-color);
        }

        .filter-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            align-items: end;
        }

        .search-box {
            position: relative;
        }

        .search-box input {
            width: 100%;
            padding: 1rem 1rem 1rem 3rem;
            border: 2px solid #e0e6ed;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #f8fafc;
            color: var(--primary-color);
        }

        .search-box input:focus {
            outline: none;
            border-color: var(--secondary-color);
            box-shadow: 0 0 0 3px rgba(63, 81, 181, 0.1);
            background: white;
        }

        .search-box i {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--secondary-color);
            font-size: 1.2rem;
        }

        .filter-select {
            width: 100%;
            padding: 1rem;
            border: 2px solid #e0e6ed;
            border-radius: 12px;
            font-size: 1rem;
            background: #f8fafc;
            color: var(--primary-color);
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .filter-select:focus {
            outline: none;
            border-color: var(--secondary-color);
            background: white;
        }

        .filter-actions {
            display: flex;
            gap: 1rem;
        }

        .refresh-btn, .clear-btn {
            padding: 1rem 1.5rem;
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            flex: 1;
            justify-content: center;
        }

        .refresh-btn {
            background: var(--gradient-secondary);
            color: white;
        }

        .refresh-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(76, 175, 80, 0.3);
        }

        .clear-btn {
            background: var(--gradient-danger);
            color: white;
        }

        .clear-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(244, 67, 54, 0.3);
        }

        
        .products-container {
            background: white;
            border-radius: 20px;
            padding: 2.5rem;
            box-shadow: var(--card-shadow);
            position: relative;
            overflow: hidden;
            margin-bottom: 2rem;
            border-top: 5px solid var(--accent-color);
        }

        .section-title {
            font-size: 1.8rem;
            color: var(--primary-color);
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 1rem;
            position: relative;
            padding-left: 1rem;
        }

        .section-title::before {
            content: '';
            position: absolute;
            left: 0;
            top: 50%;
            transform: translateY(-50%);
            width: 4px;
            height: 80%;
            background: var(--gradient-bg);
            border-radius: 2px;
        }

        .table-wrapper {
            overflow-x: auto;
            border-radius: 10px;
            border: 1px solid #e0e6ed;
        }

        .products-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1000px;
        }

        .products-table thead {
            background: var(--gradient-bg);
        }

        .products-table th {
            color: white;
            padding: 1.2rem 1rem;
            text-align: left;
            font-weight: 600;
            font-size: 0.95rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            position: relative;
            border-right: 1px solid rgba(255, 255, 255, 0.1);
        }

        .products-table th:last-child {
            border-right: none;
        }

        .products-table th i {
            margin-right: 8px;
            font-size: 1rem;
        }

        .products-table td {
            padding: 1.2rem 1rem;
            border-bottom: 1px solid #e0e6ed;
            color: var(--primary-color);
            font-size: 0.95rem;
            vertical-align: middle;
            background: white;
        }

        .products-table tbody tr {
            transition: all 0.3s ease;
            position: relative;
        }

        .products-table tbody tr:hover {
            background-color: #f8f9ff;
            transform: translateY(-2px);
            box-shadow: 0 3px 10px rgba(26, 35, 126, 0.08);
        }

        .products-table tbody tr:hover::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            height: 100%;
            width: 4px;
            background: var(--gradient-secondary);
        }

       
        .product-image-cell {
            width: 80px;
        }

        .product-image {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 8px;
            border: 2px solid #e0e6ed;
            transition: all 0.3s ease;
        }

        .products-table tr:hover .product-image {
            border-color: var(--secondary-color);
            transform: scale(1.05);
            box-shadow: 0 3px 10px rgba(63, 81, 181, 0.2);
        }

       
        .status-badge {
            display: inline-block;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            min-width: 100px;
            text-align: center;
        }

        .status-distributed {
            background: rgba(63, 81, 181, 0.1);
            color: var(--secondary-color);
            border: 1px solid rgba(63, 81, 181, 0.2);
        }

        .status-pending {
            background: rgba(255, 152, 0, 0.1);
            color: var(--warning-color);
            border: 1px solid rgba(255, 152, 0, 0.2);
        }

        
        .action-btn {
            padding: 0.7rem 1.2rem;
            background: var(--gradient-bg);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
            white-space: nowrap;
        }

        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(63, 81, 181, 0.3);
            background: linear-gradient(135deg, #303f9f, #1a237e);
        }

        
        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            background: white;
            border-radius: 15px;
            box-shadow: var(--card-shadow);
            grid-column: 1 / -1;
            border: 2px dashed #e0e6ed;
        }

        .empty-state i {
            font-size: 4rem;
            background: linear-gradient(135deg, #e0e6ed, #c3cfe2);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            margin-bottom: 1.5rem;
        }

        .empty-state h3 {
            color: var(--primary-color);
            margin-bottom: 1rem;
            font-size: 1.8rem;
        }

        .empty-state p {
            color: #666;
            max-width: 500px;
            margin: 0 auto 2rem;
            font-size: 1.1rem;
            line-height: 1.6;
        }

        
        .footer {
            background: var(--primary-color);
            color: white;
            padding: 2.5rem;
            text-align: center;
            margin-top: auto;
            position: relative;
            overflow: hidden;
        }

        .footer::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: var(--gradient-secondary);
        }

        .footer-content {
            max-width: 1400px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        .footer p {
            opacity: 0.9;
            font-size: 1rem;
        }

       
        @media (max-width: 1200px) {
            .products-container {
                padding: 2rem;
            }
            
            .page-header {
                padding: 2rem;
            }
        }

        @media (max-width: 992px) {
            .navbar {
                padding: 1rem;
            }
            
            .main-content {
                padding: 1.5rem;
            }
            
            .filter-grid {
                grid-template-columns: 1fr;
            }
            
            .header-content {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .header-actions {
                width: 100%;
                justify-content: space-between;
            }
        }

        @media (max-width: 768px) {
            .mobile-menu-btn {
                display: block;
            }
            
            .nav-links {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100vh;
                background: white;
                flex-direction: column;
                padding: 2rem;
                gap: 1.5rem;
                transform: translateX(-100%);
                opacity: 0;
                visibility: hidden;
                transition: all 0.4s ease;
                z-index: 1001;
                justify-content: flex-start;
                padding-top: 5rem;
            }
            
            .nav-links.active {
                transform: translateX(0);
                opacity: 1;
                visibility: visible;
            }
            
            .products-container {
                padding: 1.5rem;
            }
            
            .products-table th, 
            .products-table td {
                padding: 1rem 0.8rem;
                font-size: 0.9rem;
            }
            
            .action-btn {
                padding: 0.6rem 1rem;
                font-size: 0.85rem;
            }
            
            .header-text h2 {
                font-size: 1.8rem;
            }
        }

        @media (max-width: 480px) {
            .logo-text h1 {
                font-size: 1.5rem;
            }
            
            .stats-card {
                min-width: 100%;
            }
            
            .header-actions {
                flex-direction: column;
            }
            
            .back-btn, 
            .refresh-btn, 
            .clear-btn {
                width: 100%;
                justify-content: center;
            }
        }

       
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .fade-in {
            animation: fadeIn 0.6s ease-out;
        }

       
        .loading {
            display: inline-block;
            width: 20px;
            height: 20px;
            border: 3px solid rgba(63, 81, 181, 0.3);
            border-radius: 50%;
            border-top-color: var(--secondary-color);
            animation: spin 1s ease-in-out infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }
        
      
        .no-results {
            text-align: center;
            padding: 3rem;
            color: #666;
        }
        
        .no-results i {
            font-size: 3rem;
            color: #ccc;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>

   
    <main class="main-content fade-in">
        
        <section class="page-header">
            <div class="header-content">
                <div class="header-text">
                    <h2><i class="fas fa-boxes"></i> Products To Distribute</h2>
                    <p>View all products that you have processed and are ready for distribution to retailers</p>
                </div>
                <div class="stats-card">
                    <%
                        int totalProducts = 0;
                        try {
                            Connection conCount = dbconn.create();
                            PreparedStatement psCount = conCount.prepareStatement("SELECT COUNT(*) FROM `tracechain`.`products` WHERE distribute_name=? and distribute_email=? and distribute_status='Distributed' and retailer_status='' ");
                            psCount.setString(1, (String)sess.getAttribute("name"));
                            psCount.setString(2, (String)sess.getAttribute("email"));
                            ResultSet rsCount = psCount.executeQuery();
                            if (rsCount.next()) {
                                totalProducts = rsCount.getInt(1);
                            }
                            rsCount.close();
                            psCount.close();
                            conCount.close();
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>
                    <div class="stats-number" id="totalProducts"><%= totalProducts %></div>
                    <div class="stats-label">Products Ready</div>
                </div>
            </div>
            
            <div class="header-actions">
                <a href="distributorhome.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i>
                    Back to Dashboard
                </a>
            </div>
        </section>

      
        <section class="filter-section">
            <div class="filter-grid">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Search products by name, category, vehicle, or location...">
                </div>
                
                <div class="filter-group">
                    <select class="filter-select" id="categoryFilter">
                        <option value="">All Categories</option>
                        <option value="Electronics">Electronics</option>
                        <option value="Food">Food & Beverages</option>
                        <option value="Clothing">Clothing & Apparel</option>
                        <option value="Pharmaceuticals">Pharmaceuticals</option>
                        <option value="Automotive">Automotive</option>
                        <option value="Other">Other</option>
                    </select>
                </div>
                
                <div class="filter-actions">
                    <button class="refresh-btn" id="refreshBtn">
                        <i class="fas fa-sync-alt"></i> Refresh
                    </button>
                    <button class="clear-btn" id="clearBtn">
                        <i class="fas fa-times"></i> Clear Filters
                    </button>
                </div>
            </div>
        </section>

       
        <section class="products-container">
            <h3 class="section-title">
                <i class="fas fa-list-alt"></i> Products Distribution List
            </h3>
            
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                boolean hasProducts = false;

                try {
                    String name = (String) sess.getAttribute("name");
                    String email = (String) sess.getAttribute("email");
                    
                    con = dbconn.create();
                    ps = con.prepareStatement("SELECT * FROM `tracechain`.`products` WHERE distribute_name=? and distribute_email=? and distribute_status='Distributed' and retailer_status='' ");
                    ps.setString(1, name);
                    ps.setString(2, email);
                    rs = ps.executeQuery();
            %>
            
            <div class="table-wrapper">
                <% 
                    boolean hasData = false;
                    if (rs != null) {
                        rs.beforeFirst(); 
                        hasData = rs.next();
                        rs.beforeFirst();
                    }
                %>
                <% if (hasData) { %>
                <table class="products-table" id="productsTable">
                    <thead>
                        <tr>
                            <th><i class="fas fa-image"></i></th>
                            <th><i class="fas fa-box"></i> Product ID</th>
                            <th><i class="fas fa-layer-group"></i> Name</th>
                            <th><i class="fas fa-tag"></i> Quantity</th>
                            
                            <th><i class="fas fa-truck"></i> Vehicle</th>
                            <th><i class="fas fa-hashtag"></i> Vehicle No</th>
                            <th><i class="fas fa-weight"></i> Carried Qty</th>
                            <th><i class="fas fa-map-marker-alt"></i> Source</th>
                            <th><i class="fas fa-flag-checkered"></i> Destination</th>
                            <th><i class="fas fa-cogs"></i> Actions</th>
                        </tr>
                    </thead>
                    <tbody id="productsTableBody">
                        <%
                            while (rs.next()) {
                                hasProducts = true;
                                
                                String imageBase64 = "";
                                Blob blob = rs.getBlob("file");
                                if (blob != null) {
                                    byte[] imageBytes = blob.getBytes(1, (int) blob.length());
                                    imageBase64 = Base64.getEncoder().encodeToString(imageBytes);
                                }
                                
                                String productName = rs.getString(2);
                                String productId = rs.getString("product_uniqueid") != null ? rs.getString("product_uniqueid") : rs.getString(2);
                                String totalQuantity = rs.getString(3);
                                String category = rs.getString(4);
                                String vehicle_name = rs.getString("vehicle_name") != null ? rs.getString("vehicle_name") : "Not set";
                                String vehicle_number = rs.getString("vehicle_number") != null ? rs.getString("vehicle_number") : "N/A";
                                String carried_quantity = rs.getString("carried_quantity") != null ? rs.getString("carried_quantity") : "N/A";
                                String source = rs.getString("source") != null ? rs.getString("source") : "N/A";
                                String destination = rs.getString("destination") != null ? rs.getString("destination") : "N/A";
                        %>
                        <tr class="product-row" 
                            data-name="<%= productName.toLowerCase() %>" 
                            data-category="<%= category.toLowerCase() %>"
                            data-vehicle="<%= vehicle_name.toLowerCase() %>"
                            data-source="<%= source.toLowerCase() %>"
                            data-destination="<%= destination.toLowerCase() %>"
                            data-vehicleno="<%= vehicle_number.toLowerCase() %>"
                            data-quantity="<%= totalQuantity.toLowerCase() %>"
                            data-carried="<%= carried_quantity.toLowerCase() %>">
                            <td class="product-image-cell">
                                <% if (!imageBase64.isEmpty()) { %>
                                    <img src="data:image/jpeg;base64,<%= imageBase64 %>" 
                                         class="product-image" 
                                         alt="<%= productName %>"
                                         onerror="this.src='https://images.unsplash.com/photo-1505740420928-5e560c06d30e?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'">
                                <% } else { %>
                                    <img src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
                                         class="product-image" 
                                         alt="No image">
                                <% } %>
                            </td>
                            <td><strong><%= productName %></strong></td>
                            <td><%= totalQuantity %></td>
                            <td>
                                <span class="status-badge status-distributed">
                                    <%= category %>
                                </span>
                            </td>
                            <td><%= vehicle_name %></td>
                            <td><%= vehicle_number %></td>
                            <td><strong><%= carried_quantity %></strong></td>
                            <td><%= source %></td>
                            <td><%= destination %></td>
                            <td>
                                <a href="retailingdetails.jsp?PUID=<%= productId %>" class="action-btn">
                                    <i class="fas fa-eye"></i>
                                    Add Retailer Info
                                </a>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state">
                    <i class="fas fa-box-open"></i>
                    <h3>No Products Ready for Distribution</h3>
                    <p>There are currently no products assigned to you that are ready for distribution. Please check back later or contact your warehouse manager.</p>
                    <a href="distributingrequest.jsp" class="action-btn" style="margin-top: 1rem;">
                        <i class="fas fa-inbox"></i>
                        Check Distribution Requests
                    </a>
                </div>
                <% } %>
            </div>
            
            <%
                    if (rs != null) rs.close();
                    if (ps != null) ps.close();
                    if (con != null) con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception e) {}
                    try { if (ps != null) ps.close(); } catch (Exception e) {}
                    try { if (con != null) con.close(); } catch (Exception e) {}
                }
            %>
        </section>
    </main>

   
    <footer class="footer fade-in">
        <div class="footer-content">
            <p>Distributor Module | Products Distribution Management</p>
            <p>Supply Chain Management System</p>
        </div>
    </footer>

    <script>
        
        const searchInput = document.getElementById('searchInput');
        const categoryFilter = document.getElementById('categoryFilter');
        const productsTableBody = document.getElementById('productsTableBody');
        const totalProductsElement = document.getElementById('totalProducts');
        
        function filterProducts() {
            const searchTerm = searchInput.value.toLowerCase().trim();
            const selectedCategory = categoryFilter.value.toLowerCase();
            const productRows = document.querySelectorAll('.product-row');
            let visibleCount = 0;
            
            productRows.forEach(row => {
                const name = row.dataset.name || '';
                const category = row.dataset.category || '';
                const vehicle = row.dataset.vehicle || '';
                const source = row.dataset.source || '';
                const destination = row.dataset.destination || '';
                const vehicleno = row.dataset.vehicleno || '';
                const quantity = row.dataset.quantity || '';
                const carried = row.dataset.carried || '';
                
                let matchesSearch = true;
                let matchesCategory = true;
                
                
                if (searchTerm) {
                    matchesSearch = 
                        name.includes(searchTerm) || 
                        category.includes(searchTerm) ||
                        vehicle.includes(searchTerm) ||
                        source.includes(searchTerm) ||
                        destination.includes(searchTerm) ||
                        vehicleno.includes(searchTerm) ||
                        quantity.includes(searchTerm) ||
                        carried.includes(searchTerm);
                }
                
              
                if (selectedCategory) {
                    matchesCategory = category.includes(selectedCategory);
                }
                
              
                if (matchesSearch && matchesCategory) {
                    row.style.display = 'table-row';
                    visibleCount++;
                } else {
                    row.style.display = 'none';
                }
            });
            
           
            if (totalProductsElement) {
                totalProductsElement.textContent = visibleCount;
            }
            
            
            handleNoResults(visibleCount, productRows.length);
        }
        
        function handleNoResults(visibleCount, totalRows) {
            const table = document.getElementById('productsTable');
            const existingNoResults = document.getElementById('noResultsRow');
            
            if (visibleCount === 0 && totalRows > 0) {
               
                if (!existingNoResults && table) {
                    const tbody = table.querySelector('tbody');
                    if (tbody) {
                        const noResultsRow = document.createElement('tr');
                        noResultsRow.id = 'noResultsRow';
                        noResultsRow.innerHTML = `
                            <td colspan="10" style="text-align: center; padding: 40px; background: #f8f9ff;">
                                <div style="color: #666;">
                                    <i class="fas fa-search fa-3x" style="color: #ccc; margin-bottom: 15px;"></i>
                                    <h3 style="color: var(--primary-color); margin-bottom: 10px;">No Products Found</h3>
                                    <p style="margin-bottom: 20px;">Try adjusting your search or filter criteria</p>
                                    <button class="action-btn" onclick="clearFilters()" style="margin: 0 auto;">
                                        <i class="fas fa-times"></i> Clear All Filters
                                    </button>
                                </div>
                            </td>
                        `;
                        tbody.appendChild(noResultsRow);
                    }
                }
            } else {
                
                if (existingNoResults) {
                    existingNoResults.remove();
                }
            }
        }
        
        function clearFilters() {
            searchInput.value = '';
            categoryFilter.value = '';
            filterProducts();
            searchInput.focus();
        }
        
       
        searchInput.addEventListener('input', filterProducts);
        categoryFilter.addEventListener('change', filterProducts);
        
       
        document.getElementById('clearBtn').addEventListener('click', clearFilters);
        
       
        document.getElementById('refreshBtn').addEventListener('click', function() {
            const btn = this;
            const originalHTML = btn.innerHTML;
            btn.innerHTML = '<div class="loading"></div> Refreshing...';
            btn.disabled = true;
            
            setTimeout(() => {
                location.reload();
            }, 800);
        });
        
        
        document.addEventListener('DOMContentLoaded', function() {
            const tableRows = document.querySelectorAll('.product-row');
            tableRows.forEach((row, index) => {
                
                row.style.animationDelay = `${index * 0.05}s`;
            });
            
            
            document.addEventListener('keydown', function(e) {
                if (e.key === 'Escape') {
                    clearFilters();
                }
                if (e.key === 'f' && (e.ctrlKey || e.metaKey)) {
                    e.preventDefault();
                    searchInput.focus();
                    searchInput.select();
                }
                if (e.key === 'r' && (e.ctrlKey || e.metaKey)) {
                    e.preventDefault();
                    document.getElementById('refreshBtn').click();
                }
            });
            
            
            filterProducts();
        });
        
      
        document.querySelectorAll('.action-btn, .refresh-btn, .clear-btn, .back-btn').forEach(button => {
            button.addEventListener('click', function(e) {
                const ripple = document.createElement('span');
                const rect = this.getBoundingClientRect();
                const size = Math.max(rect.width, rect.height);
                const x = e.clientX - rect.left - size / 2;
                const y = e.clientY - rect.top - size / 2;
                
                ripple.style.cssText = `
                    position: absolute;
                    border-radius: 50%;
                    background: rgba(255, 255, 255, 0.7);
                    transform: scale(0);
                    animation: ripple-animation 0.6s linear;
                    width: ${size}px;
                    height: ${size}px;
                    top: ${y}px;
                    left: ${x}px;
                    pointer-events: none;
                    z-index: 1;
                `;
                
                this.style.position = 'relative';
                this.style.overflow = 'hidden';
                this.appendChild(ripple);
                
                setTimeout(() => {
                    ripple.remove();
                }, 600);
            });
        });

        
        const style = document.createElement('style');
        style.textContent = `
            @keyframes ripple-animation {
                to {
                    transform: scale(4);
                    opacity: 0;
                }
            }
        `;
        document.head.appendChild(style);
    </script>
</body>
</html>