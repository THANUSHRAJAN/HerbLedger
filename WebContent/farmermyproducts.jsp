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
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Herbs - HerbTRACE</title>
    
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
            background: linear-gradient(135deg, var(--warning-orange), #e67e22);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 32px;
            position: relative;
            box-shadow: 0 10px 20px rgba(243, 156, 18, 0.2);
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
            border: 2px solid var(--warning-orange);
            padding: 12px 30px;
            border-radius: 12px;
            font-weight: 500;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            transition: all 0.3s;
        }
        
        .btn-back:hover {
            background: var(--warning-orange);
            color: white;
            transform: translateX(-3px);
            box-shadow: 0 5px 15px rgba(243, 156, 18, 0.2);
        }
        
        .btn-back i {
            margin-right: 8px;
        }
        
        /* Stats Section */
        .stats-section {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(45, 90, 39, 0.08);
            display: flex;
            align-items: center;
            gap: 20px;
            transition: transform 0.3s;
            border: 2px solid var(--leaf-light);
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(45, 90, 39, 0.12);
        }
        
        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            color: white;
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
            max-width: 800px;
            margin: 0 auto;
        }
        
        .search-input {
            width: 100%;
            padding: 18px 60px 18px 30px;
            border: 2px solid var(--leaf-light);
            border-radius: 15px;
            font-size: 16px;
            transition: all 0.3s;
            background: white;
            color: #333;
            font-family: 'Poppins', sans-serif;
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.05);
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
        
        /* Products Container */
        .products-container {
            background: white;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            animation: fadeIn 0.6s ease-out 0.4s both;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(380px, 1fr));
            gap: 30px;
        }
        
        /* Herb Card */
        .herb-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            transition: all 0.3s;
            border: 2px solid var(--leaf-light);
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.08);
            position: relative;
        }
        
        .herb-card:hover {
            transform: translateY(-10px);
            border-color: var(--secondary-green);
            box-shadow: 0 15px 35px rgba(45, 90, 39, 0.15);
        }
        
        .herb-image-container {
            height: 220px;
            overflow: hidden;
            position: relative;
            background: linear-gradient(135deg, var(--leaf-light), white);
        }
        
        .herb-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }
        
        .herb-card:hover .herb-image {
            transform: scale(1.05);
        }
        
        .herb-status {
            position: absolute;
            top: 15px;
            right: 15px;
            background: linear-gradient(135deg, var(--warning-orange), #e67e22);
            color: white;
            padding: 8px 20px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 0.5px;
            box-shadow: 0 3px 10px rgba(243, 156, 18, 0.3);
        }
        
        .herb-info {
            padding: 25px;
        }
        
        .herb-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 20px;
        }
        
        .herb-name {
            font-size: 22px;
            font-weight: 600;
            color: var(--primary-green);
            margin: 0;
            line-height: 1.3;
        }
        
        .herb-category {
            display: inline-block;
            padding: 8px 16px;
            background: var(--leaf-light);
            border-radius: 20px;
            font-size: 13px;
            font-weight: 500;
            color: var(--secondary-green);
            margin-top: 8px;
        }
        
        .herb-details {
            margin: 20px 0;
        }
        
        .detail-item {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
            color: #666;
            font-size: 15px;
        }
        
        .detail-item i {
            width: 25px;
            color: var(--secondary-green);
            margin-right: 12px;
            font-size: 16px;
        }
        
        .detail-item span strong {
            color: var(--primary-green);
            margin-right: 5px;
        }
        
        .map-link {
            color: var(--secondary-green);
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
            padding: 5px 10px;
            border-radius: 5px;
            border: 1px solid transparent;
        }
        
        .map-link:hover {
            color: var(--primary-green);
            background: var(--leaf-light);
            border-color: var(--secondary-green);
            text-decoration: underline;
        }
        
        .herb-description {
            background: var(--leaf-light);
            padding: 18px;
            border-radius: 12px;
            margin: 20px 0;
            font-size: 14px;
            line-height: 1.6;
            color: var(--dark-green);
            border-left: 4px solid var(--secondary-green);
        }
        
        /* QR Container */
        .qr-container {
            margin-top: 25px;
            padding: 20px;
            background: white;
            border-radius: 12px;
            border: 2px solid var(--leaf-light);
            text-align: center;
        }
        
        .qr-title {
            font-size: 15px;
            font-weight: 600;
            color: var(--primary-green);
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        
        .qr-image {
            max-width: 150px;
            max-height: 150px;
            margin: 0 auto;
            border-radius: 10px;
            border: 2px solid var(--leaf-light);
            object-fit: contain;
            padding: 10px;
            background: white;
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.1);
        }
        
        .qr-placeholder {
            width: 150px;
            height: 150px;
            background: var(--leaf-light);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto;
            color: var(--light-green);
            border: 2px dashed var(--secondary-green);
            flex-direction: column;
        }
        
        .qr-placeholder i {
            font-size: 40px;
            margin-bottom: 10px;
            opacity: 0.5;
        }
        
        /* No Products */
        .no-herbs {
            text-align: center;
            padding: 80px 20px;
            color: var(--light-green);
        }
        
        .no-herbs-icon {
            font-size: 80px;
            color: var(--leaf-light);
            margin-bottom: 25px;
        }
        
        .no-herbs h3 {
            color: var(--primary-green);
            margin-bottom: 15px;
            font-size: 28px;
        }
        
        .no-herbs p {
            margin-bottom: 30px;
            font-size: 16px;
            max-width: 500px;
            margin-left: auto;
            margin-right: auto;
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
            
            .btn-back {
                width: 100%;
                justify-content: center;
            }
            
            .search-section {
                padding: 20px;
            }
            
            .search-input {
                padding: 15px 50px 15px 20px;
            }
            
            .products-container {
                padding: 20px;
            }
            
            .products-grid {
                grid-template-columns: 1fr;
            }
            
            .herb-card {
                max-width: 100%;
            }
            
            .herb-image-container {
                height: 180px;
            }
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
                            <i class="fas fa-leaf"></i>
                        </div>
                        <div class="title-text">
                            <h1>My Herbs Collection</h1>
                            <p>View all your registered herbs with complete details</p>
                        </div>
                    </div>
                    
                    <div class="action-buttons">
                        <a href="farmerhome.jsp" class="btn-back">
                            <i class="fas fa-arrow-left"></i> Back to Home
                        </a>
                    </div>
                </div>
            </div>
            
            <!-- Search Section -->
            <div class="search-section">
                <div class="search-box">
                    <input type="text" 
                           id="searchInput" 
                           class="search-input" 
                           placeholder="Search herbs by name, category, description, or UID..."
                           onkeyup="filterHerbs()">
                    <div class="search-icon">
                        <i class="fas fa-search"></i>
                    </div>
                </div>
            </div>
            
            <!-- Products Container -->
            <div class="products-container">
                <%
                    int herbCount = 0;
                    int qrFoundCount = 0;
                    try {
                        HttpSession s = request.getSession();
                        String name = (String) s.getAttribute("name");
                        String email = (String) s.getAttribute("email");
                        
                        Connection con = dbconn.create();
                        // Modified query to get all herb details
                        PreparedStatement ps = con.prepareStatement(
                            "SELECT * FROM `herbtrace`.`herbs` WHERE farmer_name = ? AND farmer_email = ?"
                        );
                        ps.setString(1, name);
                        ps.setString(2, email);
                        
                        ResultSet rs = ps.executeQuery();
                        
                        if(rs.isBeforeFirst()) {
                %>
                <div class="products-grid" id="herbsGrid">
                    <%
                        while (rs.next()) {
                            herbCount++;
                            
                            // Get all herb details from database
                            String batch_id = rs.getString("batch_id");
                            String uniqueId = rs.getString("uniqueId");
                            String herb_name = rs.getString("herb_name");
                            String latitude = rs.getString("latitude");
                            String longitude = rs.getString("longitude");
                            String harvest_date = rs.getString("harvest_date");
                            String harvest_time = rs.getString("harvest_time");
                            String harvest_quantity = rs.getString("harvest_quantity");
                            String harvest_details = rs.getString("harvest_details");
                           
                            String mapsLink = "";
                            if (latitude != null && !latitude.isEmpty() && 
                                longitude != null && !longitude.isEmpty()) {
                                mapsLink = "https://www.google.com/maps?q=" + latitude + "," + longitude;
                            }
                            
                            
                            String imageBase64 = "";
                            Blob blob = rs.getBlob("file");
                            if (blob != null) {
                                try {
                                    byte[] imageBytes = blob.getBytes(1, (int) blob.length());
                                    imageBase64 = Base64.getEncoder().encodeToString(imageBytes);
                                } catch (Exception e) {
                                    
                                    imageBase64 = "";
                                }
                            }
                            
                           
                            String qrImageBase64 = "";
                            boolean qrFound = false;
                            try {
                                PreparedStatement ps1 = con.prepareStatement("SELECT * FROM `herbtrace`.`qr` WHERE puid=?");
                                ps1.setString(1, uniqueId);
                                ResultSet rs1 = ps1.executeQuery();
                                
                                if (rs1.next()) {
                                    String[] possibleColumns = {"image", "qr_image", "qrcode", "qr_code", "data"};
                                    for (String column : possibleColumns) {
                                        try {
                                            Blob blob1 = rs1.getBlob(column);
                                            if (blob1 != null) {
                                                byte[] imageBytes1 = blob1.getBytes(1, (int) blob1.length());
                                                qrImageBase64 = Base64.getEncoder().encodeToString(imageBytes1);
                                                qrFound = true;
                                                qrFoundCount++;
                                                break;
                                            }
                                        } catch (Exception e) {
                                            // Skip column
                                        }
                                    }
                                    
                                    // Try string column
                                    if (!qrFound) {
                                        try {
                                            String qrText = rs1.getString("qr_data");
                                            if (qrText != null && qrText.startsWith("data:image")) {
                                                qrImageBase64 = qrText.substring(qrText.indexOf(",") + 1);
                                                qrFound = true;
                                                qrFoundCount++;
                                            }
                                        } catch (Exception e) {
                                            // Skip
                                        }
                                    }
                                }
                                rs1.close();
                                ps1.close();
                            } catch (SQLException e) {
                                // QR not found, continue without it
                            }
                    %>
                    <div class="herb-card fade-in-herb herb-item" 
                         data-name="<%= herb_name != null ? herb_name.toLowerCase() : "" %>" 
                       
                         data-puid="<%= uniqueId != null ? uniqueId.toLowerCase() : "" %>">
                        <div class="herb-image-container">
                            <% if (!imageBase64.isEmpty()) { %>
                                <img src="data:image/jpeg;base64,<%= imageBase64 %>"
                                     class="herb-image"
                                     alt="<%= herb_name %>"
                                     onerror="handleImageError(this)">
                            <% } else { %>
                                <div style="height: 100%; display: flex; align-items: center; justify-content: center; background: var(--leaf-light);">
                                    <i class="fas fa-leaf" style="font-size: 60px; color: var(--secondary-green);"></i>
                                </div>
                            <% } %>
                            
                            <div class="herb-status">
                                <i class="fas fa-seedling me-1"></i> Registered
                            </div>
                        </div>
                        
                        <div class="herb-info">
                            
                            
                            <div class="herb-details">
                                <div class="detail-item">
                                    <i class="fas fa-hashtag"></i>
                                    <span><strong>Batch ID:</strong> <%= batch_id %></span>
                                </div>
                                <div class="detail-item">
                                    <i class="fas fa-fingerprint"></i>
                                    <span><strong>Herb UID:</strong> <%= uniqueId %></span>
                                </div>
                                <div class="detail-item">
                                    <i class="fas fa-weight"></i>
                                    <span><strong>Quantity:</strong> <%= harvest_quantity %></span>
                                </div>
                                <div class="detail-item">
                                    <i class="fas fa-calendar"></i>
                                    <span><strong>Harvest Date:</strong> <%= harvest_date %></span>
                                </div>
                                <div class="detail-item">
                                    <i class="fas fa-clock"></i>
                                    <span><strong>Harvest Time:</strong> <%= harvest_time %></span>
                                </div>
                                <% if (latitude != null && !latitude.isEmpty() && longitude != null && !longitude.isEmpty()) { %>
                                    <div class="detail-item">
                                        <i class="fas fa-map-marker-alt"></i>
                                        <span><strong>Location:</strong> 
                                            <%= latitude %>, <%= longitude %>
                                            <% if (!mapsLink.isEmpty()) { %>
                                                <a href="<%= mapsLink %>" target="_blank" class="map-link">
                                                    <i class="fas fa-external-link-alt ms-1"></i> View on Map
                                                </a>
                                            <% } %>
                                        </span>
                                    </div>
                                <% } %>
                            </div>
                            
                            
                            <% if (harvest_details != null && !harvest_details.isEmpty()) { %>
                                <div class="herb-description">
                                    <strong><i class="fas fa-info-circle me-2"></i>Harvest Details:</strong><br>
                                    <%= harvest_details %>
                                </div>
                            <% } %>
                            
                            <!-- QR Container -->
                            <div class="qr-container">
                                <div class="qr-title">
                                    <i class="fas fa-qrcode"></i> Herb QR Code
                                </div>
                                <% if (qrFound && !qrImageBase64.isEmpty()) { %>
                                    <img src="data:image/png;base64,<%= qrImageBase64 %>" 
                                         class="qr-image" 
                                         alt="QR Code for <%= herb_name %>"
                                         onerror="handleQRError(this, '<%= herbCount %>')">
                                <% } else { %>
                                    <div class="qr-placeholder" id="qrPlaceholder<%= herbCount %>">
                                        <i class="fas fa-qrcode"></i>
                                        <small>QR Code Not Available</small>
                                    </div>
                                <% } %>
                            </div>
                        </div>
                    </div>
                    <%
                        }
                        
                        rs.close();
                        ps.close();
                        con.close();
                    %>
                </div>
                
                <% if (herbCount > 0) { %>
                <div class="mt-4 text-center text-muted">
                    <small id="visibleCount">Showing <%= herbCount %> herb(s)</small>
                </div>
                <% } else { %>
                <div class="no-herbs">
                    <div class="no-herbs-icon">
                        <i class="fas fa-seedling"></i>
                    </div>
                    <h3>No Herbs Found</h3>
                    <p>You haven't registered any herbs yet. Start by adding your first sustainable herb collection.</p>
                    <a href="addherb.jsp" class="btn-back" style="font-size: 16px; padding: 12px 30px;">
                        <i class="fas fa-plus-circle me-2"></i> Add New Herb
                    </a>
                </div>
                <% } %>
                <%
                        } else {
                %>
                <div class="no-herbs">
                    <div class="no-herbs-icon">
                        <i class="fas fa-seedling"></i>
                    </div>
                    <h3>No Herbs Found</h3>
                    <p>You haven't registered any herbs yet. Start by adding your first sustainable herb collection.</p>
                    <a href="addherb.jsp" class="btn-back" style="font-size: 16px; padding: 12px 30px;">
                        <i class="fas fa-plus-circle me-2"></i> Add New Herb
                    </a>
                </div>
                <%
                        }
                    } catch (SQLException e) {
                %>
                <div class="no-herbs">
                    <div class="no-herbs-icon">
                        <i class="fas fa-exclamation-triangle"></i>
                    </div>
                    <h3>Database Error</h3>
                    <p>There was an error retrieving your herbs. Please try again later.</p>
                    <button class="btn-back" onclick="window.location.reload()" style="font-size: 16px; padding: 12px 30px;">
                        <i class="fas fa-redo me-2"></i> Retry
                    </button>
                </div>
                <%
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
        // Handle QR image errors
        function handleQRError(imgElement, herbCount) {
            console.log('QR image failed to load for herb ' + herbCount);
            imgElement.style.display = 'none';
            
            const card = imgElement.closest('.herb-card');
            let placeholder = card.querySelector('.qr-placeholder');
            
            if (!placeholder) {
                placeholder = document.createElement('div');
                placeholder.className = 'qr-placeholder';
                placeholder.id = 'qrPlaceholder' + herbCount;
                placeholder.innerHTML = `
                    <i class="fas fa-qrcode"></i>
                    <small>QR Code Load Error</small>
                `;
                imgElement.parentNode.appendChild(placeholder);
            }
            placeholder.style.display = 'flex';
        }
        
        // Handle herb image errors
        function handleImageError(imgElement) {
            imgElement.style.display = 'none';
            const container = imgElement.parentElement;
            const placeholder = document.createElement('div');
            placeholder.style.cssText = 'height: 100%; display: flex; align-items: center; justify-content: center; background: #e8f5e9;';
            placeholder.innerHTML = '<i class="fas fa-leaf" style="font-size: 60px; color: #4a7c59;"></i>';
            container.appendChild(placeholder);
        }
        
        // Filter herbs function
        function filterHerbs() {
            const searchInput = document.getElementById('searchInput').value.toLowerCase();
            const herbCards = document.querySelectorAll('.herb-item');
            let visibleCount = 0;
            
            herbCards.forEach(card => {
                const herbName = card.getAttribute('data-name') || '';
                const herbCategory = card.getAttribute('data-category') || '';
                const herbDescription = card.getAttribute('data-description') || '';
                const herbPuid = card.getAttribute('data-puid') || '';
                
                let matchesSearch = true;
                
                // Filter by search input across all fields
                if (searchInput) {
                    matchesSearch = herbName.includes(searchInput) || 
                                   herbCategory.includes(searchInput) ||
                                   herbDescription.includes(searchInput) ||
                                   herbPuid.includes(searchInput);
                }
                
                // Show/hide cards based on search
                if (matchesSearch) {
                    card.style.display = 'block';
                    visibleCount++;
                    
                    // Add animation
                    card.style.animation = 'fadeIn 0.5s ease-out';
                } else {
                    card.style.display = 'none';
                }
            });
            
            // Update visible count
            const visibleCountElement = document.getElementById('visibleCount');
            if (visibleCountElement) {
                if (visibleCount === 0 && herbCards.length > 0) {
                    visibleCountElement.innerHTML = '<i class="fas fa-search me-1"></i> No herbs match your search';
                    visibleCountElement.style.color = 'var(--warning-orange)';
                } else {
                    visibleCountElement.textContent = `Showing ${visibleCount} herb(s)`;
                    visibleCountElement.style.color = 'var(--light-green)';
                }
            }
            
            // Show no results message if needed
            if (visibleCount === 0 && herbCards.length > 0) {
                const gridContainer = document.getElementById('herbsGrid');
                if (!document.getElementById('noResultsMessage')) {
                    const noResultsDiv = document.createElement('div');
                    noResultsDiv.id = 'noResultsMessage';
                    noResultsDiv.className = 'no-herbs';
                    noResultsDiv.innerHTML = `
                        <div class="no-herbs-icon">
                            <i class="fas fa-search"></i>
                        </div>
                        <h3>No Matching Herbs</h3>
                        <p>Try adjusting your search criteria</p>
                        <button class="btn-back" onclick="clearSearch()" style="font-size: 16px; padding: 12px 30px;">
                            <i class="fas fa-times me-2"></i> Clear Search
                        </button>
                    `;
                    gridContainer.appendChild(noResultsDiv);
                }
            } else {
                const noResultsMessage = document.getElementById('noResultsMessage');
                if (noResultsMessage) {
                    noResultsMessage.remove();
                }
            }
        }
        
        // Clear search function
        function clearSearch() {
            document.getElementById('searchInput').value = '';
            filterHerbs();
        }
        
        // Initialize on page load
        document.addEventListener('DOMContentLoaded', function() {
            // Add staggered animation to herb cards
            const herbCards = document.querySelectorAll('.herb-item');
            herbCards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
            });
            
            // Handle image errors
            document.querySelectorAll('.herb-image').forEach(img => {
                img.onerror = function() {
                    handleImageError(this);
                };
            });
        });
    </script>
</body>
</html>