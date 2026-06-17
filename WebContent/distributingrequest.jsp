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
    <title>Distributed Products | Supply Chain Management</title>
    
    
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
        }

        body {
            background: linear-gradient(135deg, #f5f7ff 0%, #e3e8ff 100%);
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
            box-shadow: 0 10px 30px rgba(26, 35, 126, 0.15);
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
            text-decoration: none;
            box-shadow: 0 4px 12px rgba(63, 81, 181, 0.2);
        }

        .back-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(63, 81, 181, 0.3);
            background: linear-gradient(135deg, #303f9f, #1a237e);
        }

        .header h1 {
            font-size: 2.5rem;
            color: var(--primary-color);
            margin-bottom: 10px;
            font-weight: 700;
        }

        .header p {
            color: #666;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        
        .search-section {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: 0 5px 20px rgba(26, 35, 126, 0.1);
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
            box-shadow: 0 0 0 3px rgba(63, 81, 181, 0.1);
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
            min-width: 200px;
        }

        .filter-select:focus {
            outline: none;
            border-color: var(--secondary-color);
        }

        .filter-select option {
            padding: 10px;
        }

        .clear-btn {
            padding: 15px 25px;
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
        }

        .clear-btn:hover {
            background: #ffebee;
            border-color: var(--danger-color);
            color: var(--danger-color);
        }

        
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
            margin-bottom: 40px;
        }

        
        .product-card {
            height: 450px;
            perspective: 1500px;
            cursor: pointer;
        }

        .card-inner {
            position: relative;
            width: 100%;
            height: 100%;
            text-align: center;
            transition: transform 0.8s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            transform-style: preserve-3d;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(50, 50, 93, 0.1), 0 5px 15px rgba(0, 0, 0, 0.07);
        }

        .product-card:hover .card-inner {
            transform: rotateY(5deg) scale(1.02);
        }

        .product-card.flipped .card-inner {
            transform: rotateY(180deg);
        }

        .card-front, .card-back {
            position: absolute;
            width: 100%;
            height: 100%;
            -webkit-backface-visibility: hidden;
            backface-visibility: hidden;
            border-radius: 20px;
            overflow: hidden;
        }

        .card-front {
            background: white;
            display: flex;
            flex-direction: column;
        }

        .card-back {
            background: var(--gradient-bg);
            color: white;
            transform: rotateY(180deg);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 30px;
        }

        
        .product-image-container {
            height: 250px;
            overflow: hidden;
            position: relative;
        }

        .product-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .product-card:hover .product-image {
            transform: scale(1.05);
        }

        .product-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            background: var(--gradient-secondary);
            color: white;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            box-shadow: 0 3px 10px rgba(76, 175, 80, 0.3);
        }

        .product-info {
            padding: 25px;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .product-id {
            font-size: 0.9rem;
            color: #666;
            margin-bottom: 5px;
            font-family: 'Courier New', monospace;
            background: #f5f7ff;
            padding: 5px 10px;
            border-radius: 6px;
            display: inline-block;
        }

        .product-name {
            font-size: 1.5rem;
            color: var(--primary-color);
            margin-bottom: 15px;
            font-weight: 700;
            line-height: 1.3;
        }

        .product-meta {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
            margin-bottom: 20px;
        }

        .meta-item {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 5px;
            padding: 12px;
            background: #f8f9ff;
            border-radius: 10px;
            border: 1px solid #e8eaf6;
        }

        .meta-label {
            font-size: 0.8rem;
            color: #666;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .meta-value {
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--primary-color);
        }

        .status-badge {
            display: inline-block;
            padding: 6px 12px;
            background: #e8f5e9;
            color: var(--accent-color);
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            border: 1px solid #c8e6c9;
        }

        .flip-hint {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: var(--secondary-color);
            font-weight: 600;
            margin-top: 10px;
            padding: 10px;
            background: rgba(63, 81, 181, 0.1);
            border-radius: 10px;
        }

        .flip-hint i {
            animation: bounce 2s infinite;
        }

       
        .qr-container {
            width: 200px;
            height: 200px;
            background: white;
            border-radius: 15px;
            padding: 15px;
            margin-bottom: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.2);
            position: relative;
            overflow: hidden;
        }

        .qr-container::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: linear-gradient(
                45deg,
                transparent,
                rgba(255, 255, 255, 0.1),
                transparent
            );
            transform: rotate(45deg);
            animation: shine 3s infinite;
        }

        @keyframes shine {
            0% { transform: translateX(-100%) translateY(-100%) rotate(45deg); }
            100% { transform: translateX(100%) translateY(100%) rotate(45deg); }
        }

        .qr-container img {
            width: 100%;
            height: 100%;
            object-fit: contain;
            position: relative;
            z-index: 1;
        }

        .qr-title {
            font-size: 1.3rem;
            margin-bottom: 15px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .distribute-btn {
            padding: 15px 30px;
            background: white;
            color: var(--primary-color);
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            text-decoration: none;
        }

        .distribute-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
            background: #f5f7ff;
        }

        .flip-back-hint {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: rgba(255, 255, 255, 0.9);
            font-weight: 600;
            margin-top: 25px;
            padding: 10px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 10px;
        }

       
        .empty-state {
            text-align: center;
            padding: 80px 20px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 5px 20px rgba(26, 35, 126, 0.1);
            grid-column: 1 / -1;
        }

        .empty-state i {
            font-size: 5rem;
            color: #e8eaf6;
            margin-bottom: 25px;
            opacity: 0.6;
        }

        .empty-state h3 {
            color: var(--primary-color);
            margin-bottom: 15px;
            font-size: 1.8rem;
            font-weight: 600;
        }

        .empty-state p {
            color: #666;
            max-width: 500px;
            margin: 0 auto 30px;
            font-size: 1.1rem;
            line-height: 1.6;
        }

        .empty-btn {
            padding: 15px 30px;
            background: var(--gradient-bg);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
        }

        .empty-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(63, 81, 181, 0.3);
        }

       
        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {
                transform: translateY(0);
            }
            40% {
                transform: translateY(-5px);
            }
            60% {
                transform: translateY(-3px);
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

       
        .product-count {
            position: absolute;
            top: 20px;
            right: 20px;
            background: var(--gradient-secondary);
            color: white;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
            box-shadow: 0 3px 10px rgba(76, 175, 80, 0.3);
        }

        
        @media (max-width: 1200px) {
            .products-grid {
                grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            }
        }

        @media (max-width: 992px) {
            .products-grid {
                grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            }
            
            .header h1 {
                font-size: 2.2rem;
            }
            
            .search-container {
                flex-direction: column;
                align-items: stretch;
            }
            
            .search-box {
                min-width: 100%;
            }
            
            .filter-select {
                min-width: 100%;
            }
            
            .clear-btn {
                width: 100%;
                justify-content: center;
            }
        }

        @media (max-width: 768px) {
            .container {
                padding: 10px;
            }
            
            .header {
                padding: 20px;
            }
            
            .header-content {
                flex-direction: column;
                gap: 20px;
                text-align: center;
            }
            
            .back-btn {
                align-self: center;
            }
            
            .products-grid {
                grid-template-columns: 1fr;
                gap: 25px;
            }
            
            .product-card {
                height: 420px;
            }
            
            .product-image-container {
                height: 230px;
            }
        }

        @media (max-width: 480px) {
            .header h1 {
                font-size: 1.8rem;
            }
            
            .product-info {
                padding: 20px;
            }
            
            .product-name {
                font-size: 1.3rem;
            }
            
            .product-meta {
                grid-template-columns: 1fr;
                gap: 10px;
            }
            
            .qr-container {
                width: 180px;
                height: 180px;
            }
        }

        
        .loading {
            display: none;
            text-align: center;
            padding: 40px;
            grid-column: 1 / -1;
        }

        .loading i {
            font-size: 2rem;
            color: var(--secondary-color);
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    </style>
</head>
<body>
    <div class="container fade-in">
        
        <div class="header">
            <div class="header-content">
                <a href="distributorhome.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i>
                    Back to Dashboard
                </a>
                <div>
                    <h1><i class="fas fa-truck-loading"></i> Distributed Products</h1>
                    <p>View and manage products that have been distributed to retailers</p>
                </div>
                <div class="product-count" id="productCount">0 Products</div>
            </div>
        </div>

        
        <div class="search-section">
            <div class="search-container">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Search products by ID, name, category, or description...">
                </div>
                <select class="filter-select" id="categoryFilter">
                    <option value="">All Categories</option>
                    <option value="Electronics">Electronics</option>
                    <option value="Food">Food Products</option>
                    <option value="Clothing">Clothing & Apparel</option>
                    <option value="Pharmaceuticals">Pharmaceuticals</option>
                    <option value="Cosmetics">Cosmetics</option>
                    <option value="Household">Household Items</option>
                    <option value="Other">Other Categories</option>
                </select>
                <button class="clear-btn" id="clearFilters">
                    <i class="fas fa-times"></i> Clear Filters
                </button>
            </div>
        </div>

        
        <div class="loading" id="loadingIndicator">
            <i class="fas fa-spinner"></i>
            <p>Loading products...</p>
        </div>

       
        <div class="products-grid" id="productsGrid">
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                PreparedStatement ps1 = null;
                ResultSet rs1 = null;
                int productCount = 0;
                boolean hasProducts = false;

                try {
                    HttpSession s = request.getSession();
                    String name = (String) s.getAttribute("name");
                    String email = (String) s.getAttribute("email");
                    
                    System.out.println("Distributor Email: " + email);
                    
                    con = dbconn.create();
                    
                    
                    ps = con.prepareStatement("SELECT * FROM `tracechain`.`products` WHERE distribute_email=? AND distribute_status=? ORDER BY id DESC");
                    ps.setString(1, email);
                    ps.setString(2, "Forwarded");
                    rs = ps.executeQuery();
                    
                    while (rs.next()) {
                        hasProducts = true;
                        productCount++;
                        String productId = rs.getString(2);
                        String productName = rs.getString(3);
                        String quantity = rs.getString(4);
                        String category = rs.getString(5);
                        String description = rs.getString(6);

                        
                        ps1 = con.prepareStatement("SELECT * FROM `tracechain`.`qr` WHERE puid=?");
                        ps1.setString(1, productId);
                        rs1 = ps1.executeQuery();

                        if (rs1.next()) {
                            String qrImageBase64 = "";
                            String uid = rs1.getString(4); 
                            Blob blob1 = rs1.getBlob("image");
                            if (blob1 != null) {
                                byte[] imageBytes1 = blob1.getBytes(1, (int) blob1.length());
                                qrImageBase64 = Base64.getEncoder().encodeToString(imageBytes1);
                            }
                            
                            String productImageBase64 = "";
                            Blob blob = rs.getBlob("file");
                            if (blob != null) {
                                byte[] imageBytes = blob.getBytes(1, (int) blob.length());
                                productImageBase64 = Base64.getEncoder().encodeToString(imageBytes);
                            }
            %>
            <div class="product-card" 
                 data-id="<%= productId %>" 
                 data-name="<%= productName.toLowerCase() %>" 
                 data-category="<%= category %>" 
                 data-quantity="<%= quantity %>" 
                 data-description="<%= description.toLowerCase() %>"
                 data-uid="<%= uid %>">
                <div class="card-inner">
                    
                    <div class="card-front">
                        <div class="product-image-container">
                            <img src="data:image/jpeg;base64,<%= productImageBase64 %>" 
                                 class="product-image" 
                                 alt="<%= productName %>"
                                 onerror="this.src='https://images.unsplash.com/photo-1560749003-f4b1e17e2dff?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'">
                            <div class="product-badge">
                                <%= category %>
                            </div>
                        </div>
                        <div class="product-info">
                            <div>
                                <div class="product-id">#<%= productId %></div>
                                <div class="product-name"><%= productName %></div>
                                <div class="product-meta">
                                    <div class="meta-item">
                                        <span class="meta-label">Quantity</span>
                                        <span class="meta-value"><%= quantity %> units</span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Status</span>
                                        <span class="meta-value">
                                            <span class="status-badge">
                                                <i class="fas fa-check-circle"></i> Distributed
                                            </span>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="flip-hint">
                                <i class="fas fa-sync-alt"></i>
                                Click to view QR Code
                            </div>
                        </div>
                    </div>
                    
                   
                    <div class="card-back">
                        <div class="qr-container">
                            <img src="data:image/jpeg;base64,<%= qrImageBase64 %>" 
                                 alt="QR Code"
                                 onerror="this.src='https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=<%= productId %>'">
                        </div>
                        <div class="qr-title">Distribution QR Code</div>
                        <a href="distributingdetails.jsp?data=<%= uid %>" class="distribute-btn">
                            <i class="fas fa-truck"></i>
                            Distribution Details
                        </a>
                        <div class="flip-back-hint">
                            <i class="fas fa-sync-alt"></i>
                            Click to view Product Details
                        </div>
                    </div>
                </div>
            </div>
            <%
                        }
                        if (rs1 != null) {
                            rs1.close();
                            ps1.close();
                        }
                    }
                    
                    if (!hasProducts) {
            %>
            <div class="empty-state">
                <i class="fas fa-box-open"></i>
                <h3>No Distributed Products Found</h3>
                <p>You haven't distributed any products yet. Start by checking your distribution requests from the dashboard.</p>
                <a href="distributorhome.jsp" class="empty-btn">
                    <i class="fas fa-arrow-left"></i>
                    Go to Dashboard
                </a>
            </div>
            <%
                    }
                    
                } catch (SQLException e) {
                    e.printStackTrace();
            %>
            <div class="empty-state">
                <i class="fas fa-exclamation-triangle" style="color: #ff9800;"></i>
                <h3>Database Error</h3>
                <p>There was an error loading your products. Please try refreshing the page or contact support if the problem persists.</p>
                <a href="javascript:location.reload()" class="empty-btn">
                    <i class="fas fa-sync-alt"></i>
                    Refresh Page
                </a>
            </div>
            <%
                } finally {
                    try {
                        if (rs1 != null) rs1.close();
                        if (ps1 != null) ps1.close();
                        if (rs != null) rs.close();
                        if (ps != null) ps.close();
                        if (con != null) con.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            %>
        </div>
    </div>

    <script>
        
        const productCount = <%= productCount %>;
        document.getElementById('productCount').textContent = productCount + ' Products';
        
        
        document.querySelectorAll('.product-card').forEach(card => {
            card.addEventListener('click', function(e) {
               
                if (e.target.closest('.distribute-btn')) {
                    return;
                }
                this.classList.toggle('flipped');
            });
        });

       
        const searchInput = document.getElementById('searchInput');
        const categoryFilter = document.getElementById('categoryFilter');
        const clearFiltersBtn = document.getElementById('clearFilters');
        const productsGrid = document.getElementById('productsGrid');
        const loadingIndicator = document.getElementById('loadingIndicator');
        
        function filterProducts() {
            const searchTerm = searchInput.value.toLowerCase().trim();
            const selectedCategory = categoryFilter.value;
            let visibleCount = 0;
            
            document.querySelectorAll('.product-card').forEach(card => {
                const id = card.dataset.id.toLowerCase();
                const name = card.dataset.name;
                const category = card.dataset.category;
                const description = card.dataset.description;
                
                const matchesSearch = id.includes(searchTerm) || 
                                     name.includes(searchTerm) || 
                                     description.includes(searchTerm) ||
                                     category.toLowerCase().includes(searchTerm);
                
                const matchesCategory = !selectedCategory || category === selectedCategory;
                
                if (matchesSearch && matchesCategory) {
                    card.style.display = 'block';
                    card.style.opacity = '1';
                    card.style.transform = 'scale(1)';
                    visibleCount++;
                } else {
                    card.style.opacity = '0';
                    card.style.transform = 'scale(0.9)';
                    setTimeout(() => {
                        card.style.display = 'none';
                    }, 200);
                }
            });
            
            
            document.getElementById('productCount').textContent = visibleCount + ' Products';
            
            
            const emptyState = document.querySelector('.empty-state');
            if (visibleCount === 0 && productCount > 0) {
                if (!emptyState || emptyState.style.display === 'none') {
                    const grid = document.getElementById('productsGrid');
                    const emptyDiv = document.createElement('div');
                    emptyDiv.className = 'empty-state';
                    emptyDiv.innerHTML = `
                        <i class="fas fa-search"></i>
                        <h3>No Products Found</h3>
                        <p>No products match your search criteria. Try adjusting your search or filter.</p>
                        <button class="empty-btn" onclick="clearAllFilters()">
                            <i class="fas fa-times"></i>
                            Clear All Filters
                        </button>
                    `;
                    grid.appendChild(emptyDiv);	
                }
            } else if (emptyState && emptyState.parentNode === productsGrid && productCount > 0) {
                emptyState.remove();
            }
        }
        
        function clearAllFilters() {
            searchInput.value = '';
            categoryFilter.value = '';
            filterProducts();
        }
        
        
        searchInput.addEventListener('input', filterProducts);
        categoryFilter.addEventListener('change', filterProducts);
        clearFiltersBtn.addEventListener('click', clearAllFilters);
        
      
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                clearAllFilters();
            }
            if (e.key === 'f' && e.ctrlKey) {
                e.preventDefault();
                searchInput.focus();
                searchInput.select();
            }
        });
        
       
        document.querySelectorAll('.product-card').forEach(card => {
            card.addEventListener('dblclick', function() {
                const uid = this.dataset.uid;
                if (uid) {
                    window.location.href = 'distributingdetails.jsp?data=' + uid;
                }
            });
        });
        
       
        document.addEventListener('DOMContentLoaded', function() {
            const cards = document.querySelectorAll('.product-card');
            cards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
                card.classList.add('fade-in');
            });
        });
        
        
        window.addEventListener('load', function() {
            setTimeout(() => {
                if (loadingIndicator) {
                    loadingIndicator.style.display = 'none';
                }
            }, 500);
        });
        
       
        setInterval(() => {
            if (document.visibilityState === 'visible') {
                location.reload();
            }
        }, 300000); 
        
        
        document.querySelectorAll('.qr-container').forEach(container => {
            container.addEventListener('mouseenter', function() {
                this.style.animationPlayState = 'running';
            });
            container.addEventListener('mouseleave', function() {
                this.style.animationPlayState = 'paused';
            });
        });
        
       
        document.addEventListener('click', function(e) {
            if (e.target.closest('.distribute-btn')) {
                const card = e.target.closest('.product-card');
                if (card) {
                    const uid = card.dataset.uid;
                    if (uid) {
                        
                        return true;
                    }
                }
                e.preventDefault();
            }
        });
    </script>
</body>
</html>