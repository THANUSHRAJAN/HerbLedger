<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="DBcon.dbconn" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>My Processed Products | Supply Chain Management</title>
    
   
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --accent-color: #27ae60;
            --warning-color: #e67e22;
            --danger-color: #e74c3c;
            --light-color: #ecf0f1;
            --dark-color: #2c3e50;
            --gradient-bg: linear-gradient(135deg, #3498db, #2c3e50);
            --success-color: #2ecc71;
        }

        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }

      
        .header {
            text-align: center;
            margin-bottom: 40px;
            padding: 30px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            position: relative;
            overflow: hidden;
        }

        .header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: var(--gradient-bg);
        }

        .header-content {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .back-btn {
            padding: 12px 25px;
            background: #f8fafc;
            color: var(--primary-color);
            border: 2px solid #e0e6ed;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
        }

        .back-btn:hover {
            background: var(--secondary-color);
            color: white;
            border-color: var(--secondary-color);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.2);
        }

        .header h1 {
            font-size: 2.5rem;
            color: var(--primary-color);
            margin-bottom: 10px;
        }

        .header p {
            color: #666;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }

      
        .search-section {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
        }

        .search-container {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            align-items: center;
        }

        .search-box {
            flex: 1;
            min-width: 300px;
            position: relative;
        }

        .search-box input {
            width: 100%;
            padding: 15px 20px 15px 50px;
            border: 2px solid #e0e6ed;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #f8fafc;
        }

        .search-box input:focus {
            outline: none;
            border-color: var(--secondary-color);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }

        .search-box i {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 1.2rem;
        }

        .filter-select {
            padding: 15px 25px;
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
        }

        .refresh-btn {
            padding: 15px 25px;
            background: var(--gradient-bg);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .refresh-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.3);
        }

        
        .products-container {
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            overflow-x: auto;
            margin-bottom: 40px;
        }

        .products-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .products-table th {
            background: var(--gradient-bg);
            color: white;
            padding: 18px 15px;
            text-align: left;
            font-weight: 600;
            font-size: 0.95rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            position: sticky;
            top: 0;
        }

        .products-table th:first-child {
            border-radius: 10px 0 0 0;
        }

        .products-table th:last-child {
            border-radius: 0 10px 0 0;
        }

        .products-table td {
            padding: 18px 15px;
            border-bottom: 1px solid #e0e6ed;
            color: var(--primary-color);
            font-size: 0.95rem;
            vertical-align: middle;
        }

        .products-table tbody tr {
            transition: all 0.3s ease;
        }

        .products-table tbody tr:hover {
            background-color: #f8fafc;
            transform: translateY(-2px);
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.08);
        }

        .product-image-cell {
            width: 100px;
        }

        .product-image {
            width: 70px;
            height: 70px;
            object-fit: cover;
            border-radius: 8px;
            border: 2px solid #e0e6ed;
            transition: all 0.3s ease;
        }

        .products-table tr:hover .product-image {
            border-color: var(--secondary-color);
            transform: scale(1.05);
        }

        .status-badge {
            display: inline-block;
            padding: 6px 15px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .status-processed {
            background-color: rgba(39, 174, 96, 0.1);
            color: var(--accent-color);
            border: 1px solid rgba(39, 174, 96, 0.2);
        }

        .action-btn {
            padding: 10px 20px;
            background: var(--secondary-color);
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
        }

        .action-btn:hover {
            background: #2980b9;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.2);
        }

        .action-btn.view-btn {
            background: var(--accent-color);
        }

        .action-btn.view-btn:hover {
            background: #219653;
        }

       
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            grid-column: 1 / -1;
        }

        .empty-state i {
            font-size: 4rem;
            color: #cbd5e1;
            margin-bottom: 20px;
        }

        .empty-state h3 {
            color: var(--primary-color);
            margin-bottom: 10px;
            font-size: 1.5rem;
        }

        .empty-state p {
            color: #666;
            max-width: 500px;
            margin: 0 auto 30px;
        }

        
        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-top: 30px;
        }

        .pagination-btn {
            padding: 10px 20px;
            background: #f8fafc;
            color: var(--primary-color);
            border: 2px solid #e0e6ed;
            border-radius: 8px;
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .pagination-btn:hover:not(:disabled) {
            background: var(--secondary-color);
            color: white;
            border-color: var(--secondary-color);
        }

        .pagination-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        .pagination-info {
            color: var(--primary-color);
            font-size: 0.9rem;
            font-weight: 500;
        }

       
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .fade-in {
            animation: fadeIn 0.6s ease-out;
        }

        
        @media (max-width: 1200px) {
            .products-container {
                overflow-x: auto;
            }
            
            .products-table {
                min-width: 1000px;
            }
        }

        @media (max-width: 768px) {
            .search-container {
                flex-direction: column;
            }
            
            .search-box {
                min-width: 100%;
            }
            
            .header h1 {
                font-size: 2rem;
            }
            
            .header-content {
                flex-direction: column;
                gap: 20px;
                align-items: stretch;
            }
            
            .back-btn {
                align-self: flex-start;
                width: auto;
            }
            
            .products-table th,
            .products-table td {
                padding: 12px 8px;
                font-size: 0.85rem;
            }
            
            .action-btn {
                padding: 8px 15px;
                font-size: 0.8rem;
            }
        }

        @media (max-width: 480px) {
            .container {
                padding: 10px;
            }
            
            .header {
                padding: 20px;
            }
            
            .products-container {
                padding: 15px;
            }
        }
    </style>
</head>
<body>
    <div class="container fade-in">
       
        <div class="header">
            <div class="header-content">
                <button class="back-btn" onclick="goBack()">
                    <i class="fas fa-arrow-left"></i>
                    Back to Dashboard
                </button>
                <div>
                    <h1><i class="fas fa-boxes"></i> My Processed Products</h1>
                    <p>View all products that you have processed and are ready for distribution</p>
                </div>
                <div style="width: 120px;"></div> 
            </div>
        </div>

        
        <div class="search-section">
            <div class="search-container">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Search products by name, category, or description...">
                </div>
                <select class="filter-select" id="categoryFilter">
                    <option value="">All Categories</option>
                    <option value="Electronics">Electronics</option>
                    <option value="Food">Food</option>
                    <option value="Clothing">Clothing</option>
                    <option value="Pharmaceuticals">Pharmaceuticals</option>
                    <option value="Other">Other</option>
                </select>
                <button class="refresh-btn" id="refreshBtn">
                    <i class="fas fa-sync-alt"></i> Refresh
                </button>
            </div>
        </div>

       
        <div class="products-container">
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                boolean hasProducts = false;
                int totalProducts = 0;

                try {
                    HttpSession s = request.getSession();
                    String name = (String) s.getAttribute("name");
                    String email = (String) s.getAttribute("email");
                    String contact = (String) s.getAttribute("contact");
                    
                    con = dbconn.create();
                    ps = con.prepareStatement("SELECT * FROM `tracechain`.`products` WHERE process_email=? and process_status='Processed' and distribute_status='' ");
                    ps.setString(1, email);
                    rs = ps.executeQuery();
            %>
            
            <% if (rs.isBeforeFirst()) { %>
            <table class="products-table" id="productsTable">
                <thead>
                    <tr>
                        <th><i class="fas fa-image"></i> Product</th>
                        <th><i class="fas fa-box"></i> Product Name</th>
                        <th><i class="fas fa-layer-group"></i> Total Quantity</th>
                        <th><i class="fas fa-tag"></i> Category</th>
                        <th><i class="fas fa-align-left"></i> Description</th>
                        <th><i class="fas fa-cogs"></i> Processed Quantity</th>
                        <th><i class="fas fa-calendar"></i> Expiry Date</th>
                        <th><i class="fas fa-balance-scale"></i> Quantity Per Unit</th>
                        <th><i class="fas fa-weight"></i> Package Weight</th>
                        <th><i class="fas fa-truck"></i> Actions</th>
                    </tr>
                </thead>
                <tbody id="productsTableBody">
                    <%
                        while (rs.next()) {
                            hasProducts = true;
                            totalProducts++;
                            
                            String imageBase64 = "";
                            Blob blob = rs.getBlob("file");
                            if (blob != null) {
                                byte[] imageBytes = blob.getBytes(1, (int) blob.length());
                                imageBase64 = Base64.getEncoder().encodeToString(imageBytes);
                            }
                            
                            String productName = rs.getString(2);
                            String productId = rs.getString(2); 
                            String totalQuantity = rs.getString(3);
                            String category = rs.getString(4);
                            String description = rs.getString(5);
                            String processedQty = rs.getString("processedQty") != null ? rs.getString("processedQty") : "0";
                            String expiryDate = rs.getString("expiryDate") != null ? rs.getString("expiryDate") : "Not set";
                            String quantityPerUnit = rs.getString("quantityPerUnit") != null ? rs.getString("quantityPerUnit") : "N/A";
                            String packageWeight = rs.getString("packageWeight") != null ? rs.getString("packageWeight") : "N/A";
                            
                            
                            if(description != null && description.length() > 80) {
                                description = description.substring(0, 80) + "...";
                            }
                    %>
                    <tr class="product-row" 
                        data-name="<%= productName.toLowerCase() %>" 
                        data-category="<%= category.toLowerCase() %>" 
                        data-description="<%= description.toLowerCase() %>">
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
                            <span class="status-badge status-processed">
                                <%= category %>
                            </span>
                        </td>
                        <td><%= description %></td>
                        <td><strong><%= processedQty %></strong></td>
                        <td><%= expiryDate %></td>
                        <td><%= quantityPerUnit %></td>
                        <td><%= packageWeight %> kg</td>
                        <td>
                            <a href="distributedet.jsp?PUID=<%= productId %>" class="action-btn view-btn">
                                <i class="fas fa-eye"></i>
                                View Distributors
                            </a>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
            
            
            <div class="mt-4 text-center text-muted" style="padding: 15px; background: #f8fafc; border-radius: 10px;">
                <small id="visibleCount">Showing <%= totalProducts %> processed product(s)</small>
            </div>
            
            <% } else { %>
            <div class="empty-state">
                <i class="fas fa-box-open"></i>
                <h3>No Processed Products Found</h3>
                <p>You haven't processed any products yet. Start by checking your processing requests.</p>
                <button class="refresh-btn" onclick="window.location.href='Processing.jsp'">
                    <i class="fas fa-arrow-left"></i>
                    Back to Dashboard
                </button>
            </div>
            <% } %>
            
            <%
                    if (rs != null) rs.close();
                    if (ps != null) ps.close();
                    if (con != null) con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                } finally {
                    if (rs != null) rs.close();
                    if (ps != null) ps.close();
                    if (con != null) con.close();
                }
            %>
        </div>
    </div>

    <script>
       
        function goBack() {
    		window.location.href = "Processing.jsp";
		}


        
        const searchInput = document.getElementById('searchInput');
        const categoryFilter = document.getElementById('categoryFilter');
        const productsTableBody = document.getElementById('productsTableBody');
        const visibleCountElement = document.getElementById('visibleCount');
        
        function filterProducts() {
            const searchTerm = searchInput.value.toLowerCase();
            const selectedCategory = categoryFilter.value.toLowerCase();
            const productRows = document.querySelectorAll('.product-row');
            let visibleCount = 0;
            
            productRows.forEach(row => {
                const name = row.dataset.name;
                const category = row.dataset.category;
                const description = row.dataset.description;
                
                let matchesSearch = true;
                let matchesCategory = true;
                
               
                if (searchTerm) {
                    matchesSearch = name.includes(searchTerm) || 
                                   category.includes(searchTerm) ||
                                   description.includes(searchTerm);
                }
                
               
                if (selectedCategory) {
                    matchesCategory = category.includes(selectedCategory);
                }
                
                
                if (matchesSearch && matchesCategory) {
                    row.style.display = '';
                    visibleCount++;
                    
                    
                    row.style.animation = 'fadeIn 0.5s ease-out';
                } else {
                    row.style.display = 'none';
                }
            });
            
            
            if (visibleCountElement) {
                if (visibleCount === 0 && productRows.length > 0) {
                    visibleCountElement.innerHTML = '<i class="fas fa-search me-1"></i> No products match your search criteria';
                    visibleCountElement.style.color = '#e74c3c';
                } else {
                    visibleCountElement.textContent = `Showing ${visibleCount} processed product(s)`;
                    visibleCountElement.style.color = '#6c757d';
                }
            }
            
            
            if (visibleCount === 0 && productRows.length > 0) {
                showNoResultsMessage();
            } else {
                removeNoResultsMessage();
            }
        }
        
        function showNoResultsMessage() {
            const table = document.getElementById('productsTable');
            if (!document.getElementById('noResultsRow')) {
                const tbody = table.querySelector('tbody');
                const noResultsRow = document.createElement('tr');
                noResultsRow.id = 'noResultsRow';
                noResultsRow.className = 'empty-row';
                noResultsRow.innerHTML = `
                    <td colspan="10" style="text-align: center; padding: 40px;">
                        <i class="fas fa-search fa-3x" style="color: #cbd5e1; margin-bottom: 15px;"></i>
                        <h3 style="color: var(--primary-color); margin-bottom: 10px;">No Matching Products</h3>
                        <p style="color: #666; margin-bottom: 20px;">Try adjusting your search or filter criteria</p>
                        <button class="action-btn" onclick="clearFilters()">
                            <i class="fas fa-times"></i> Clear Filters
                        </button>
                    </td>
                `;
                tbody.appendChild(noResultsRow);
            }
        }
        
        function removeNoResultsMessage() {
            const noResultsRow = document.getElementById('noResultsRow');
            if (noResultsRow) {
                noResultsRow.remove();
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
        
        
        document.getElementById('refreshBtn').addEventListener('click', function() {
            const btn = this;
            btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Refreshing...';
            btn.disabled = true;
            
            setTimeout(() => {
                location.reload();
            }, 500);
        });
        
        
        document.addEventListener('DOMContentLoaded', function() {
            const tableRows = document.querySelectorAll('.product-row');
            tableRows.forEach((row, index) => {
                
                row.style.animationDelay = `${index * 0.05}s`;
                
               
                row.addEventListener('click', function() {
                   
                    document.querySelectorAll('.product-row').forEach(r => {
                        r.style.backgroundColor = '';
                    });
                    
                    
                    this.style.backgroundColor = '#f0f9ff';
                    
                   
                    const productName = this.cells[1].textContent;
                    const productId = this.querySelector('a')?.href.split('PUID=')[1];
                    
                    console.log('Selected product:', productName, 'ID:', productId);
                });
            });
            
            
            document.addEventListener('keydown', function(e) {
                if (e.key === 'Escape') {
                    clearFilters();
                }
                if (e.key === 'f' && e.ctrlKey) {
                    e.preventDefault();
                    searchInput.focus();
                }
                if (e.key === 'r' && e.ctrlKey) {
                    e.preventDefault();
                    document.getElementById('refreshBtn').click();
                }
            });
        });
        
        
        function scrollToTable() {
            const tableContainer = document.querySelector('.products-container');
            tableContainer.scrollIntoView({ behavior: 'smooth' });
        }
    </script>
</body>
</html>