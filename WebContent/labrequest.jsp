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
    <title>Laboratory Testing Requests | HerbTRACE</title>
    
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
            --lab-blue: #3498db;
            --warning-orange: #f39c12;
            --success-green: #27ae60;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background-color: #f9fdf8;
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
            margin-bottom: 40px;
            padding: 35px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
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
            background: linear-gradient(to right, var(--lab-blue), var(--secondary-green));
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
            border: 2px solid var(--secondary-green);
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
            background: var(--secondary-green);
            color: white;
            transform: translateX(-3px);
            box-shadow: 0 5px 15px rgba(74, 124, 89, 0.2);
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
            background: #f9fdf8;
            color: var(--dark-green);
        }

        .search-box input:focus {
            outline: none;
            border-color: var(--lab-blue);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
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
            background: #f9fdf8;
            color: var(--primary-green);
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .filter-select:focus {
            outline: none;
            border-color: var(--lab-blue);
        }

        .refresh-btn {
            padding: 16px 25px;
            background: linear-gradient(135deg, var(--lab-blue), var(--secondary-green));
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
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.3);
        }

        .refresh-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(52, 152, 219, 0.4);
            background: linear-gradient(135deg, var(--secondary-green), var(--lab-blue));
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
            height: 500px;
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

        .herb-card:hover .card-inner {
            transform: rotateY(10deg);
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
            background: linear-gradient(135deg, var(--lab-blue), var(--secondary-green));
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
            height: 250px;
            overflow: hidden;
            position: relative;
            background: linear-gradient(135deg, var(--leaf-light), white);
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
            background: var(--lab-blue);
            color: white;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            box-shadow: 0 3px 10px rgba(52, 152, 219, 0.3);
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

        .status-pending {
            background: linear-gradient(135deg, var(--warning-orange), #e67e22);
        }

        .status-testing {
            background: linear-gradient(135deg, var(--lab-blue), #2980b9);
        }

        .herb-info {
            padding: 25px;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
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
        }

        .meta-label {
            font-size: 0.8rem;
            color: var(--light-green);
        }

        .meta-value {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--primary-green);
        }

        .flip-hint {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: var(--lab-blue);
            font-weight: 600;
            margin-top: 10px;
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
        }

        .herb-details-container h3 {
            font-size: 1.3rem;
            margin-bottom: 15px;
            color: white;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding-bottom: 10px;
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
            margin-top: 15px;
            text-align: center;
        }

        .qr-container h4 {
            color: white;
            margin-bottom: 10px;
            font-size: 1.1rem;
        }

        .qr-image {
            width: 150px;
            height: 150px;
            object-fit: contain;
            background: white;
            padding: 10px;
            border-radius: 10px;
            margin: 0 auto;
            border: 2px solid white;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .qr-placeholder {
            width: 150px;
            height: 150px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
            color: rgba(255, 255, 255, 0.7);
            border: 2px dashed rgba(255, 255, 255, 0.3);
        }

        .test-btn {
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
        }

        .test-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(255, 255, 255, 0.3);
            background: var(--leaf-light);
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
            
            .herb-card {
                height: 450px;
            }
        }

        @media (max-width: 480px) {
            .container {
                padding: 10px;
            }
            
            .header {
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
        }
    </style>
</head>
<body>
    <div class="container fade-in">
        <!-- Header -->
        <div class="header">
            <div class="header-content">
                <a href="labhome.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i>
                    Back to Lab Dashboard
                </a>
                <div>
                    <h1><i class="fas fa-vial"></i> Herb Testing Requests</h1>
                    <p>Review, authenticate, and conduct quality testing for incoming Ayurvedic herb batches</p>
                </div>
                <div style="width: 120px;"></div>
            </div>
        </div>

        <!-- Search Section -->
        <div class="search-section">
            <div class="search-container">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Search herbs by ID, name, or category...">
                </div>
                <select class="filter-select" id="categoryFilter">
                    <option value="">All Categories</option>
                    <option value="Roots">Roots</option>
                    <option value="Leaves">Leaves</option>
                    <option value="Seeds">Seeds</option>
                    <option value="Bark">Bark</option>
                    <option value="Flowers">Flowers</option>
                    <option value="Fruits">Fruits</option>
                </select>
                <button class="refresh-btn" id="refreshBtn">
                    <i class="fas fa-sync-alt"></i> Refresh
                </button>
            </div>
        </div>

       
        <div class="herbs-grid" id="herbsGrid">
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                boolean hasHerbs = false;

                try {
                    HttpSession s = request.getSession();
                    String labName = (String) s.getAttribute("name");
                    String labEmail = (String) s.getAttribute("email");
                    
                    con = dbconn.create();
                    
                  
                    ps = con.prepareStatement("SELECT * FROM `herbtrace`.`herbs` WHERE lab_name=? AND lab_email=? AND lab_status=?");
                    ps.setString(1, labName);
                    ps.setString(2, labEmail);
                    ps.setString(3, "Forwarded");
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
                        
                        // Get QR code based on PUID (herbid)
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
                                
                                // Try string column
                                if (!qrFound) {
                                    try {
                                        String qrText = rsQr.getString("qr_data");
                                        if (qrText != null && qrText.startsWith("data:image")) {
                                            qrImageBase64 = qrText.substring(qrText.indexOf(",") + 1);
                                            qrFound = true;
                                        }
                                    } catch (Exception e) {
                                        // Skip
                                    }
                                }
                            }
                        } catch (SQLException e) {
                            e.printStackTrace();
                        } finally {
                            if (rsQr != null) rsQr.close();
                            if (psQr != null) psQr.close();
                        }
                        
                        // Determine status
                        String status = rs.getString("lab_status");
                        String statusClass = "status-pending";
                        String statusText = "Pending Testing";
            %>
            <div class="herb-card" data-id="<%= herbid %>" data-name="<%= hername %>" 
                 data-category="<%= details != null && details.length() > 50 ? details.substring(0, 50) : details %>"
                 data-quantity="<%= quantity %>" 
                 data-latitude="<%= latitude %>" data-longitude="<%= longitude %>"
                 data-harvestdate="<%= harvestdate %>" data-harvesttime="<%= harvesttime %>"
                 data-details="<%= details %>" data-farmer="<%= farmerName %>">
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
                                    <i class="fas fa-leaf" style="font-size:60px;color:var(--secondary-green);"></i>
                                </div>
                            <% } %>
                            <div class="herb-badge">
                                Batch: <%= batchid %>
                            </div>
                            <div class="status-badge <%= statusClass %>">
                                <%= statusText %>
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
                                    <div style="text-align:left;font-size:0.9rem;color:var(--light-green);margin-top:10px;padding:10px;background:var(--leaf-light);border-radius:8px;max-height:60px;overflow:hidden;">
                                        <strong>Details:</strong> <%= details.length() > 80 ? details.substring(0, 80) + "..." : details %>
                                    </div>
                                <% } %>
                            </div>
                            <div class="flip-hint">
                                <i class="fas fa-sync-alt"></i>
                                Click to view QR Code
                            </div>
                        </div>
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
                        
                        <button class="test-btn" onclick="window.location.href='labtesting.jsp?herbId=<%= herbid %>&batchId=<%= batchid %>&herbName=<%= java.net.URLEncoder.encode(hername, "UTF-8") %>'">
                            <i class="fas fa-vial"></i>
                            Start Testing
                        </button>
                        <div class="flip-hint" style="color: rgba(255,255,255,0.8); margin-top: 20px;">
                            <i class="fas fa-sync-alt"></i>
                            Click to view herb details
                        </div>
                    </div>
                </div>
            </div>
            <%
                    }
                    
                    if (!hasHerbs) {
            %>
            <div class="empty-state">
                <i class="fas fa-seedling"></i>
                <h3>No Herb Testing Requests</h3>
                <p>There are currently no herb batches waiting for laboratory testing. Check back later for new submissions.</p>
                <button class="refresh-btn" onclick="window.location.href='labhome.jsp'">
                    <i class="fas fa-arrow-left"></i>
                    Back to Lab Dashboard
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

    <script>
        // Card flip functionality
        document.querySelectorAll('.herb-card').forEach(card => {
            card.addEventListener('click', function(e) {
                // Don't flip if clicking the test button or map link
                if (e.target.closest('.test-btn') || e.target.closest('.map-link')) {
                    return;
                }
                this.classList.toggle('flipped');
            });
        });

        // Search and filter functionality
        const searchInput = document.getElementById('searchInput');
        const categoryFilter = document.getElementById('categoryFilter');
        
        function filterHerbs() {
            const searchTerm = searchInput.value.toLowerCase();
            const selectedCategory = categoryFilter.value;
            
            document.querySelectorAll('.herb-card').forEach(card => {
                const id = card.dataset.id.toLowerCase();
                const name = card.dataset.name.toLowerCase();
                const description = card.dataset.details ? card.dataset.details.toLowerCase() : '';
                const farmer = card.dataset.farmer ? card.dataset.farmer.toLowerCase() : '';
                
                const matchesSearch = id.includes(searchTerm) || 
                                     name.includes(searchTerm) || 
                                     description.includes(searchTerm) ||
                                     farmer.includes(searchTerm);
                
                const matchesCategory = !selectedCategory || description.includes(selectedCategory.toLowerCase());
                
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
        }
        
        searchInput.addEventListener('input', filterHerbs);
        categoryFilter.addEventListener('change', filterHerbs);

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

        // Keyboard shortcuts
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                // Close any open modals if implemented
            }
            if (e.key === 'f' && e.ctrlKey) {
                e.preventDefault();
                searchInput.focus();
            }
        });

        // Animation on load
        document.addEventListener('DOMContentLoaded', function() {
            const cards = document.querySelectorAll('.herb-card');
            cards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
            });
        });

        // Auto-refresh every 5 minutes (optional)
        // setInterval(function() {
        //     const refreshBtn = document.getElementById('refreshBtn');
        //     refreshBtn.innerHTML = '<i class="fas fa-sync-alt fa-spin"></i> Auto-refreshing...';
        //     setTimeout(() => {
        //         location.reload();
        //     }, 1000);
        // }, 300000); // 5 minutes
    </script>
</body>
</html>