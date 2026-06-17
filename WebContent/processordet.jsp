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
    <title>Select Processor - HerbTRACE</title>
    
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
        
        /* Processors Container */
        .processors-container {
            background: white;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            animation: fadeIn 0.6s ease-out 0.4s both;
        }
        
        .processors-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
        }
        
        /* Processor Card */
        .processor-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            transition: all 0.3s;
            border: 2px solid transparent;
            box-shadow: 0 5px 20px rgba(45, 90, 39, 0.08);
        }
        
        .processor-card:hover {
            transform: translateY(-8px);
            border-color: var(--secondary-green);
            box-shadow: 0 15px 35px rgba(45, 90, 39, 0.15);
        }
        
        .card-header {
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            padding: 30px;
            color: white;
            text-align: center;
            position: relative;
        }
        
        .processor-icon {
            width: 90px;
            height: 90px;
            background: rgba(255, 255, 255, 0.15);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 36px;
            border: 3px solid rgba(255, 255, 255, 0.3);
        }
        
        .processor-name {
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 8px;
        }
        
        .processor-category {
            font-size: 15px;
            opacity: 0.9;
            margin: 0;
            color: rgba(255, 255, 255, 0.9);
        }
        
        .card-body {
            padding: 30px;
        }
        
        .contact-info {
            margin-bottom: 25px;
        }
        
        .contact-item {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
            color: #555;
            font-size: 15px;
        }
        
        .contact-item i {
            width: 24px;
            color: var(--secondary-green);
            margin-right: 12px;
            font-size: 18px;
        }
        
        .location-info {
            background: var(--leaf-light);
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            border-left: 4px solid var(--accent-gold);
        }
        
        .location-header {
            display: flex;
            align-items: center;
            margin-bottom: 12px;
        }
        
        .location-header i {
            color: var(--accent-gold);
            margin-right: 12px;
            font-size: 20px;
        }
        
        .location-header h5 {
            font-size: 17px;
            font-weight: 600;
            color: var(--primary-green);
            margin: 0;
        }
        
        .location-text {
            font-size: 15px;
            color: var(--light-green);
            line-height: 1.6;
        }
        
        /* Forward Button */
        .forward-btn {
            display: block;
            width: 100%;
            background: linear-gradient(135deg, var(--secondary-green), var(--primary-green));
            color: white;
            border: none;
            padding: 16px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 16px;
            transition: all 0.3s;
            text-decoration: none;
            text-align: center;
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.2);
        }
        
        .forward-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(45, 90, 39, 0.3);
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            color: white;
        }
        
        .forward-btn i {
            margin-right: 10px;
        }
        
        /* Verified Badge */
        .verified-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 6px;
            backdrop-filter: blur(5px);
        }
        
        /* No Processors */
        .no-processors {
            text-align: center;
            padding: 80px 20px;
            color: var(--light-green);
        }
        
        .no-processors-icon {
            font-size: 80px;
            color: var(--leaf-light);
            margin-bottom: 25px;
        }
        
        .no-processors h3 {
            color: var(--primary-green);
            margin-bottom: 15px;
            font-size: 28px;
        }
        
        .no-processors p {
            margin-bottom: 30px;
            font-size: 16px;
            max-width: 500px;
            margin-left: auto;
            margin-right: auto;
        }
        
        /* Product Info Banner */
        .product-info-banner {
            background: linear-gradient(135deg, var(--secondary-green), var(--primary-green));
            color: white;
            border-radius: 20px;
            padding: 25px 40px;
            margin-bottom: 40px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 20px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.15);
            border: 2px solid var(--leaf-light);
        }
        
        .product-info-content {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .product-info-icon {
            width: 60px;
            height: 60px;
            background: rgba(255, 255, 255, 0.15);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            border: 2px solid rgba(255, 255, 255, 0.3);
        }
        
        .product-info-text h4 {
            font-size: 20px;
            font-weight: 600;
            margin: 0 0 5px 0;
        }
        
        .product-info-text p {
            font-size: 15px;
            opacity: 0.9;
            margin: 0;
        }
        
        /* Filter Select */
        .filter-container {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
            justify-content: center;
        }
        
        .filter-select {
            padding: 15px 25px;
            border: 2px solid var(--leaf-light);
            border-radius: 12px;
            font-size: 15px;
            min-width: 200px;
            background: white;
            color: var(--primary-green);
            font-family: 'Poppins', sans-serif;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .filter-select:focus {
            border-color: var(--secondary-green);
            outline: none;
            box-shadow: 0 0 0 0.2rem rgba(74, 124, 89, 0.25);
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
        
        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .fade-in-card {
            animation: fadeIn 0.6s ease-out;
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
        
        /* Responsive Design */
        @media (max-width: 992px) {
            .processors-grid {
                grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            }
        }
        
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
            
            .processors-container {
                padding: 20px;
            }
            
            .product-info-banner {
                flex-direction: column;
                text-align: center;
                padding: 25px;
            }
            
            .product-info-content {
                flex-direction: column;
                text-align: center;
            }
            
            .processors-grid {
                grid-template-columns: 1fr;
            }
            
            .processor-card {
                max-width: 100%;
            }
            
            .filter-container {
                flex-direction: column;
            }
            
            .filter-select {
                min-width: 100%;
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
                            <i class="fas fa-flask"></i>
                        </div>
                        <div class="title-text">
                            <h1>Select Lab</h1>
                            <p>Choose a lab to forward your herb for quality checks</p>
                        </div>
                    </div>
                    
                    <div class="action-buttons">
                        <a href="viewmyherbs.jsp" class="btn-back">
                            <i class="fas fa-arrow-left"></i> Back to Herbs
                        </a>
                    </div>
                </div>
            </div>
            
            <%
                String ProductId = request.getParameter("PUID");
                System.out.println(ProductId);
                
                String productName = "";
                try {
                    Connection con = dbconn.create();
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM `herbtrace`.`herbs` WHERE uniqueid=?");
                    ps.setString(1, ProductId);
                    ResultSet rs = ps.executeQuery();
                    if(rs.next()) {
                        productName = rs.getString(4);
                    }
                    rs.close();
                    ps.close();
                    con.close();
                } catch(Exception e) {
                    e.printStackTrace();
                }
            %>
            
            <!-- Product Info Banner -->
            <div class="product-info-banner">
                <div class="product-info-content">
                    <div class="product-info-icon">
                        <i class="fas fa-seedling"></i>
                    </div>
                    <div class="product-info-text">
                        <h4>Forwarding Herb: <%= productName %></h4>
                        <p>Herb ID: <%= ProductId %></p>
                    </div>
                </div>
                <div>
                    <span class="verified-badge" style="position: static; background: rgba(255, 255, 255, 0.2);">
                        <i class="fas fa-info-circle"></i> Select a lab below
                    </span>
                </div>
            </div>
            
            <!-- Search Section -->
            <div class="search-section">
                <div class="filter-container">
                    <div class="search-box" style="max-width: 100%;">
                        <input type="text" 
                               id="searchInput" 
                               class="search-input" 
                               placeholder="Search lab by name, email, location..."
                               onkeyup="filterProcessors()">
                        <div class="search-icon">
                            <i class="fas fa-search"></i>
                        </div>
                    </div>
                    
                    <select class="filter-select" id="locationFilter" onchange="filterProcessors()">
                        <option value="">All Locations</option>
                        <option value="mumbai">Mumbai</option>
                        <option value="delhi">Delhi</option>
                        <option value="bangalore">Bangalore</option>
                        <option value="chennai">Chennai</option>
                        <option value="hyderabad">Hyderabad</option>
                        <option value="kolkata">Kolkata</option>
                        <option value="pune">Pune</option>
                    </select>
                </div>
            </div>
            
            <!-- Processors Container -->
            <div class="processors-container">
                <%
                    int processorCount = 0;
                    try {
                        HttpSession s = request.getSession();
                        String name = (String) s.getAttribute("name");
                        String contact = (String) s.getAttribute("contact");

                        Connection con = dbconn.create();
                        PreparedStatement ps = con.prepareStatement("SELECT * FROM `herbtrace`.`lab` WHERE status='Approved'");
                        ResultSet rs = ps.executeQuery();
                        
                        if(rs.isBeforeFirst()) {
                %>
                <div class="processors-grid" id="processorsGrid">
                    <%
                        while (rs.next()) {
                            processorCount++;
                            String processorName = rs.getString(2);
                            String email = rs.getString(3);
                            String phone = rs.getString(5);
                            String location = rs.getString(9);
                           
                            String displayLocation = location;
                            if(location != null && location.length() > 30) {
                                displayLocation = location.substring(0, 30) + "...";
                            }
                    %>
                    <div class="processor-card fade-in-card processor-item" 
                         data-name="<%= processorName.toLowerCase() %>" 
                         data-email="<%= email.toLowerCase() %>" 
                         data-location="<%= location.toLowerCase() %>">
                        <div class="card-header">
                            <div class="processor-icon">
                                <i class="fas fa-industry"></i>
                            </div>
                            <div class="verified-badge">
                                <i class="fas fa-check-circle"></i> Verified
                            </div>
                            <h3 class="processor-name"><%= processorName %></h3>
                            <p class="processor-category">Quality Processor</p>
                        </div>
                        
                        <div class="card-body">
                            <div class="contact-info">
                                <div class="contact-item">
                                    <i class="fas fa-envelope"></i>
                                    <span><%= email %></span>
                                </div>
                                <div class="contact-item">
                                    <i class="fas fa-phone"></i>
                                    <span><%= phone %></span>
                                </div>
                            </div>
                            
                            <div class="location-info">
                                <div class="location-header">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <h5>Location</h5>
                                </div>
                                <p class="location-text"><%= displayLocation %></p>
                            </div>
                            
                            <a href="makertoprocess.jsp?lab_location=<%= location %>&&lab_name=<%= processorName %>&&lab_contact=<%= phone %>&&ProductId=<%= ProductId %>&&lab_email=<%= email %>" 
                               class="forward-btn">
                                <i class="fas fa-forward"></i> Forward Herb
                            </a>
                        </div>
                    </div>
                    <%
                        }
                        rs.close();
                        ps.close();
                        con.close();
                    %>
                </div>
                
                <div class="mt-4 text-center text-muted">
                    <small id="visibleCount">Showing <%= processorCount %> processor(s) available</small>
                </div>
                <%
                        } else {
                %>
                <div class="no-processors">
                    <div class="no-processors-icon">
                        <i class="fas fa-industry"></i>
                    </div>
                    <h3>No Labs Available</h3>
                    <p>Currently there are no registered labs in the system. Please check back later or contact support.</p>
                    <a href="viewmyproducts.jsp" class="forward-btn" style="max-width: 200px; margin: 0 auto;">
                        <i class="fas fa-arrow-left"></i> Back to Herbs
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

    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
       
        function filterProcessors() {
            const searchInput = document.getElementById('searchInput').value.toLowerCase();
            const locationFilter = document.getElementById('locationFilter').value.toLowerCase();
            const processorCards = document.querySelectorAll('.processor-item');
            let visibleCount = 0;
            
            processorCards.forEach(card => {
                const processorName = card.getAttribute('data-name');
                const processorEmail = card.getAttribute('data-email');
                const processorLocation = card.getAttribute('data-location');
                
                let matchesSearch = true;
                let matchesLocation = true;
                
               
                if (searchInput) {
                    matchesSearch = processorName.includes(searchInput) || 
                                   processorEmail.includes(searchInput) ||
                                   processorLocation.includes(searchInput);
                }
                
                // Filter by location
                if (locationFilter) {
                    matchesLocation = processorLocation.includes(locationFilter);
                }
                
                // Show/hide cards based on filters
                if (matchesSearch && matchesLocation) {
                    card.style.display = 'block';
                    visibleCount++;
                    
                    card.style.animation = 'fadeIn 0.5s ease-out';
                } else {
                    card.style.display = 'none';
                }
            });
            
            // Update visible count
            const visibleCountElement = document.getElementById('visibleCount');
            if (visibleCountElement) {
                if (visibleCount === 0 && processorCards.length > 0) {
                    visibleCountElement.innerHTML = '<i class="fas fa-search me-1"></i> No processors match your search';
                    visibleCountElement.style.color = '#e74c3c';
                } else {
                    visibleCountElement.textContent = `Showing ${visibleCount} processor(s)`;
                    visibleCountElement.style.color = 'var(--light-green)';
                }
            }
            
            // Show no results message if needed
            if (visibleCount === 0 && processorCards.length > 0) {
                const gridContainer = document.getElementById('processorsGrid');
                if (!document.getElementById('noResultsMessage')) {
                    const noResultsDiv = document.createElement('div');
                    noResultsDiv.id = 'noResultsMessage';
                    noResultsDiv.className = 'no-processors';
                    noResultsDiv.innerHTML = `
                        <div class="no-processors-icon">
                            <i class="fas fa-search"></i>
                        </div>
                        <h3>No Matching Processors</h3>
                        <p>Try adjusting your search or filter criteria</p>
                        <button class="forward-btn" onclick="clearFilters()" style="max-width: 200px; margin: 0 auto;">
                            <i class="fas fa-times"></i> Clear Filters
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
        
        // Clear filters function
        function clearFilters() {
            document.getElementById('searchInput').value = '';
            document.getElementById('locationFilter').value = '';
            filterProcessors();
        }
        
        // Populate location filter dynamically
        document.addEventListener('DOMContentLoaded', function() {
            // Add staggered animation delays
            const processorCards = document.querySelectorAll('.processor-item');
            processorCards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
            });
            
            // Populate location filter
            populateLocationFilter();
            
            // Add confirmation for forward actions
            setupForwardConfirmation();
        });
        
        // Populate location filter with unique locations
        function populateLocationFilter() {
            const processorCards = document.querySelectorAll('.processor-item');
            const locationSet = new Set();
            const locationFilter = document.getElementById('locationFilter');
            
            processorCards.forEach(card => {
                const location = card.getAttribute('data-location');
                if (location) {
                    // Extract city from location (assuming last word is city)
                    const words = location.split(' ');
                    if (words.length > 0) {
                        const possibleCity = words[words.length - 1].toLowerCase();
                        
                        const commonCities = ['mumbai', 'delhi', 'bangalore', 'chennai', 'hyderabad', 'kolkata', 'pune'];
                        if (commonCities.includes(possibleCity)) {
                            locationSet.add(possibleCity);
                        }
                    }
                }
            });
            
            // Add unique cities to filter
            locationSet.forEach(city => {
                const option = document.createElement('option');
                option.value = city;
                option.textContent = city.charAt(0).toUpperCase() + city.slice(1);
                locationFilter.appendChild(option);
            });
        }
        
        // Confirm forward action
        function confirmForward(event, processorName) {
            if (confirm(`Are you sure you want to forward your herb to ${processorName}?`)) {
                return true;
            } else {
                event.preventDefault();
                return false;
            }
        }
        
        // Setup forward confirmation for all buttons
        function setupForwardConfirmation() {
            const forwardButtons = document.querySelectorAll('.forward-btn');
            forwardButtons.forEach(button => {
                const processorCard = button.closest('.processor-card');
                if (processorCard) {
                    const processorName = processorCard.querySelector('.processor-name').textContent;
                    button.addEventListener('click', function(event) {
                        return confirmForward(event, processorName);
                    });
                }
            });
        }
    </script>
</body>
</html>