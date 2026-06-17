<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="DBcon.dbconn" %>

<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Herb Collections - HerbTRACE</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary-green: #2d5a27;
            --secondary-green: #4a7c59;
            --light-green: #8a9b69;
            --accent-gold: #c8a951;
            --earth-brown: #8b7355;
            --leaf-light: #e8f5e9;
            --dark-green: #1a3c16;
            --success-green: #27ae60;
            --warning-orange: #f39c12;
            --light-bg: #f9fdf8;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--light-bg);
            color: #333;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
        }
        
        /* Navigation Bar */
        .navbar {
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            box-shadow: 0 5px 20px rgba(45, 90, 39, 0.15);
            padding: 15px 0;
            position: relative;
            overflow: hidden;
        }
        
        .navbar-brand {
            color: white !important;
            font-weight: 700;
            font-size: 24px;
            display: flex;
            align-items: center;
        }
        
        .brand-herb {
            color: #e8f5e9;
            font-weight: 700;
        }
        
        .brand-trace {
            color: #ffdd40;
            font-weight: 700;
        }
        
        .navbar-brand small {
            font-size: 12px;
            opacity: 0.9;
            margin-left: 10px;
            font-weight: 400;
        }
        
        .navbar-nav .nav-link {
            color: rgba(255, 255, 255, 0.95) !important;
            font-weight: 500;
            padding: 10px 20px !important;
            margin: 0 5px;
            border-radius: 30px;
            transition: all 0.3s;
        }
        
        .navbar-nav .nav-link:hover,
        .navbar-nav .nav-link.active {
            background: rgba(255, 255, 255, 0.15);
            color: white !important;
            transform: translateY(-2px);
        }
        
        /* Main Container */
        .main-container {
            padding: 30px 0;
            min-height: calc(100vh - 200px);
        }
        
        /* Page Header */
        .page-header {
            background: white;
            border-radius: 20px;
            padding: 40px;
            margin-bottom: 40px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            position: relative;
            overflow: hidden;
            animation: slideDown 0.5s ease-out;
        }
        
        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }
        
        .page-title {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .page-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--secondary-green), var(--primary-green));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 32px;
            position: relative;
            box-shadow: 0 10px 20px rgba(45, 90, 39, 0.2);
        }
        
        .page-icon::before {
            content: '';
            position: absolute;
            width: 90px;
            height: 90px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
        }
        
        .title-text h1 {
            font-size: 36px;
            font-weight: 700;
            color: var(--primary-green);
            margin-bottom: 8px;
        }
        
        .title-text p {
            color: var(--light-green);
            font-size: 16px;
            margin: 0;
        }
        
        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }
        
        .btn-back {
            background: var(--leaf-light);
            color: var(--primary-green);
            border: 2px solid var(--secondary-green);
            padding: 12px 30px;
            border-radius: 12px;
            font-weight: 500;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            transition: all 0.3s;
        }
        
        .btn-back:hover {
            background: var(--secondary-green);
            color: white;
            transform: translateX(-3px);
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.2);
        }
        
        .btn-back i {
            margin-right: 8px;
        }
        
        .btn-refresh {
            background: linear-gradient(135deg, var(--secondary-green), var(--primary-green));
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 12px;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
            transition: all 0.3s;
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.2);
        }
        
        .btn-refresh:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(45, 90, 39, 0.3);
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
        }
        
        /* Search Section */
        .search-section {
            background: white;
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            animation: fadeIn 0.6s ease-out 0.2s both;
        }
        
        .search-box {
            position: relative;
            max-width: 600px;
            margin: 0 auto;
        }
        
        .search-input {
            width: 100%;
            padding: 18px 60px 18px 30px;
            border: 2px solid #e9ecef;
            border-radius: 15px;
            font-size: 16px;
            transition: all 0.3s;
            background: white;
            color: #333;
            font-family: 'Poppins', sans-serif;
        }
        
        .search-input:focus {
            border-color: var(--secondary-green);
            box-shadow: 0 0 0 0.2rem rgba(74, 124, 89, 0.25);
            outline: none;
        }
        
        .search-icon {
            position: absolute;
            right: 25px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--secondary-green);
            font-size: 20px;
        }
        
        /* Products Table Container */
        .products-table-container {
            background: white;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            overflow-x: auto;
            animation: fadeIn 0.6s ease-out 0.4s both;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .table-responsive {
            overflow-x: auto;
        }
        
        .products-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            min-width: 1200px;
        }
        
        .products-table thead {
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
        }
        
        .products-table th {
            padding: 20px 15px;
            color: white;
            font-weight: 600;
            text-align: left;
            border: none;
            position: relative;
            font-size: 16px;
        }
        
        .products-table th:after {
            content: '';
            position: absolute;
            right: 0;
            top: 25%;
            height: 50%;
            width: 1px;
            background: rgba(255, 255, 255, 0.2);
        }
        
        .products-table th:last-child:after {
            display: none;
        }
        
        .products-table th i {
            margin-right: 10px;
        }
        
        .products-table tbody tr {
            transition: all 0.3s;
            border-bottom: 1px solid var(--leaf-light);
        }
        
        .products-table tbody tr:hover {
            background: rgba(74, 124, 89, 0.05);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.1);
        }
        
        .products-table td {
            padding: 20px 15px;
            color: #495057;
            border: none;
            vertical-align: middle;
            font-size: 15px;
        }
        
        .product-name {
            font-weight: 600;
            color: var(--primary-green);
            font-size: 16px;
        }
        
        .product-category {
            display: inline-block;
            padding: 8px 16px;
            background: var(--leaf-light);
            border-radius: 20px;
            font-size: 13px;
            font-weight: 500;
            color: var(--secondary-green);
        }
        
        .btn-action {
            background: linear-gradient(135deg, var(--secondary-green), var(--primary-green));
            color: white;
            border: none;
            padding: 10px 24px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 500;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s;
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.2);
        }
        
        .btn-action:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(45, 90, 39, 0.3);
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            color: white;
        }
        
        .map-link {
            color: var(--secondary-green);
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
            padding: 5px 10px;
            border-radius: 5px;
            border: 1px solid transparent;
            font-size: 13px;
        }
        
        .map-link:hover {
            color: var(--primary-green);
            background: var(--leaf-light);
            border-color: var(--secondary-green);
            text-decoration: underline;
        }
        
        /* No Products */
        .no-products {
            text-align: center;
            padding: 80px 20px;
            color: var(--light-green);
        }
        
        .no-products-icon {
            font-size: 80px;
            color: var(--leaf-light);
            margin-bottom: 25px;
        }
        
        .no-products h3 {
            color: var(--primary-green);
            margin-bottom: 15px;
            font-size: 28px;
        }
        
        .no-products p {
            margin-bottom: 30px;
            font-size: 16px;
            max-width: 500px;
            margin-left: auto;
            margin-right: auto;
        }
        
        /* Herb Image */
        .herb-image {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 12px;
            border: 2px solid var(--leaf-light);
            transition: transform 0.3s;
        }
        
        .herb-image:hover {
            transform: scale(1.05);
        }
        
        /* Footer */
        .footer {
            background: var(--dark-green);
            color: white;
            padding: 30px 0;
            margin-top: 60px;
        }
        
        .footer-content {
            text-align: center;
        }
        
        .footer-logo {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 15px;
        }
        
        .footer-herb {
            color: #e8f5e9;
        }
        
        .footer-trace {
            color: #ffdd40;
        }
        
        .footer-text {
            opacity: 0.9;
            font-size: 14px;
            margin-bottom: 20px;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }
        
        .footer-links {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }
        
        .footer-links a {
            color: rgba(255, 255, 255, 0.9);
            text-decoration: none;
            transition: all 0.3s;
        }
        
        .footer-links a:hover {
            color: var(--accent-gold);
            transform: translateY(-2px);
        }
        
        .copyright {
            opacity: 0.7;
            font-size: 12px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            padding-top: 20px;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .page-title {
                justify-content: center;
                flex-direction: column;
                text-align: center;
            }
            
            .page-icon {
                margin-bottom: 15px;
            }
            
            .action-buttons {
                justify-content: center;
                width: 100%;
            }
            
            .btn-back, .btn-refresh {
                width: 100%;
                justify-content: center;
            }
            
            .search-section {
                padding: 20px;
            }
            
            .search-input {
                padding: 15px 50px 15px 20px;
            }
            
            .products-table-container {
                padding: 20px;
            }
            
            .products-table {
                font-size: 14px;
                min-width: 1000px;
            }
            
            .products-table th, 
            .products-table td {
                padding: 15px 10px;
            }
            
            .btn-action {
                padding: 8px 16px;
                font-size: 13px;
            }
        }
        
        /* Stats Summary */
        .stats-summary {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        
        .stat-item {
            background: white;
            border-radius: 15px;
            padding: 20px;
            min-width: 180px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
        }
        
        .stat-number {
            font-size: 36px;
            font-weight: 700;
            color: var(--primary-green);
            margin-bottom: 5px;
        }
        
        .stat-label {
            font-size: 14px;
            color: var(--light-green);
            text-transform: uppercase;
            letter-spacing: 1px;
        }
    </style>
</head>
<body>
   
    <div class="main-container">
        <div class="container">
            <!-- Page Header -->
            <div class="page-header">
                <div class="header-content">
                    <div class="page-title">
                        <div class="page-icon">
                            <i class="fas fa-seedling"></i>
                        </div>
                        <div class="title-text">
                            <h1>My Herb Collections</h1>
                            <p>Track and manage all your sustainable herb collections in the supply chain</p>
                        </div>
                    </div>
                    
                    <div class="action-buttons">
                        <a href="farmerhome.jsp" class="btn-back">
                            <i class="fas fa-arrow-left"></i> Back to Home
                        </a>
                        <button class="btn-refresh" onclick="window.location.reload()">
                            <i class="fas fa-sync-alt"></i> Refresh
                        </button>
                    </div>
                </div>
            </div>
            
            <!-- Search Section (Single search box only) -->
            <div class="search-section">
                <div class="search-box">
                    <input type="text" 
                           id="searchInput" 
                           class="search-input" 
                           placeholder="Search herbs by name, category, or description..."
                           onkeyup="filterProducts()">
                    <div class="search-icon">
                        <i class="fas fa-search"></i>
                    </div>
                </div>
            </div>
            
            <!-- Products Table Container -->
            <div class="products-table-container">
                <%
                    int productCount = 0;
                    try {
                        HttpSession s = request.getSession();
                        String name = (String) s.getAttribute("name");
                        String email = (String) s.getAttribute("email");
                        
                        Connection con;
                        con = dbconn.create();
                        PreparedStatement ps = con.prepareStatement("SELECT * FROM `herbtrace`.`herbs` WHERE farmer_name='"+name+"' AND farmer_email='"+email+"' AND lab_status='' ");
                        ResultSet rs = ps.executeQuery();
                        
                        if(rs.isBeforeFirst()) {
                %>
                <div class="table-responsive">
                    <table class="products-table" id="productsTable">
                        <thead>
                            <tr>
                                <th><i class="fas fa-image"></i> Herb Image</th>
                                <th><i class="fas fa-hashtag"></i> Batch ID</th>
                                <th><i class="fas fa-fingerprint"></i> Herb ID</th>
                                <th><i class="fas fa-tag"></i> Herb Name</th>
                                <th><i class="fas fa-map-marker-alt"></i> Location</th>
                                <th><i class="fas fa-calendar"></i> Harvest Date</th>
                                <th><i class="fas fa-clock"></i> Harvest Time</th>
                                <th><i class="fas fa-weight"></i> Quantity</th>
                                <!-- <th><i class="fas fa-align-left"></i> Details</th> -->
                                <th><i class="fas fa-cogs"></i> Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                while (rs.next()) {
                                    productCount++;
                                    
                                    // Get all column values
                                    String batchid = rs.getString(2);
                                    String herbid = rs.getString(3);
                                    String hername = rs.getString(4);
                                    String latitude = rs.getString(5);
                                    String longitude = rs.getString(6);
                                    String harvestdate = rs.getString(7);
                                    String harvesttime = rs.getString(8);
                                    String quantity = rs.getString(9);
                                    String details = rs.getString(10);
                                    
                                    // Create Google Maps link
                                    String mapsLink = "";
                                    if (latitude != null && !latitude.isEmpty() && 
                                        longitude != null && !longitude.isEmpty()) {
                                        mapsLink = "https://www.google.com/maps?q=" + latitude + "," + longitude;
                                    }
                                    
                                    // Get image
                                    String imageBase64 = "";
                                    Blob blob = rs.getBlob("file");
                                    if (blob != null) {
                                        byte[] imageBytes = blob.getBytes(1, (int) blob.length());
                                        imageBase64 = Base64.getEncoder().encodeToString(imageBytes);
                                    }
                                    
                                    // Trim details if too long
                                    if(details != null && details.length() > 50) {
                                        details = details.substring(0, 50) + "...";
                                    }
                            %>
                            <tr class="product-row">
                                <td>
                                    <% if (!imageBase64.isEmpty()) { %>
                                        <img src="data:image/jpeg;base64,<%= imageBase64 %>"
                                             alt="Herb Image"
                                             class="herb-image">
                                    <% } else { %>
                                        <div class="no-image-icon" style="width:80px;height:80px;background:var(--leaf-light);border-radius:12px;display:flex;align-items:center;justify-content:center;">
                                            <i class="fas fa-leaf" style="color:var(--secondary-green);font-size:24px;"></i>
                                        </div>
                                    <% } %>
                                </td>
                                <td>
                                    <div class="product-name"><%= batchid %></div>
                                </td>
                                <td><%= herbid %></td>
                                <td><span class="product-category"><%= hername %></span></td>
                                <td>
                                    <% if (latitude != null && !latitude.isEmpty() && 
                                          longitude != null && !longitude.isEmpty()) { %>
                                        <%= latitude %>, <%= longitude %>
                                        <% if (!mapsLink.isEmpty()) { %>
                                            <br>
                                            <a href="<%= mapsLink %>" target="_blank" class="map-link">
                                                <i class="fas fa-external-link-alt me-1"></i> View Map
                                            </a>
                                        <% } %>
                                    <% } else { %>
                                        <span style="color: var(--light-green);">Not Available</span>
                                    <% } %>
                                </td>
                                <td><%= harvestdate != null ? harvestdate : "N/A" %></td>
                                <td><%= harvesttime != null ? harvesttime : "N/A" %></td>
                                <td><strong><%= quantity %></strong></td>
                              <%--   <td><%= details != null ? details : "No details" %></td> --%>
                                <td>
                                    <a href="processordet.jsp?PUID=<%= herbid %>" class="btn-action">
                                        <i class="fas fa-eye"></i> View Labs
                                    </a>    
                                </td>
                            </tr>
                            <%
                                }
                                rs.close();
                                ps.close();
                                con.close();
                            %>
                        </tbody>
                    </table>
                </div>
                
                <% if(productCount > 0) { %>
                <div class="mt-4 text-end text-muted">
                    <small>Showing <span id="visibleCount"><%= productCount %></span> of <%= productCount %> herb collections</small>
                </div>
                <% } %>
                
                <%
                        } else {
                %>
                <div class="no-products">
                    <div class="no-products-icon">
                        <i class="fas fa-seedling"></i>
                    </div>
                    <h3>No Herb Collections Found</h3>
                    <p>You haven't registered any herb collections yet. Start by adding your first sustainable herb collection.</p>
                    <a href="addherb.jsp" class="btn-action" style="font-size: 16px; padding: 12px 30px;">
                        <i class="fas fa-plus-circle"></i> Add New Herb Collection
                    </a>
                </div>
                <%
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                %>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-logo">
                    <span class="footer-herb">Herb</span><span class="footer-trace">TRACE</span>
                </div>
                <p class="footer-text">Ayurvedic Herb Supply Chain System - Farmer Portal. Track, manage, and authenticate your sustainable herb collections with complete transparency from farm to formulation.</p>
                
               
                <div class="copyright">
                    HerbTRACE Farmer Portal | Designed for sustainable Ayurvedic herb traceability
                </div>
            </div>
        </div>
    </footer>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        
        function filterProducts() {
            const searchInput = document.getElementById('searchInput').value.toLowerCase();
            const rows = document.querySelectorAll('#productsTable tbody tr');
            let visibleCount = 0;
            
            rows.forEach(row => {
                const batchId = row.cells[1].textContent.toLowerCase();
                const herbId = row.cells[2].textContent.toLowerCase();
                const herbName = row.cells[3].textContent.toLowerCase();
                const location = row.cells[4].textContent.toLowerCase();
                const harvestDate = row.cells[5].textContent.toLowerCase();
                const quantity = row.cells[7].textContent.toLowerCase();
                const details = row.cells[8].textContent.toLowerCase();
                
                let matchesSearch = true;
                
                // Filter by search input
                if (searchInput) {
                    matchesSearch = batchId.includes(searchInput) || 
                                   herbId.includes(searchInput) ||
                                   herbName.includes(searchInput) ||
                                   location.includes(searchInput) ||
                                   harvestDate.includes(searchInput) ||
                                   quantity.includes(searchInput) ||
                                   details.includes(searchInput);
                }
                
                // Show/hide rows based on search
                if (matchesSearch) {
                    row.style.display = '';
                    visibleCount++;
                } else {
                    row.style.display = 'none';
                }
            });
            
            // Update visible count
            const visibleCountElement = document.getElementById('visibleCount');
            if (visibleCountElement) {
                visibleCountElement.textContent = visibleCount;
            }
            
            // Show no results message if needed
            const tableBody = document.querySelector('#productsTable tbody');
            if (visibleCount === 0 && rows.length > 0) {
                if (!document.getElementById('noResultsRow')) {
                    const noResultsRow = document.createElement('tr');
                    noResultsRow.id = 'noResultsRow';
                    noResultsRow.innerHTML = `
                        <td colspan="10" style="text-align: center; padding: 40px; color: var(--light-green);">
                            <i class="fas fa-search" style="font-size: 40px; margin-bottom: 15px; opacity: 0.5;"></i>
                            <h4 style="color: var(--primary-green);">No herbs found</h4>
                            <p>Try adjusting your search criteria</p>
                        </td>
                    `;
                    tableBody.appendChild(noResultsRow);
                }
            } else {
                const noResultsRow = document.getElementById('noResultsRow');
                if (noResultsRow) {
                    noResultsRow.remove();
                }
            }
        }
        
        // Table sorting functionality
        document.addEventListener('DOMContentLoaded', function() {
            const tableHeaders = document.querySelectorAll('#productsTable th');
            tableHeaders.forEach((header, index) => {
                if (index < 9) { // Exclude action column from sorting
                    header.style.cursor = 'pointer';
                    header.addEventListener('click', function() {
                        sortTable(index);
                    });
                }
            });
            
            // Add sort icons to sortable headers
            tableHeaders.forEach((header, index) => {
                if (index < 9) {
                    const sortIcon = document.createElement('i');
                    sortIcon.className = 'fas fa-sort float-end';
                    sortIcon.style.marginLeft = '5px';
                    header.appendChild(sortIcon);
                }
            });
        });
        
        // Sort table function
        function sortTable(column) {
            const table = document.getElementById('productsTable');
            const tbody = table.querySelector('tbody');
            const rows = Array.from(tbody.querySelectorAll('tr'));
            const headers = table.querySelectorAll('th');
            const currentHeader = headers[column];
            const isAscending = !currentHeader.classList.contains('asc');
            
            // Remove existing sort classes
            headers.forEach(header => {
                header.classList.remove('asc', 'desc');
            });
            
            // Add sort class to current header
            currentHeader.classList.add(isAscending ? 'asc' : 'desc');
            
            // Update sort icon
            const sortIcon = currentHeader.querySelector('.fa-sort');
            if (sortIcon) {
                sortIcon.className = isAscending ? 'fas fa-sort-up float-end' : 'fas fa-sort-down float-end';
            }
            
            // Sort rows
            rows.sort((a, b) => {
                const aValue = a.cells[column].textContent.trim();
                const bValue = b.cells[column].textContent.trim();
                
                // Special handling for quantity column (column index 7)
                if (column === 7) {
                    const aNum = parseFloat(aValue);
                    const bNum = parseFloat(bValue);
                    if (!isNaN(aNum) && !isNaN(bNum)) {
                        return isAscending ? aNum - bNum : bNum - aNum;
                    }
                }
                
                // Special handling for date column (column index 5)
                if (column === 5) {
                    const aDate = new Date(aValue);
                    const bDate = new Date(bValue);
                    if (!isNaN(aDate) && !isNaN(bDate)) {
                        return isAscending ? aDate - bDate : bDate - aDate;
                    }
                }
                
                // Default string comparison
                return isAscending ? 
                    aValue.localeCompare(bValue) : 
                    bValue.localeCompare(aValue);
            });
            
            // Re-append rows in sorted order
            rows.forEach(row => tbody.appendChild(row));
        }
    </script>
</body>
</html>