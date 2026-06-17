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
    <title>Forward to Processor | HerbTRACE Lab</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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
            --processor-orange: #e67e22;
            --warning-orange: #f39c12;
            --success-green: #27ae60;
            --light-bg: #f9fdf8;
            --card-shadow: rgba(45, 90, 39, 0.08);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background-color: var(--light-bg);
            color: #333;
            min-height: 100vh;
            padding: 20px;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }

        /* Header */
        .header {
            text-align: center;
            margin-bottom: 30px;
            padding: 35px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px var(--card-shadow);
            position: relative;
            overflow: hidden;
            border: 2px solid var(--leaf-light);
        }

        .header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(to right, var(--processor-orange), var(--success-green));
            border-radius: 5px 5px 0 0;
        }

        .header-content {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .back-btn {
            padding: 12px 25px;
            background: var(--leaf-light);
            color: var(--primary-green);
            border: 2px solid var(--processor-orange);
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
            background: var(--processor-orange);
            color: white;
            transform: translateX(-3px);
            box-shadow: 0 5px 15px rgba(230, 126, 34, 0.2);
        }

        .header h1 {
            font-size: 2.5rem;
            color: var(--primary-green);
            margin-bottom: 10px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .header p {
            color: var(--light-green);
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }

        /* Herb Info Banner */
        .herb-info-banner {
            background: linear-gradient(135deg, var(--processor-orange), var(--accent-gold));
            color: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px var(--card-shadow);
            border: 2px solid var(--leaf-light);
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 20px;
        }

        .herb-info-content {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .herb-info-icon {
            width: 70px;
            height: 70px;
            background: rgba(255, 255, 255, 0.15);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            border: 2px solid rgba(255, 255, 255, 0.3);
        }

        .herb-info-text h3 {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 5px;
            color: white;
        }

        .herb-info-text p {
            font-size: 1rem;
            opacity: 0.9;
            margin: 0;
        }

        .status-badge {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            padding: 10px 20px;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
            backdrop-filter: blur(5px);
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        /* Search Section */
        .search-section {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: 0 8px 25px var(--card-shadow);
            border: 2px solid var(--leaf-light);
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
            padding: 16px 20px 16px 55px;
            border: 2px solid var(--leaf-light);
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: var(--light-bg);
            color: var(--dark-green);
        }

        .search-box input:focus {
            outline: none;
            border-color: var(--processor-orange);
            box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.1);
        }

        .search-box i {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--secondary-green);
            font-size: 1.2rem;
        }

        .filter-select {
            padding: 16px 25px;
            border: 2px solid var(--leaf-light);
            border-radius: 12px;
            font-size: 1rem;
            background: var(--light-bg);
            color: var(--primary-green);
            cursor: pointer;
            transition: all 0.3s ease;
            min-width: 200px;
        }

        .filter-select:focus {
            outline: none;
            border-color: var(--processor-orange);
            box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.1);
        }

        .refresh-btn {
            padding: 16px 25px;
            background: linear-gradient(135deg, var(--processor-orange), var(--accent-gold));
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
            box-shadow: 0 5px 15px rgba(230, 126, 34, 0.3);
        }

        .refresh-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(230, 126, 34, 0.4);
            background: linear-gradient(135deg, var(--accent-gold), var(--processor-orange));
        }

        /* Processors Grid */
        .processors-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
            margin-bottom: 40px;
        }

        /* Processor Card */
        .processor-card {
            height: 450px;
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
            box-shadow: 0 15px 35px rgba(45, 90, 39, 0.1);
            border: 2px solid var(--leaf-light);
        }

        .processor-card:hover .card-inner {
            transform: rotateY(5deg) scale(1.02);
            box-shadow: 0 20px 40px rgba(230, 126, 34, 0.15);
        }

        .processor-card.flipped .card-inner {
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
            background: linear-gradient(135deg, var(--processor-orange), var(--accent-gold));
            color: white;
            transform: rotateY(180deg);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 30px;
        }

        /* Card Front Content */
        .card-header {
            height: 180px;
            background: linear-gradient(135deg, var(--processor-orange), var(--accent-gold));
            padding: 30px;
            position: relative;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        .processor-icon {
            width: 80px;
            height: 80px;
            background: rgba(255, 255, 255, 0.15);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            color: white;
            margin-bottom: 20px;
            border: 3px solid rgba(255, 255, 255, 0.3);
        }

        .verified-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 6px;
            backdrop-filter: blur(5px);
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .processor-name {
            font-size: 1.5rem;
            color: white;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .processor-category {
            font-size: 0.9rem;
            color: rgba(255, 255, 255, 0.9);
        }

        .card-body {
            padding: 25px;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .contact-info {
            text-align: left;
            margin-bottom: 20px;
        }

        .contact-item {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
            color: var(--dark-green);
        }

        .contact-item i {
            width: 24px;
            color: var(--processor-orange);
            margin-right: 12px;
            font-size: 1.1rem;
        }

        .location-info {
            background: var(--leaf-light);
            padding: 15px;
            border-radius: 12px;
            margin-bottom: 20px;
            border-left: 4px solid var(--processor-orange);
        }

        .location-header {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
        }

        .location-header i {
            color: var(--processor-orange);
            margin-right: 12px;
            font-size: 1.2rem;
        }

        .location-header h5 {
            font-size: 1rem;
            font-weight: 600;
            color: var(--primary-green);
            margin: 0;
        }

        .location-text {
            font-size: 0.9rem;
            color: var(--earth-brown);
            line-height: 1.5;
        }

        .flip-hint {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: var(--processor-orange);
            font-weight: 600;
            margin-top: 15px;
            font-size: 0.9rem;
        }

        .flip-hint i {
            animation: bounce 2s infinite;
        }

        /* Card Back Content */
        .forward-details-container {
            width: 100%;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .forward-details-container h3 {
            font-size: 1.3rem;
            margin-bottom: 15px;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            padding-bottom: 12px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            font-size: 0.9rem;
        }

        .detail-label {
            color: rgba(255, 255, 255, 0.8);
        }

        .detail-value {
            color: white;
            font-weight: 600;
        }

        .forward-btn {
            padding: 15px 30px;
            background: white;
            color: var(--primary-green);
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
            box-shadow: 0 5px 15px rgba(255, 255, 255, 0.2);
            text-decoration: none;
        }

        .forward-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(255, 255, 255, 0.3);
            background: var(--leaf-light);
            color: var(--processor-orange);
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 80px 20px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 8px 25px var(--card-shadow);
            border: 2px solid var(--leaf-light);
            grid-column: 1 / -1;
        }

        .empty-state i {
            font-size: 4rem;
            color: var(--light-green);
            margin-bottom: 20px;
        }

        .empty-state h3 {
            color: var(--primary-green);
            margin-bottom: 15px;
            font-size: 1.5rem;
        }

        .empty-state p {
            color: var(--light-green);
            max-width: 500px;
            margin: 0 auto 30px;
        }

        /* Animations */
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

        /* Responsive Design */
        @media (max-width: 992px) {
            .processors-grid {
                grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            }
        }

        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 20px;
                align-items: stretch;
                text-align: center;
            }
            
            .back-btn {
                align-self: flex-start;
                width: auto;
            }
            
            .header h1 {
                font-size: 2rem;
            }
            
            .search-container {
                flex-direction: column;
            }
            
            .search-box {
                min-width: 100%;
            }
            
            .filter-select {
                min-width: 100%;
            }
            
            .herb-info-banner {
                flex-direction: column;
                text-align: center;
                padding: 25px;
            }
            
            .herb-info-content {
                flex-direction: column;
                text-align: center;
            }
            
            .processors-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 480px) {
            .container {
                padding: 10px;
            }
            
            .header {
                padding: 20px;
            }
            
            .herb-info-banner {
                padding: 20px;
            }
            
            .processor-card {
                height: 400px;
            }
            
            .card-body {
                padding: 15px;
            }
        }
    </style>
</head>
<body>
    <div class="container fade-in">
        <!-- Header -->
        <div class="header">
            <div class="header-content">
                <a href="forwardtoprocess.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i>
                    Back to Forward Selection
                </a>
                <div>
                    <h1><i class="fas fa-share-square"></i> Forward to Manufacturer</h1>
                    <p>Select a manufacturing unit to forward your tested herb for further procedure</p>
                </div>
                <div style="width: 120px;"></div>
            </div>
        </div>

        <%
            String ProductId = request.getParameter("PUID");
            System.out.println(ProductId);
            
            String productName = "";
            String herbDetails = "";
            try {
                Connection con = dbconn.create();
                PreparedStatement ps = con.prepareStatement("SELECT * FROM `herbtrace`.`herbs` WHERE uniqueid=?");
                ps.setString(1, ProductId);
                ResultSet rs = ps.executeQuery();
                if(rs.next()) {
                    productName = rs.getString(4);
                    herbDetails = rs.getString("details");
                }
                rs.close();
                ps.close();
                con.close();
            } catch(Exception e) {
                e.printStackTrace();
            }
        %>

        <!-- Herb Info Banner -->
        <div class="herb-info-banner">
            <div class="herb-info-content">
                <div class="herb-info-icon">
                    <i class="fas fa-leaf"></i>
                </div>
                <div class="herb-info-text">
                    <h3><%= productName %></h3>
                    <p>Herb ID: <%= ProductId %> | Ready for Manufacturing</p>
                </div>
            </div>
            <div class="status-badge">
                <i class="fas fa-check-circle"></i> Processing Completed
            </div>
        </div>

        <!-- Search Section -->
        <div class="search-section">
            <div class="search-container">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Search manufacturers by name, email, or location...">
                </div>
                <select class="filter-select" id="locationFilter">
                    <option value="">All Locations</option>
                    <option value="mumbai">Mumbai</option>
                    <option value="delhi">Delhi</option>
                    <option value="bangalore">Bangalore</option>
                    <option value="chennai">Chennai</option>
                    <option value="hyderabad">Hyderabad</option>
                    <option value="kolkata">Kolkata</option>
                    <option value="pune">Pune</option>
                </select>
                <button class="refresh-btn" onclick="window.location.reload()">
                    <i class="fas fa-sync-alt"></i> Refresh
                </button>
            </div>
        </div>

        <!-- Processors Grid -->
        <div class="processors-grid" id="processorsGrid">
            <%
                int processorCount = 0;
                try {
                    HttpSession s = request.getSession();
                    String name = (String) s.getAttribute("name");
                    String contact = (String) s.getAttribute("contact");

                    Connection con = dbconn.create();
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM `herbtrace`.`manufacturer` WHERE status='Approved'");
                    ResultSet rs = ps.executeQuery();
                    
                    if(rs.isBeforeFirst()) {
                        while (rs.next()) {
                            processorCount++;
                            String manufacturerCompany = rs.getString(2);
                            String license = rs.getString(3);
                            String manufacturerName = rs.getString(4);
                            String mName = rs.getString(4);
                            String email = rs.getString(5);
                            String contact1 = rs.getString(7);
                            String location = rs.getString(8);
                            
                            String displayLocation = location;
                            if(location != null && location.length() > 50) {
                                displayLocation = location.substring(0, 50) + "...";
                            }
            %>
            <div class="processor-card fade-in processor-item" 
                 data-name="<%= manufacturerCompany.toLowerCase() %>" 
                 data-email="<%= email.toLowerCase() %>" 
                 data-location="<%= location.toLowerCase() %>">
                <div class="card-inner">
                    <!-- Front of Card - Shows processor details -->
                    <div class="card-front">
                        <div class="card-header">
                            <div class="verified-badge">
                                <i class="fas fa-check-circle"></i> Verified Manufacturer
                            </div>
                            <div class="processor-icon">
                                <i class="fas fa-industry"></i>
                            </div>
                            <h3 class="processor-name"><%= manufacturerCompany %></h3>
                            <p class="processor-category">Herb Manufacturing Unit</p>
                        </div>
                        
                        <div class="card-body">
                            <div class="contact-info">
                                <div class="contact-item">
                                    <i class="fas fa-envelope"></i>
                                    <span><%= email %></span>
                                </div>
                                <div class="contact-item">
                                    <i class="fas fa-phone"></i>
                                    <span><%= contact1 %></span>
                                </div>
                            </div>
                            
                            <div class="location-info">
                                <div class="location-header">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <h5>Location</h5>
                                </div>
                                <p class="location-text"><%= displayLocation %></p>
                            </div>
                            
                            <div class="flip-hint">
                                <i class="fas fa-hand-point-up"></i>
                                Click to forward herb
                            </div>
                        </div>
                    </div>
                    
                    <!-- Back of Card - Shows forwarding details -->
                    <div class="card-back">
                        <div class="forward-details-container">
                            <h3><i class="fas fa-forward"></i> Forward Details</h3>
                            <div class="detail-row">
                                <span class="detail-label">Manufacturer:</span>
                                <span class="detail-value"><%= manufacturerName %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Location:</span>
                                <span class="detail-value"><%= location %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Herb Name:</span>
                                <span class="detail-value"><%= productName %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Herb ID:</span>
                                <span class="detail-value">#<%= ProductId %></span>
                            </div>
                        </div>
                        
                        <a href="processingtomanufacturing.jsp?manufac_location=<%= location %>&&manufac_name=<%= manufacturerName %>&&manufac_contact=<%= contact1 %>&&ProductId=<%= ProductId %>&&manufac_email=<%= email %>" 
                           class="forward-btn"
                           onclick="return confirmForward('<%= manufacturerName %>')">
                            <i class="fas fa-paper-plane"></i>
                            Forward Herb
                        </a>
                        
                        <div class="flip-hint" style="color: rgba(255,255,255,0.8); margin-top: 20px;">
                            <i class="fas fa-hand-point-left"></i>
                            Click to view manufacturer details
                        </div>
                    </div>
                </div>
            </div>
            <%
                        }
                        rs.close();
                        ps.close();
                        con.close();
                    } else {
            %>
            <div class="empty-state">
                <i class="fas fa-industry"></i>
                <h3>No Processors Available</h3>
                <p>Currently there are no approved processors in the system. Please check back later or contact system administrator.</p>
                <a href="forwardtoprocess.jsp" class="refresh-btn" style="text-decoration: none;">
                    <i class="fas fa-arrow-left"></i>
                    Back to Forward Selection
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

    <script>
        // Card flip functionality
        document.querySelectorAll('.processor-card').forEach(card => {
            card.addEventListener('click', function(e) {
                // Don't flip if clicking the forward button
                if (e.target.closest('.forward-btn')) {
                    return;
                }
                this.classList.toggle('flipped');
            });
        });

        // Search and filter functionality
        const searchInput = document.getElementById('searchInput');
        const locationFilter = document.getElementById('locationFilter');
        
        function filterProcessors() {
            const searchTerm = searchInput.value.toLowerCase();
            const selectedLocation = locationFilter.value;
            
            const processorCards = document.querySelectorAll('.processor-card');
            let visibleCount = 0;
            
            processorCards.forEach(card => {
                const name = card.dataset.name.toLowerCase();
                const email = card.dataset.email.toLowerCase();
                const location = card.dataset.location.toLowerCase();
                
                const matchesSearch = name.includes(searchTerm) || 
                                     email.includes(searchTerm) || 
                                     location.includes(searchTerm);
                
                const matchesLocation = !selectedLocation || location.includes(selectedLocation.toLowerCase());
                
                if (matchesSearch && matchesLocation) {
                    card.style.display = 'block';
                    visibleCount++;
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
            
            // Show no results message if needed
            const grid = document.getElementById('processorsGrid');
            const emptyState = document.querySelector('.empty-state');
            
            if (visibleCount === 0 && processorCards.length > 0) {
                if (!document.getElementById('noResultsMessage')) {
                    const noResultsDiv = document.createElement('div');
                    noResultsDiv.id = 'noResultsMessage';
                    noResultsDiv.className = 'empty-state';
                    noResultsDiv.style.gridColumn = '1 / -1';
                    noResultsDiv.innerHTML = `
                        <i class="fas fa-search"></i>
                        <h3>No Matching Processors</h3>
                        <p>No processors found matching your search criteria. Try adjusting your search or filters.</p>
                        <button class="refresh-btn" onclick="clearFilters()">
                            <i class="fas fa-times"></i> Clear Filters
                        </button>
                    `;
                    grid.appendChild(noResultsDiv);
                }
            } else {
                const noResultsMessage = document.getElementById('noResultsMessage');
                if (noResultsMessage) {
                    noResultsMessage.remove();
                }
            }
        }
        
        searchInput.addEventListener('input', filterProcessors);
        locationFilter.addEventListener('change', filterProcessors);
        
        function clearFilters() {
            searchInput.value = '';
            locationFilter.value = '';
            filterProcessors();
        }

        // Forward confirmation
        function confirmForward(processorName) {
            return confirm(`Are you sure you want to forward "${productName}" (ID: <%= ProductId %>) to ${processorName}?`);
        }

        // Populate location filter dynamically
        document.addEventListener('DOMContentLoaded', function() {
            // Add animation delays to cards
            const cards = document.querySelectorAll('.processor-card');
            cards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
            });
            
            // Populate location filter with unique locations
            const locations = new Set();
            cards.forEach(card => {
                const location = card.dataset.location;
                if (location) {
                    // Extract city from location
                    const words = location.split(' ');
                    if (words.length > 0) {
                        const possibleCity = words[words.length - 1].toLowerCase();
                        const commonCities = ['mumbai', 'delhi', 'bangalore', 'chennai', 'hyderabad', 'kolkata', 'pune'];
                        if (commonCities.includes(possibleCity)) {
                            locations.add(possibleCity);
                        }
                    }
                }
            });
            
            // Add unique cities to filter
            locations.forEach(city => {
                const option = document.createElement('option');
                option.value = city;
                option.textContent = city.charAt(0).toUpperCase() + city.slice(1);
                locationFilter.appendChild(option);
            });
        });

        // Auto-populate productName from JSP variable
        const productName = '<%= productName %>';
    </script>
</body>
</html>