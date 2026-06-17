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
    <title>Manufacturing Requests | AyurTraceQR</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
    
    <style>
        /* Add back button styles */
        .back-btn-container {
            position: absolute;
            top: 30px;
            left: 30px;
        }
        
        .back-btn {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 12px 24px;
            background: var(--leaf-light);
            color: var(--herb-dark);
            text-decoration: none;
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            box-shadow: 0 3px 10px rgba(45, 90, 39, 0.1);
        }
        
        .back-btn:hover {
            background: var(--earth-brown);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(139, 115, 85, 0.2);
        }
        
        :root {
            --primary-green: #2d5a27;
            --secondary-green: #4a7c59;
            --light-green: #8a9b69;
            --accent-gold: #c8a951;
            --earth-brown: #8b7355;
            --leaf-light: #e8f5e9;
            --herb-dark: #1a3c16;
            --light-bg: #f9fdf8;
            --gradient-bg: linear-gradient(135deg, #8b7355, #c8a951);
            --gradient-green: linear-gradient(135deg, #2d5a27, #4a7c59);
            --gradient-secondary: linear-gradient(135deg, #4a7c59, #8a9b69);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: var(--light-bg);
            color: #333;
            min-height: 100vh;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.05' fill-rule='evenodd'/%3E%3C/svg%3E");
        }

        /* Navigation Bar */
        .navbar {
            background: white;
            box-shadow: 0 4px 20px rgba(45, 90, 39, 0.1);
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1000;
            padding: 0 30px;
            border-bottom: 3px solid var(--earth-brown);
        }

        .nav-container {
            max-width: 1400px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 0;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 15px;
            text-decoration: none;
        }

        .logo-icon {
            background: var(--gradient-bg);
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px;
        }

        .logo-text {
            font-size: 28px;
            font-weight: 700;
            color: var(--herb-dark);
        }

        .logo-text span {
            background: var(--gradient-bg);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .nav-links {
            display: flex;
            gap: 20px;
            align-items: center;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 12px 24px;
            background: var(--leaf-light);
            color: var(--herb-dark);
            text-decoration: none;
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }

        .nav-link:hover {
            background: var(--earth-brown);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(139, 115, 85, 0.2);
        }

        .nav-link.active {
            background: var(--earth-brown);
            color: white;
            border-color: var(--accent-gold);
        }

        .nav-link.logout {
            background: var(--leaf-light);
            color: #e74c3c;
            border: 2px solid #e74c3c;
        }

        .nav-link.logout:hover {
            background: #e74c3c;
            color: white;
        }

        .mobile-menu-btn {
            display: none;
            background: none;
            border: none;
            font-size: 28px;
            color: var(--herb-dark);
            cursor: pointer;
        }

        /* Main Container */
        .container {
            max-width: 1400px;
            margin: 120px auto 40px;
            padding: 0 30px;
        }

        /* Page Header */
        .page-header {
            text-align: center;
            margin-bottom: 40px;
            padding: 35px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
            position: relative;
            overflow: hidden;
            border: 2px solid var(--leaf-light);
        }

        .page-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: var(--gradient-bg);
            border-radius: 5px 5px 0 0;
        }

        .page-header h1 {
            font-size: 2.5rem;
            color: var(--primary-green);
            margin-bottom: 10px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .page-header h1 span {
            background: var(--gradient-bg);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .page-header p {
            color: var(--light-green);
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }

        /* Search Section */
        .search-section {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: 0 8px 25px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
        }

        .search-container {
            display: flex;
            gap: 15px;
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
            color: var(--herb-dark);
        }

        .search-box input:focus {
            outline: none;
            border-color: var(--earth-brown);
            box-shadow: 0 0 0 3px rgba(139, 115, 85, 0.1);
        }

        .search-box i {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--earth-brown);
            font-size: 1.2rem;
        }

        .refresh-btn {
            padding: 16px 25px;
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
            box-shadow: 0 5px 15px rgba(139, 115, 85, 0.3);
        }

        .refresh-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(139, 115, 85, 0.4);
        }

        /* Herb Cards Grid */
        .herbs-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
            gap: 30px;
            margin-bottom: 40px;
        }

        /* Herb Card */
        .herb-card {
            height: 520px;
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
            box-shadow: 0 15px 35px rgba(45, 90, 39, 0.1);
            border: 2px solid var(--leaf-light);
        }

        .herb-card.flipped .card-inner {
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

        /* Card Front Content */
        .herb-image-container {
            height: 300px;
            overflow: hidden;
            position: relative;
            background: linear-gradient(135deg, var(--leaf-light), white);
            flex-shrink: 0;
        }

        .herb-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .herb-card:hover .herb-image {
            transform: scale(1.05);
        }

        .herb-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            background: var(--gradient-bg);
            color: white;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            box-shadow: 0 3px 10px rgba(139, 115, 85, 0.3);
            z-index: 2;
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
            z-index: 2;
            background: var(--gradient-green);
        }

        .herb-info {
            padding: 25px;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            overflow-y: auto;
        }

        .herb-id {
            font-size: 0.9rem;
            color: var(--light-green);
            margin-bottom: 5px;
            font-family: 'Courier New', monospace;
        }

        .herb-name {
            font-size: 1.5rem;
            color: var(--primary-green);
            margin-bottom: 15px;
            font-weight: 700;
            line-height: 1.3;
        }

        .herb-meta {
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
            padding: 10px;
            background: var(--leaf-light);
            border-radius: 10px;
            border: 1px solid rgba(139, 115, 85, 0.1);
        }

        .meta-label {
            font-size: 0.8rem;
            color: var(--light-green);
        }

        .meta-value {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--primary-green);
            text-align: center;
        }

        .flip-hint {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: var(--earth-brown);
            font-weight: 600;
            margin-top: 10px;
            padding: 8px;
            background: rgba(139, 115, 85, 0.1);
            border-radius: 8px;
            cursor: pointer;
        }

        .flip-hint i {
            animation: bounce 2s infinite;
        }

        /* Card Back Content */
        .herb-details-container {
            width: 100%;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .herb-details-container h3 {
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
            margin-bottom: 10px;
            padding-bottom: 10px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            font-size: 0.9rem;
        }

        .detail-label {
            color: rgba(255, 255, 255, 0.9);
        }

        .detail-value {
            color: white;
            font-weight: 600;
        }

        .map-link {
            color: #ffdd40;
            text-decoration: none;
            font-size: 0.8rem;
            margin-left: 5px;
            transition: all 0.3s ease;
        }

        .map-link:hover {
            color: white;
            text-decoration: underline;
        }

        /* QR Code Container */
        .qr-container {
            margin-top: 20px;
            text-align: center;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        .qr-container h4 {
            color: white;
            margin-bottom: 15px;
            font-size: 1.1rem;
        }

        .qr-image {
            width: 200px;
            height: 200px;
            object-fit: contain;
            background: white;
            padding: 12px;
            border-radius: 10px;
            border: 2px solid white;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .qr-placeholder {
            width: 200px;
            height: 200px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
            color: rgba(255, 255, 255, 0.7);
            border: 2px dashed rgba(255, 255, 255, 0.3);
        }

        .primary-btn {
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
            z-index: 3;
            position: relative;
            text-decoration: none;
        }

        .primary-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(255, 255, 255, 0.3);
            background: var(--leaf-light);
        }

        /* Flip button for better UX */
        .flip-btn {
            position: absolute;
            bottom: 15px;
            right: 15px;
            background: rgba(139, 115, 85, 0.9);
            color: white;
            border: none;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            z-index: 2;
            transition: all 0.3s ease;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.2);
        }

        .flip-btn:hover {
            background: var(--earth-brown);
            transform: rotate(180deg);
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 80px 20px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            grid-column: 1 / -1;
        }

        .empty-state i {
            font-size: 4rem;
            color: var(--leaf-light);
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

        /* Footer */
        .footer {
            background: var(--herb-dark);
            color: white;
            padding: 2.5rem;
            text-align: center;
            position: relative;
            overflow: hidden;
            border-top: 3px solid var(--leaf-light);
            margin-top: 40px;
            border-radius: 20px 20px 0 0;
        }

        .footer::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: var(--gradient-bg);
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
            margin-bottom: 0.5rem;
        }

        .footer-brand {
            color: var(--accent-gold);
            font-weight: 700;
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
        @media (max-width: 768px) {
            .herbs-grid {
                grid-template-columns: 1fr;
            }
            
            .search-container {
                flex-direction: column;
            }
            
            .search-box {
                min-width: 100%;
            }
            
            .page-header h1 {
                font-size: 2rem;
            }
            
            .herb-card {
                height: 480px;
            }
            
            .herb-image-container {
                height: 250px;
            }
            
            .qr-image, .qr-placeholder {
                width: 180px;
                height: 180px;
            }
            
            .mobile-menu-btn {
                display: block;
            }

            .nav-links {
                position: fixed;
                top: 80px;
                left: 0;
                right: 0;
                background: white;
                flex-direction: column;
                padding: 30px;
                gap: 20px;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                display: none;
                z-index: 999;
            }

            .nav-links.active {
                display: flex;
            }

            .container {
                margin-top: 100px;
                padding: 0 20px;
            }
            
            /* Back button responsive */
            .back-btn-container {
                position: static;
                margin-bottom: 20px;
                display: flex;
                justify-content: flex-start;
            }
            
            .page-header {
                padding: 25px 20px;
            }
        }

        @media (max-width: 480px) {
            .container {
                padding: 10px;
            }
            
            .page-header {
                padding: 20px;
            }
            
            .herb-info {
                padding: 15px;
            }
            
            .herb-name {
                font-size: 1.3rem;
            }
            
            .herb-meta {
                grid-template-columns: 1fr;
            }
            
            .herb-card {
                height: 450px;
            }
            
            .herb-image-container {
                height: 220px;
            }
            
            .qr-image, .qr-placeholder {
                width: 160px;
                height: 160px;
            }
        }
    </style>
</head>
<body>
   
    <div class="container fade-in">
        <!-- Page Header -->
        <div class="page-header">
            <!-- Back Button -->
            <div class="back-btn-container">
                <a href="customerhome.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i>
                    Back to Dashboard
                </a>
            </div>
            
            <div style="margin-top: 20px;">
                <h1><i class="fas fa-mortar-pestle"></i> Manufacturing <span>Requests</span></h1>
                <p>Review and process incoming herb batches for Ayurvedic formulations</p>
            </div>
        </div>

        <!-- Search Section -->
        <div class="search-section">
            <div class="search-container">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Search by herb ID, name, batch ID, or farmer...">
                </div>
                <button class="refresh-btn" id="refreshBtn">
                    <i class="fas fa-sync-alt"></i> Refresh Requests
                </button>
            </div>
        </div>

        <!-- Herb Cards Grid -->
        <div class="herbs-grid" id="herbsGrid">
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                boolean hasHerbs = false;

                try {
                    HttpSession s = request.getSession();
                    String manufacName = (String) s.getAttribute("name");
                    String manufacEmail = (String) s.getAttribute("email");
                    
                    con = dbconn.create();
                    
                    ps = con.prepareStatement("SELECT * FROM `herbtrace`.`herbs` WHERE manufac_name=? AND manufac_email=? AND process_status='Processed' AND manufac_status='Forwarded'");
                    ps.setString(1, manufacName);
                    ps.setString(2, manufacEmail);
                    rs = ps.executeQuery();
                    
                    while (rs.next()) {
                        hasHerbs = true;
                        String batchid = rs.getString(2);
                        String herbid = rs.getString(3);
                        String hername = rs.getString(4);
                        String latitude = rs.getString(5);
                        String longitude = rs.getString(6);
                        String harvestdate = rs.getString(7);
                        String harvesttime = rs.getString(8);
                        String quantity = rs.getString(9);
                        String details = rs.getString(10);
                        String farmerName = rs.getString("farmer_name");
                        String farmerEmail = rs.getString("farmer_email");
                        String labResult = rs.getString("process_status");
                        String labComments = rs.getString("process_remarks");
                        
                        // Get image from farming table
                        String herbImageBase64 = "";
                        Blob blob = rs.getBlob("file");
                        if (blob != null) {
                            byte[] imageBytes = blob.getBytes(1, (int) blob.length());
                            herbImageBase64 = Base64.getEncoder().encodeToString(imageBytes);
                        }
                        
                        // Create Google Maps link
                        String mapsLink = "";
                        if (latitude != null && !latitude.isEmpty() && 
                            longitude != null && !longitude.isEmpty()) {
                            mapsLink = "https://www.google.com/maps?q=" + latitude + "," + longitude;
                        }
                        
                        // Get QR code
                        String qrImageBase64 = "";
                        boolean qrFound = false;
                        PreparedStatement psQr = null;
                        ResultSet rsQr = null;
                        try {
                            psQr = con.prepareStatement("SELECT * FROM `herbtrace`.`qr` WHERE puid=?");
                            psQr.setString(1, herbid);
                            rsQr = psQr.executeQuery();
                            
                            if (rsQr.next()) {
                                String[] possibleColumns = {"image", "qr_image", "qrcode", "qr_code", "data"};
                                for (String column : possibleColumns) {
                                    try {
                                        Blob blobQr = rsQr.getBlob(column);
                                        if (blobQr != null) {
                                            byte[] imageBytesQr = blobQr.getBytes(1, (int) blobQr.length());
                                            qrImageBase64 = Base64.getEncoder().encodeToString(imageBytesQr);
                                            qrFound = true;
                                            break;
                                        }
                                    } catch (Exception e) {
                                        // Skip column
                                    }
                                }
                            }
                        } catch (SQLException e) {
                            e.printStackTrace();
                        } finally {
                            if (rsQr != null) rsQr.close();
                            if (psQr != null) psQr.close();
                        }
            %>
            <div class="herb-card" data-id="<%= herbid %>" data-name="<%= hername %>" 
                 data-category="<%= details != null && details.length() > 50 ? details.substring(0, 50) : details %>"
                 data-quantity="<%= quantity %>" 
                 data-latitude="<%= latitude %>" data-longitude="<%= longitude %>"
                 data-harvestdate="<%= harvestdate %>" data-harvesttime="<%= harvesttime %>"
                 data-details="<%= details %>" data-farmer="<%= farmerName %>"
                 data-batchid="<%= batchid %>">
                <div class="card-inner">
                    <!-- Front of Card - Shows herb details -->
                    <div class="card-front">
                        <div class="herb-image-container">
                            <% if (!herbImageBase64.isEmpty()) { %>
                                <img src="data:image/jpeg;base64,<%= herbImageBase64 %>" 
                                     class="herb-image" 
                                     alt="<%= hername %>"
                                     onerror="this.src='https://images.unsplash.com/photo-1597822738124-151fb72dcb79?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80'">
                            <% } else { %>
                                <div style="height:100%;display:flex;align-items:center;justify-content:center;background:var(--leaf-light);">
                                    <i class="fas fa-leaf" style="font-size:60px;color:var(--earth-brown);"></i>
                                </div>
                            <% } %>
                            <div class="herb-badge">
                                Batch: <%= batchid %>
                            </div>
                            <div class="status-badge">
                                Ready for Manufacturing
                            </div>
                        </div>
                        <div class="herb-info">
                            <div>
                                <div class="herb-id">PUID: <%= herbid %></div>
                                <div class="herb-name"><%= hername %></div>
                                <div class="herb-meta">
                                    <div class="meta-item">
                                        <span class="meta-label">Quantity</span>
                                        <span class="meta-value"><%= quantity %></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Harvest Date</span>
                                        <span class="meta-value"><%= harvestdate %></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Harvest Time</span>
                                        <span class="meta-value"><%= harvesttime %></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Location</span>
                                        <span class="meta-value">
                                            <% if (latitude != null && !latitude.isEmpty() && longitude != null && !longitude.isEmpty()) { %>
                                                <span title="<%= latitude %>, <%= longitude %>">
                                                    Link
                                                    <% if (!mapsLink.isEmpty()) { %>
                                                        <a href="<%= mapsLink %>" target="_blank" class="map-link" onclick="event.stopPropagation();">
                                                            <i class="fas fa-external-link-alt"></i>
                                                        </a>
                                                    <% } %>
                                                </span>
                                            <% } else { %>
                                                N/A
                                            <% } %>
                                        </span>
                                    </div>
                                </div>
                                <% if (details != null && !details.isEmpty()) { %>
                                    <div style="text-align:left;font-size:0.9rem;color:var(--light-green);margin-top:10px;padding:10px;background:var(--leaf-light);border-radius:8px;max-height:60px;overflow:auto;">
                                        <strong>Details:</strong> <%= details.length() > 80 ? details.substring(0, 80) + "..." : details %>
                                    </div>
                                <% } %>
                                <% if (labResult != null && !labResult.isEmpty()) { %>
                                    <div style="text-align:left;font-size:0.9rem;color:var(--secondary-green);margin-top:10px;padding:10px;background:var(--leaf-light);border-radius:8px;">
                                        <strong>Lab Result:</strong> <%= labResult %>
                                    </div>
                                <% } %>
                            </div>
                            <div class="flip-hint" onclick="event.stopPropagation(); flipCard(this.closest('.herb-card'))">
                                <i class="fas fa-sync-alt"></i>
                                Click to view QR Code
                            </div>
                        </div>
                        <!-- Flip button on front -->
                        <button class="flip-btn" onclick="event.stopPropagation(); flipCard(this.closest('.herb-card'))">
                            <i class="fas fa-sync-alt"></i>
                        </button>
                    </div>
                    
                    <!-- Back of Card - Shows QR Code -->
                    <div class="card-back">
                        <div class="herb-details-container">
                            <h3><i class="fas fa-qrcode"></i> Herb QR Code</h3>
                            <div class="detail-row">
                                <span class="detail-label">Herb ID:</span>
                                <span class="detail-value">#<%= herbid %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Herb Name:</span>
                                <span class="detail-value"><%= hername %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Batch ID:</span>
                                <span class="detail-value"><%= batchid %></span>
                            </div>
                            
                            <% if (labResult != null && !labResult.isEmpty()) { %>
                            <div class="detail-row">
                                <span class="detail-label">Process Result:</span>
                                <span class="detail-value"><%= labResult %></span>
                            </div>
                            <% } %>
                            
                            <!-- QR Code Display -->
                            <div class="qr-container">
                                <% if (qrFound && !qrImageBase64.isEmpty()) { %>
                                    <img src="data:image/png;base64,<%= qrImageBase64 %>" 
                                         class="qr-image" 
                                         alt="QR Code for <%= hername %>"
                                         onerror="handleQRError(this, '<%= herbid %>')">
                                <% } else { %>
                                    <div class="qr-placeholder">
                                        <i class="fas fa-qrcode" style="font-size:40px;margin-bottom:10px;"></i>
                                        <small>QR Code Not Available</small>
                                    </div>
                                <% } %>
                            </div>
                        </div>
                        
                        <a href="startmanufacturing.jsp?herbId=<%= herbid %>&batchId=<%= batchid %>&herbName=<%= java.net.URLEncoder.encode(hername, "UTF-8") %>" class="primary-btn">
                            <i class="fas fa-play-circle"></i>
                            Start Processing
                        </a>
                        <div class="flip-hint" style="color: rgba(255,255,255,0.8); margin-top: 20px;" onclick="event.stopPropagation(); flipCard(this.closest('.herb-card'))">
                            <i class="fas fa-sync-alt"></i>
                            Click to view herb details
                        </div>
                        <!-- Flip button on back -->
                        <button class="flip-btn" onclick="event.stopPropagation(); flipCard(this.closest('.herb-card'))">
                            <i class="fas fa-sync-alt"></i>
                        </button>
                    </div>
                </div>
            </div>
            <%
                    }
                    
                    if (!hasHerbs) {
            %>
            <div class="empty-state">
                <i class="fas fa-seedling"></i>
                <h3>No Manufacturing Requests</h3>
                <p>There are currently no herb batches waiting for manufacturing. Check back later for new processed herbs.</p>
                <button class="refresh-btn" onclick="window.location.href='customerhome.jsp'">
                    <i class="fas fa-arrow-left"></i>
                    Back to Dashboard
                </button>
            </div>
            <%
                    }
                    
                    if (rs != null) rs.close();
                    if (ps != null) ps.close();
                    if (con != null) con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            %>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer fade-in">
        <div class="footer-content">
            <p><span class="footer-brand">AyurTraceQR</span> | Manufacturing Module</p>
            <p>Ayurvedic Herb Manufacturing & Supply Chain Management System</p>
        </div>
    </footer>

    <script>
        // Mobile menu functionality
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const navLinks = document.getElementById('navLinks');

        mobileMenuBtn.addEventListener('click', () => {
            navLinks.classList.toggle('active');
            mobileMenuBtn.innerHTML = navLinks.classList.contains('active') 
                ? '<i class="ri-close-line"></i>' 
                : '<i class="ri-menu-line"></i>';
        });

        // Close mobile menu when clicking outside
        document.addEventListener('click', (event) => {
            if (!event.target.closest('.navbar') && navLinks.classList.contains('active')) {
                navLinks.classList.remove('active');
                mobileMenuBtn.innerHTML = '<i class="ri-menu-line"></i>';
            }
        });

        // Flip card function
        function flipCard(card) {
            card.classList.toggle('flipped');
        }

        // Card flip functionality - improved
        document.querySelectorAll('.herb-card').forEach(card => {
            // Click on card body (excluding buttons and links)
            card.addEventListener('click', function(e) {
                // Don't flip if clicking on buttons, links, or interactive elements
                if (e.target.closest('button') || 
                    e.target.closest('a') || 
                    e.target.closest('.primary-btn') || 
                    e.target.closest('.map-link') ||
                    e.target.closest('.flip-btn')) {
                    return;
                }
                this.classList.toggle('flipped');
            });
            
            // Add keyboard accessibility
            card.addEventListener('keydown', function(e) {
                if (e.key === 'Enter' || e.key === ' ') {
                    e.preventDefault();
                    this.classList.toggle('flipped');
                }
            });
            
            // Make card focusable for accessibility
            card.setAttribute('tabindex', '0');
        });

        // Search functionality
        const searchInput = document.getElementById('searchInput');
        
        function filterHerbs() {
            const searchTerm = searchInput.value.toLowerCase();
            
            document.querySelectorAll('.herb-card').forEach(card => {
                const id = card.dataset.id.toLowerCase();
                const name = card.dataset.name.toLowerCase();
                const description = card.dataset.details ? card.dataset.details.toLowerCase() : '';
                const farmer = card.dataset.farmer ? card.dataset.farmer.toLowerCase() : '';
                const batchid = card.dataset.batchid ? card.dataset.batchid.toLowerCase() : '';
                
                const matchesSearch = id.includes(searchTerm) || 
                                     name.includes(searchTerm) || 
                                     description.includes(searchTerm) ||
                                     farmer.includes(searchTerm) ||
                                     batchid.includes(searchTerm);
                
                if (matchesSearch) {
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
        }
        
        searchInput.addEventListener('input', filterHerbs);

        // Refresh button
        document.getElementById('refreshBtn').addEventListener('click', function() {
            this.classList.add('fa-spin');
            setTimeout(() => {
                location.reload();
            }, 500);
        });

        // Handle QR image errors
        function handleQRError(imgElement, herbId) {
            console.log('QR image failed to load for herb ' + herbId);
            imgElement.style.display = 'none';
            
            const card = imgElement.closest('.herb-card');
            const qrContainer = card.querySelector('.qr-container');
            
            if (qrContainer) {
                let placeholder = qrContainer.querySelector('.qr-placeholder');
                if (!placeholder) {
                    placeholder = document.createElement('div');
                    placeholder.className = 'qr-placeholder';
                    placeholder.innerHTML = `
                        <i class="fas fa-qrcode" style="font-size:40px;margin-bottom:10px;"></i>
                        <small>QR Code Load Error</small>
                    `;
                    imgElement.parentNode.appendChild(placeholder);
                }
                placeholder.style.display = 'flex';
            }
        }

        // Animation on load
        document.addEventListener('DOMContentLoaded', function() {
            const cards = document.querySelectorAll('.herb-card');
            cards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
            });
        });

        // Auto-close other cards when one is flipped
        document.addEventListener('click', function(e) {
            if (!e.target.closest('.herb-card')) {
                // Clicked outside of all cards - close all flipped cards
                document.querySelectorAll('.herb-card.flipped').forEach(card => {
                    card.classList.remove('flipped');
                });
            } else {
                // Clicked inside a card - close other flipped cards
                const clickedCard = e.target.closest('.herb-card');
                document.querySelectorAll('.herb-card.flipped').forEach(card => {
                    if (card !== clickedCard) {
                        card.classList.remove('flipped');
                    }
                });
            }
        });
    </script>
</body>
</html>