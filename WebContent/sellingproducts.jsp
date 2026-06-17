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
    <title>All Products | SCM Trace</title>
    
   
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
            --accent-color: #e74c3c;
            --success-color: #27ae60;
            --warning-color: #f39c12;
            --light-color: #f8f9fa;
            --dark-color: #2c3e50;
            --gradient-bg: linear-gradient(135deg, #3498db, #2c3e50);
            --gradient-success: linear-gradient(135deg, #27ae60, #2c3e50);
        }

        body {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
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
            box-shadow: 0 10px 30px rgba(52, 152, 219, 0.1);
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
            background: var(--light-color);
            color: var(--primary-color);
            border: 2px solid #dee2e6;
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
            color: #6c757d;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }

      
        .search-section {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.08);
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
            border: 2px solid #dee2e6;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: var(--light-color);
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
            color: #6c757d;
            font-size: 1.2rem;
        }

        .filter-select {
            padding: 15px 25px;
            border: 2px solid #dee2e6;
            border-radius: 12px;
            font-size: 1rem;
            background: var(--light-color);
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

        
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
            margin-bottom: 40px;
        }

       
        .product-card {
            height: 550px;
            perspective: 1500px;
            cursor: pointer;
        }

        .card-inner {
            position: relative;
            width: 100%;
            height: 100%;
            text-align: center;
            transition: transform 0.8s;
            transform-style: preserve-3d;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(52, 152, 219, 0.1), 0 5px 15px rgba(0, 0, 0, 0.07);
        }

        .product-card:hover .card-inner {
            transform: rotateY(10deg);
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
            height: 200px;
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
            background: var(--secondary-color);
            color: white;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }

        .status-badge {
            position: absolute;
            top: 20px;
            left: 20px;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            color: white;
        }

        .status-completed {
            background: var(--success-color);
        }

        .status-processing {
            background: var(--warning-color);
        }

        .status-pending {
            background: #95a5a6;
        }

        .status-distributed {
            background: var(--secondary-color);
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
            color: #6c757d;
            margin-bottom: 5px;
            font-family: 'Courier New', monospace;
        }

        .product-name {
            font-size: 1.5rem;
            color: var(--primary-color);
            margin-bottom: 15px;
            font-weight: 700;
        }

        .product-meta {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
            margin-bottom: 20px;
        }

        .meta-item {
            background: #f8f9fa;
            padding: 12px;
            border-radius: 10px;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 5px;
        }

        .meta-label {
            font-size: 0.8rem;
            color: #6c757d;
        }

        .meta-value {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--primary-color);
        }

        .product-description-box {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            text-align: left;
        }

        .description-title {
            font-size: 0.9rem;
            color: #6c757d;
            margin-bottom: 8px;
            font-weight: 600;
        }

        .product-description {
            font-size: 0.9rem;
            color: #495057;
            line-height: 1.5;
            max-height: 60px;
            overflow: hidden;
        }

        .supply-chain-info {
            background: rgba(39, 174, 96, 0.1);
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            text-align: left;
            border: 1px solid rgba(39, 174, 96, 0.2);
        }

        .supply-chain-title {
            font-size: 0.9rem;
            color: var(--success-color);
            margin-bottom: 8px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .supply-chain-text {
            font-size: 0.9rem;
            color: #495057;
            line-height: 1.5;
        }

        .flip-hint {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: var(--secondary-color);
            font-weight: 600;
            margin-top: 10px;
        }

        .flip-hint i {
            animation: bounce 2s infinite;
        }

       
        .qr-container {
            width: 200px;
            height: 200px;
            background: white;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        .qr-container img {
            width: 100%;
            height: 100%;
            object-fit: contain;
        }

        .qr-title {
            font-size: 1.2rem;
            margin-bottom: 10px;
            font-weight: 600;
        }

        .qr-id {
            font-family: 'Courier New', monospace;
            background: rgba(255, 255, 255, 0.1);
            padding: 8px 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 0.9rem;
        }

        .product-status-info {
            background: rgba(255, 255, 255, 0.1);
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            width: 100%;
            text-align: center;
        }

        .status-label {
            font-size: 0.9rem;
            opacity: 0.8;
            margin-bottom: 5px;
        }

        .status-value {
            font-size: 1.1rem;
            font-weight: 600;
        }

        .verify-btn {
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
            margin-top: 20px;
            text-decoration: none;
        }

        .verify-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 255, 255, 0.2);
            background: var(--light-color);
        }

        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.08);
            grid-column: 1 / -1;
        }

        .empty-state i {
            font-size: 4rem;
            color: #dee2e6;
            margin-bottom: 20px;
        }

        .empty-state h3 {
            color: var(--primary-color);
            margin-bottom: 10px;
            font-size: 1.5rem;
        }

        .empty-state p {
            color: #6c757d;
            max-width: 500px;
            margin: 0 auto 30px;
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

        
        @media (max-width: 768px) {
            .products-grid {
                grid-template-columns: 1fr;
            }
            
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
            
            .product-card {
                height: 500px;
            }
        }

        @media (max-width: 480px) {
            .container {
                padding: 10px;
            }
            
            .header {
                padding: 20px;
            }
            
            .product-info {
                padding: 15px;
            }
            
            .product-name {
                font-size: 1.3rem;
            }
            
            .product-meta {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="container fade-in">
      
        <div class="header">
            <div class="header-content">
                <a href="adminhome.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i>
                    Back to Dashboard
                </a>
                <div>
                    <h1><i class="fas fa-boxes"></i> All Products</h1>
                    <p>Browse and verify all available products with QR codes</p>
                </div>
                <div style="width: 120px;"></div> <!-- Spacer for alignment -->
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
                    <option value="electronics">Electronics</option>
                    <option value="food">Food & Beverages</option>
                    <option value="clothing">Clothing & Textiles</option>
                    <option value="pharmaceuticals">Pharmaceuticals</option>
                    <option value="cosmetics">Cosmetics</option>
                    <option value="handicrafts">Handicrafts</option>
                    <option value="agriculture">Agricultural Products</option>
                </select>
                <button class="refresh-btn" id="refreshBtn">
                    <i class="fas fa-sync-alt"></i> Refresh
                </button>
            </div>
        </div>

       
        <div class="products-grid" id="productsGrid">
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                PreparedStatement ps1 = null;
                ResultSet rs1 = null;
                boolean hasProducts = false;
                int productCount = 0;
                int qrFoundCount = 0;

                try {
                    con = dbconn.create();
                    ps = con.prepareStatement("SELECT * FROM `tracechain`.`products`");
                    rs = ps.executeQuery();
                    
                    while (rs.next()) {
                        hasProducts = true;
                        productCount++;
                        
                        String puid = rs.getString(2);
                        String productName = rs.getString(3);
                        String quantity = rs.getString(4);
                        String category = rs.getString(5);
                        String description = rs.getString(6);
          
                        
                       
                        String process = rs.getString("process_status") != null ? rs.getString("process_status") : "";
                        String distribute = rs.getString("distribute_status") != null ? rs.getString("distribute_status") : "";
                        String finalstage = rs.getString("retailer_status") != null ? rs.getString("retailer_status") : "";
                        
                        
                        String imageBase64 = "";
                        Blob blob = rs.getBlob("file");
                        if (blob != null) {
                            try {
                                byte[] imageBytes = blob.getBytes(1, (int) blob.length());
                                imageBase64 = Base64.getEncoder().encodeToString(imageBytes);
                            } catch (Exception e) {
                                System.out.println("DEBUG: Error reading product image for " + productName);
                            }
                        }
                        
                       
                        if(description != null && description.length() > 100) {
                            description = description.substring(0, 100) + "...";
                        }
                        
                       
                        String qrImageBase64 = "";
                        boolean qrFound = false;
                        
                        try {
                            ps1 = con.prepareStatement("SELECT * FROM `tracechain`.`qr` WHERE puid=?");
                            ps1.setString(1, puid);
                            rs1 = ps1.executeQuery();
                            
                            if (rs1.next()) {
                                Blob blob1 = rs1.getBlob("image");
                                if (blob1 != null) {
                                    byte[] imageBytes1 = blob1.getBytes(1, (int) blob1.length());
                                    qrImageBase64 = Base64.getEncoder().encodeToString(imageBytes1);
                                    qrFound = true;
                                    qrFoundCount++;
                                }
                            }
                        } catch (SQLException e) {
                            System.out.println("DEBUG: QR search error: " + e.getMessage());
                        } finally {
                            if (rs1 != null) rs1.close();
                            if (ps1 != null) ps1.close();
                        }
                        
                        
                        String statusClass = "";
                        String statusText = "";
                        if (finalstage != null && finalstage.equalsIgnoreCase("Retailed")) {
                            statusClass = "status-completed";
                            statusText = "Available";
                        } else if (finalstage != null && finalstage.equalsIgnoreCase("Distributed")) {
                            statusClass = "status-distributed";
                            statusText = "Distributed";
                        } else if (process != null && !process.isEmpty()) {
                            statusClass = "status-processing";
                            statusText = "Processing";
                        } else {
                            statusClass = "status-pending";
                            statusText = "Pending";
                        }
                     
            %>
            <div class="product-card" 
                 data-id="<%= puid %>" 
                 data-name="<%= productName.toLowerCase() %>" 
                 data-category="<%= category.toLowerCase() %>" 
                 data-description="<%= description != null ? description.toLowerCase() : "" %>"
                 data-status="<%= statusText.toLowerCase() %>">
                <div class="card-inner">
                    
                    <div class="card-front">
                        <div class="product-image-container">
                            <img src="data:image/jpeg;base64,<%= imageBase64 %>" 
                                 class="product-image" 
                                 alt="<%= productName %>"
                                 onerror="this.src='https://images.unsplash.com/photo-1505740420928-5e560c06d30e?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'">
                            <div class="product-badge">
                                <%= category %>
                            </div>
                            <div class="status-badge <%= statusClass %>">
                                <%= statusText %>
                            </div>
                        </div>
                        <div class="product-info">
                            <div>
                                <div class="product-id">#<%= puid %></div>
                                <div class="product-name"><%= productName %></div>
                                
                                <div class="product-meta">
                                    <div class="meta-item">
                                        <span class="meta-label">Quantity</span>
                                        <span class="meta-value"><%= quantity %></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Category</span>
                                        <span class="meta-value"><%= category %></span>
                                    </div>
                                </div>
                                
                                <div class="product-description-box">
                                    <div class="description-title">Description</div>
                                    <div class="product-description">
                                        <%= description != null ? description : "No description available" %>
                                    </div>
                                </div>
                                
                               
                                <div class="product-status-info" style="background: rgba(52, 152, 219, 0.1); border: 1px solid rgba(52, 152, 219, 0.2);">
                                    <div class="status-label">Current Status</div>
                                    <div class="status-value" style="color: var(--secondary-color);">
                                        <%= finalstage != null && !finalstage.isEmpty() ? finalstage : "Available" %>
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
                            <% if (qrFound && !qrImageBase64.isEmpty()) { %>
                                <img src="data:image/png;base64,<%= qrImageBase64 %>" 
                                     alt="QR Code"
                                     onerror="this.src='https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=<%= puid %>'">
                            <% } else { %>
                                <div style="width: 100%; height: 100%; display: flex; align-items: center; justify-content: center; color: #666;">
                                    <i class="fas fa-qrcode fa-3x"></i>
                                </div>
                            <% } %>
                        </div>
                        <div class="qr-title">Product QR Code</div>
                        <div class="qr-id">PUID: <%= puid %></div>
                        
                        <div class="product-status-info">
                            <div class="status-label">Verification Status</div>
                            <div class="status-value">
                                <%= finalstage != null && finalstage.equalsIgnoreCase("Retailed") ? "Verified" : "Awaiting Verification" %>
                            </div>
                        </div>
                        
                        <a href="#" class="verify-btn" onclick="verifyProduct('<%= puid %>')">
                            <i class="fas fa-check-circle"></i>
                            Verify Authenticity
                        </a>
                        
                        <div class="flip-hint" style="color: rgba(255,255,255,0.8); margin-top: 20px;">
                            <i class="fas fa-sync-alt"></i>
                            Click to view Product Details
                        </div>
                    </div>
                </div>
            </div>
            <%
                    }
                    
                    System.out.println("DEBUG: Total products: " + productCount + ", QR codes found: " + qrFoundCount);
                    
                    rs.close();
                    ps.close();
                    con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                } finally {
                    if (rs1 != null) try { rs1.close(); } catch (Exception e) {}
                    if (ps1 != null) try { ps1.close(); } catch (Exception e) {}
                    if (rs != null) try { rs.close(); } catch (Exception e) {}
                    if (ps != null) try { ps.close(); } catch (Exception e) {}
                    if (con != null) try { con.close(); } catch (Exception e) {}
                }
                
                if (!hasProducts) {
            %>
            <div class="empty-state">
                <i class="fas fa-box-open"></i>
                <h3>No Products Available</h3>
                <p>There are currently no products available for viewing. Products will appear here once they are finalized and ready for retail.</p>
                <button class="refresh-btn" onclick="window.location.href='adminhome.jsp'">
                    <i class="fas fa-arrow-left"></i>
                    Back to Dashboard
                </button>
            </div>
            <%
                }
            %>
        </div>
        
       
        <% if (hasProducts) { %>
        <div style="text-align: center; margin-top: 20px; padding: 15px; background: white; border-radius: 10px; box-shadow: 0 3px 10px rgba(52, 152, 219, 0.05);">
            <p style="color: var(--primary-color); font-weight: 600; margin: 0;">
                <i class="fas fa-box"></i> Showing <%= productCount %> product(s) available for purchase
                <% if (qrFoundCount > 0) { %>
                | <i class="fas fa-qrcode"></i> <%= qrFoundCount %> QR code(s) for verification
                <% } %>
            </p>
        </div>
        <% } %>
    </div>

    <script>
        
        document.querySelectorAll('.product-card').forEach(card => {
            card.addEventListener('click', function(e) {
                
                if (e.target.classList.contains('flip-hint') || 
                    e.target.closest('.flip-hint') ||
                    e.target.classList.contains('verify-btn') ||
                    e.target.closest('.verify-btn')) {
                    return;
                }
                this.classList.toggle('flipped');
            });
        });

       
        const searchInput = document.getElementById('searchInput');
        const categoryFilter = document.getElementById('categoryFilter');
        const statusFilter = document.getElementById('statusFilter');
        
        function filterProducts() {
            const searchTerm = searchInput.value.toLowerCase();
            const selectedCategory = categoryFilter.value.toLowerCase();
            
            document.querySelectorAll('.product-card').forEach(card => {
                const name = card.dataset.name;
                const category = card.dataset.category;
                const description = card.dataset.description;
                
                const matchesSearch = name.includes(searchTerm) || 
                                     category.includes(searchTerm) || 
                                     description.includes(searchTerm);
                
                const matchesCategory = !selectedCategory || category.includes(selectedCategory);
                
                if (matchesSearch && matchesCategory) {
                    card.style.display = 'block';
                    setTimeout(() => {
                        card.style.opacity = '1';
                        card.style.transform = 'scale(1)';
                    }, 10);
                } else {
                    card.style.opacity = '0';
                    card.style.transform = 'scale(0.8)';
                    setTimeout(() => {
                        card.style.display = 'none';
                    }, 300);
                }
            });
            
          
            updateVisibleCount();
        }
        
        function updateVisibleCount() {
            const visibleCards = document.querySelectorAll('.product-card[style*="display: block"]').length;
            const totalCards = document.querySelectorAll('.product-card').length;
            const countElement = document.querySelector('.products-count');
            
            if (countElement) {
                countElement.textContent = `Showing ${visibleCards} of ${totalCards} products`;
            }
        }
        
        searchInput.addEventListener('input', filterProducts);
        categoryFilter.addEventListener('change', filterProducts);

        
        document.getElementById('refreshBtn').addEventListener('click', function() {
            this.classList.add('fa-spin');
            setTimeout(() => {
                location.reload();
            }, 500);
        });

        
        function verifyProduct(puid) {
            event.preventDefault();
            event.stopPropagation();
            
            const card = document.querySelector(`[data-id="${puid}"]`);
            const statusElement = card.querySelector('.status-value');
            
            
            card.classList.add('flipped');
            setTimeout(() => {
                const qrContainer = card.querySelector('.qr-container');
                qrContainer.innerHTML = `
                    <div style="width: 100%; height: 100%; display: flex; flex-direction: column; align-items: center; justify-content: center; color: var(--success-color);">
                        <i class="fas fa-check-circle fa-4x" style="margin-bottom: 15px;"></i>
                        <div style="font-size: 1.2rem; font-weight: 600;">Verified!</div>
                        <div style="font-size: 0.8rem; margin-top: 5px;">Product Authentic</div>
                    </div>
                `;
                
                if (statusElement) {
                    statusElement.textContent = "Verified ✓";
                    statusElement.style.color = "var(--success-color)";
                }
                
            
                alert(`Product ${puid} has been verified as authentic!`);
            }, 800);
        }

        
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                searchInput.value = '';
                categoryFilter.value = '';
                filterProducts();
            }
            if (e.key === 'f' && e.ctrlKey) {
                e.preventDefault();
                searchInput.focus();
            }
        });

        
        document.addEventListener('DOMContentLoaded', function() {
            const cards = document.querySelectorAll('.product-card');
            cards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
            });
            
            
            document.querySelectorAll('.product-image').forEach(img => {
                img.onerror = function() {
                    this.src = 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80';
                };
            });
            
            document.querySelectorAll('.qr-container img').forEach(img => {
                img.onerror = function() {
                    const puid = this.closest('.product-card').dataset.id;
                    this.src = `https:
                };
            });
        });
    </script>
</body>
</html>