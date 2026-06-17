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
    <title>Tested Herbs | HerbTRACE Lab</title>
    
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
            --processor-purple: #9b59b6;
            --test-completed: #2ecc71;
            --test-pending: #e74c3c;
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
            margin-bottom: 30px;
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
            background: linear-gradient(to right, var(--success-green), var(--lab-blue));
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
            border: 2px solid var(--lab-blue);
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
            background: var(--lab-blue);
            color: white;
            transform: translateX(-3px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.2);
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

        /* Stats Cards */
        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 8px 25px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            display: flex;
            align-items: center;
            gap: 20px;
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }

        .stat-icon {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            color: white;
        }

        .stat-icon.total {
            background: linear-gradient(135deg, var(--lab-blue), #2980b9);
        }

        .stat-icon.tested {
            background: linear-gradient(135deg, var(--success-green), var(--secondary-green));
        }

        .stat-icon.pending {
            background: linear-gradient(135deg, var(--warning-orange), #e67e22);
        }

        .stat-icon.forwarded {
            background: linear-gradient(135deg, var(--processor-purple), #8e44ad);
        }

        .stat-content h3 {
            font-size: 2.2rem;
            color: var(--primary-green);
            margin-bottom: 5px;
            font-weight: 700;
        }

        .stat-content p {
            color: var(--light-green);
            font-size: 0.9rem;
            margin: 0;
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
            min-width: 200px;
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

        /* Tested Herbs Grid */
        .herbs-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(420px, 1fr));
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
            height: 220px;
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

        .status-tested {
            background: linear-gradient(135deg, var(--success-green), var(--secondary-green));
        }

        .status-pending {
            background: linear-gradient(135deg, var(--warning-orange), #e67e22);
        }

        .status-forwarded {
            background: linear-gradient(135deg, var(--processor-purple), #8e44ad);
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
            font-size: 1rem;
            font-weight: 600;
            color: var(--primary-green);
        }

        .test-results {
            text-align: left;
            margin-top: 15px;
            padding: 15px;
            background: var(--leaf-light);
            border-radius: 12px;
            border-left: 4px solid var(--lab-blue);
        }

        .test-results h4 {
            color: var(--primary-green);
            margin-bottom: 10px;
            font-size: 1rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .test-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            font-size: 0.9rem;
        }

        .test-name {
            color: var(--dark-green);
        }

        .test-status {
            font-weight: 600;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 0.8rem;
        }

        .status-pass {
            background: rgba(46, 204, 113, 0.2);
            color: var(--test-completed);
        }

        .status-fail {
            background: rgba(231, 76, 60, 0.2);
            color: var(--test-pending);
        }

        .flip-hint {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: var(--lab-blue);
            font-weight: 600;
            margin-top: 15px;
            font-size: 0.9rem;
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

        .qr-container {
            margin-top: 15px;
            text-align: center;
        }

        .qr-container h4 {
            color: white;
            margin-bottom: 10px;
            font-size: 1rem;
        }

        .qr-image {
            width: 140px;
            height: 140px;
            object-fit: contain;
            background: white;
            padding: 10px;
            border-radius: 10px;
            margin: 0 auto;
            border: 2px solid white;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .qr-placeholder {
            width: 140px;
            height: 140px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
            color: rgba(255, 255, 255, 0.7);
            border: 2px dashed rgba(255, 255, 255, 0.3);
        }

        .action-btn {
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

        .action-btn:hover {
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
                height: 500px;
            }
            
            .stats-container {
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
                    <h1><i class="fas fa-vial-circle-check"></i> Tested Herbs</h1>
                    <p>Review and manage all herbs that have been tested in your laboratory</p>
                </div>
                <div style="width: 120px;"></div>
            </div>
        </div>

        <!-- Stats Cards -->
        <div class="stats-container">
            <%
                int totalHerbs = 0;
                int testedHerbs = 0;
                int pendingForward = 0;
                int forwardedHerbs = 0;
                
                try {
                    HttpSession s = request.getSession();
                    String labName = (String) s.getAttribute("name");
                    String labEmail = (String) s.getAttribute("email");
                    
                    Connection con = dbconn.create();
                    
                    // Count total herbs for this lab
                    PreparedStatement psTotal = con.prepareStatement(
                        "SELECT COUNT(*) as total FROM `herbtrace`.`herbs` WHERE lab_name=? AND lab_email=?");
                    psTotal.setString(1, labName);
                    psTotal.setString(2, labEmail);
                    ResultSet rsTotal = psTotal.executeQuery();
                    if (rsTotal.next()) totalHerbs = rsTotal.getInt("total");
                    rsTotal.close();
                    
                    // Count tested herbs (all 4 tests completed)
                    PreparedStatement psTested = con.prepareStatement(
                        "SELECT COUNT(*) as tested FROM `herbtrace`.`herbs` WHERE lab_name=? AND lab_email=? " +
                        "AND test1 IS NOT NULL AND test2 IS NOT NULL AND test3 IS NOT NULL AND test4 IS NOT NULL");
                    psTested.setString(1, labName);
                    psTested.setString(2, labEmail);
                    ResultSet rsTested = psTested.executeQuery();
                    if (rsTested.next()) testedHerbs = rsTested.getInt("tested");
                    rsTested.close();
                    
                    // Count pending forward (tested but not forwarded)
                    PreparedStatement psPending = con.prepareStatement(
                        "SELECT COUNT(*) as pending FROM `herbtrace`.`herbs` WHERE lab_name=? AND lab_email=? " +
                        "AND test1 IS NOT NULL AND test2 IS NOT NULL AND test3 IS NOT NULL AND test4 IS NOT NULL " +
                        "AND lab_status='Tested'");
                    psPending.setString(1, labName);
                    psPending.setString(2, labEmail);
                    ResultSet rsPending = psPending.executeQuery();
                    if (rsPending.next()) pendingForward = rsPending.getInt("pending");
                    rsPending.close();
                    
                    // Count forwarded herbs
                    PreparedStatement psForwarded = con.prepareStatement(
                        "SELECT COUNT(*) as forwarded FROM `herbtrace`.`herbs` WHERE lab_name=? AND lab_email=? " +
                        "AND lab_status='Forwarded'");
                    psForwarded.setString(1, labName);
                    psForwarded.setString(2, labEmail);
                    ResultSet rsForwarded = psForwarded.executeQuery();
                    if (rsForwarded.next()) forwardedHerbs = rsForwarded.getInt("forwarded");
                    rsForwarded.close();
                    
                    con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            %>
            <div class="stat-card">
                <div class="stat-icon total">
                    <i class="fas fa-leaf"></i>
                </div>
                <div class="stat-content">
                    <h3 id="totalHerbs"><%= totalHerbs %></h3>
                    <p>Total Herbs in Lab</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon tested">
                    <i class="fas fa-vial"></i>
                </div>
                <div class="stat-content">
                    <h3 id="testedHerbs"><%= testedHerbs %></h3>
                    <p>Successfully Tested</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon pending">
                    <i class="fas fa-clock"></i>
                </div>
                <div class="stat-content">
                    <h3 id="pendingForward"><%= pendingForward %></h3>
                    <p>Pending Forward</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon forwarded">
                    <i class="fas fa-share-alt"></i>
                </div>
                <div class="stat-content">
                    <h3 id="forwardedHerbs"><%= forwardedHerbs %></h3>
                    <p>Forwarded to Processor</p>
                </div>
            </div>
        </div>

        <!-- Search Section -->
        <div class="search-section">
            <div class="search-container">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Search tested herbs by ID, name, or test results...">
                </div>
                <select class="filter-select" id="statusFilter">
                    <option value="">All Status</option>
                    <option value="tested">Tested</option>
                    <option value="pending">Pending Forward</option>
                    <option value="forwarded">Forwarded</option>
                </select>
                <button class="refresh-btn" id="refreshBtn">
                    <i class="fas fa-sync-alt"></i> Refresh
                </button>
            </div>
        </div>

        <!-- Tested Herbs Grid -->
        <div class="herbs-grid" id="herbsGrid">
            <%
                int herbCount = 0;
                int qrFoundCount = 0;
                boolean hasHerbs = false;
                
                try {
                    HttpSession s = request.getSession();
                    String name = (String) s.getAttribute("name");
                    String email = (String) s.getAttribute("email");
                    
                    Connection con = dbconn.create();
                    PreparedStatement ps = con.prepareStatement(
                        "SELECT * FROM `herbtrace`.`herbs` WHERE lab_name=? AND lab_email=? ORDER BY harvest_date DESC");
                    ps.setString(1, name);
                    ps.setString(2, email);
                    
                    ResultSet rs = ps.executeQuery();
                    
                    if(rs.isBeforeFirst()) {
                        hasHerbs = true;
                        
                        while (rs.next()) {
                            herbCount++;
                            
                            String batch_id = rs.getString("batch_id");
                            String uniqueId = rs.getString("uniqueId");
                            String herb_name = rs.getString("herb_name");
                            String test1 = rs.getString("test1");
                            String test2 = rs.getString("test2");
                            String test3 = rs.getString("test3");
                            String test4 = rs.getString("test4");
                            String remarks = rs.getString("remarks");
                            String harvest_date = rs.getString("harvest_date");
                            String harvest_time = rs.getString("harvest_time");
                            String harvest_quantity = rs.getString("harvest_quantity");
                            String lab_status = rs.getString("lab_status");
                            
                            // Determine status
                            String statusClass = "";
                            String statusText = "";
                            boolean isTested = (test1 != null && !test1.isEmpty()) &&
                                              (test2 != null && !test2.isEmpty()) &&
                                              (test3 != null && !test3.isEmpty()) &&
                                              (test4 != null && !test4.isEmpty());
                            
                            if (lab_status != null && lab_status.equals("Forwarded")) {
                                statusClass = "status-forwarded";
                                statusText = "Forwarded";
                            } else if (isTested) {
                                statusClass = "status-tested";
                                statusText = "Tested";
                            } else {
                                statusClass = "status-pending";
                                statusText = "In Testing";
                            }
                            
                            // Get image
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
                            
                            // Get QR code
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
                                // QR not found
                            }
            %>
            <div class="herb-card" data-id="<%= uniqueId %>" data-name="<%= herb_name %>" 
                 data-status="<%= statusText.toLowerCase() %>"
                 data-test1="<%= test1 != null ? test1 : "" %>"
                 data-test2="<%= test2 != null ? test2 : "" %>"
                 data-test3="<%= test3 != null ? test3 : "" %>"
                 data-test4="<%= test4 != null ? test4 : "" %>">
                <div class="card-inner">
                    <!-- Front of Card - Shows herb details and test results -->
                    <div class="card-front">
                        <div class="herb-image-container">
                            <% if (!imageBase64.isEmpty()) { %>
                                <img src="data:image/jpeg;base64,<%= imageBase64 %>" 
                                     class="herb-image" 
                                     alt="<%= herb_name %>"
                                     onerror="this.src='https://images.unsplash.com/photo-1597822738124-151fb72dcb79?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80'">
                            <% } else { %>
                                <div style="height:100%;display:flex;align-items:center;justify-content:center;background:var(--leaf-light);">
                                    <i class="fas fa-leaf" style="font-size:60px;color:var(--secondary-green);"></i>
                                </div>
                            <% } %>
                            <div class="herb-badge">
                                Batch: <%= batch_id %>
                            </div>
                            <div class="status-badge <%= statusClass %>">
                                <%= statusText %>
                            </div>
                        </div>
                        <div class="herb-info">
                            <div>
                                <div class="herb-id">PUID: <%= uniqueId %></div>
                                <div class="herb-name"><%= herb_name %></div>
                                
                                <div class="herb-meta">
                                    <div class="meta-item">
                                        <span class="meta-label">Quantity</span>
                                        <span class="meta-value"><%= harvest_quantity %></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Harvest Date</span>
                                        <span class="meta-value"><%= harvest_date %></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Harvest Time</span>
                                        <span class="meta-value"><%= harvest_time %></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Lab Status</span>
                                        <span class="meta-value"><%= statusText %></span>
                                    </div>
                                </div>
                                
                                <!-- Test Results Summary -->
                                <div class="test-results">
                                    <h4><i class="fas fa-vial"></i> Test Results</h4>
                                    <div class="test-item">
                                        <span class="test-name">Test 1:</span>
                                        <span class="test-status <%= test1 != null && !test1.isEmpty() ? "status-pass" : "status-fail" %>">
                                            <%= test1 != null && !test1.isEmpty() ? "Completed" : "Pending" %>
                                        </span>
                                    </div>
                                    <div class="test-item">
                                        <span class="test-name">Test 2:</span>
                                        <span class="test-status <%= test2 != null && !test2.isEmpty() ? "status-pass" : "status-fail" %>">
                                            <%= test2 != null && !test2.isEmpty() ? "Completed" : "Pending" %>
                                        </span>
                                    </div>
                                    <div class="test-item">
                                        <span class="test-name">Test 3:</span>
                                        <span class="test-status <%= test3 != null && !test3.isEmpty() ? "status-pass" : "status-fail" %>">
                                            <%= test3 != null && !test3.isEmpty() ? "Completed" : "Pending" %>
                                        </span>
                                    </div>
                                    <div class="test-item">
                                        <span class="test-name">Test 4:</span>
                                        <span class="test-status <%= test4 != null && !test4.isEmpty() ? "status-pass" : "status-fail" %>">
                                            <%= test4 != null && !test4.isEmpty() ? "Completed" : "Pending" %>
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
                    
                    <!-- Back of Card - Shows QR Code and forwarding options -->
                    <div class="card-back">
                        <div class="herb-details-container">
                            <h3><i class="fas fa-qrcode"></i> Herb QR Code</h3>
                            <div class="detail-row">
                                <span class="detail-label">Herb ID:</span>
                                <span class="detail-value">#<%= uniqueId %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Herb Name:</span>
                                <span class="detail-value"><%= herb_name %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Batch ID:</span>
                                <span class="detail-value"><%= batch_id %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Test Status:</span>
                                <span class="detail-value"><%= statusText %></span>
                            </div>
                            
                            <!-- QR Code Display -->
                            <div class="qr-container">
                                <% if (qrFound && !qrImageBase64.isEmpty()) { %>
                                    <img src="data:image/png;base64,<%= qrImageBase64 %>" 
                                         class="qr-image" 
                                         alt="QR Code for <%= herb_name %>"
                                         onerror="handleQRError(this, '<%= herbCount %>')">
                                <% } else { %>
                                    <div class="qr-placeholder">
                                        <i class="fas fa-qrcode" style="font-size:40px;margin-bottom:10px;"></i>
                                        <small>QR Code Not Available</small>
                                    </div>
                                <% } %>
                            </div>
                        </div>
                        
                        <%-- <% if (isTested && lab_status != null && !lab_status.equals("Forwarded")) { %>
                            <a href="processordet.jsp?PUID=<%= uniqueId %>" class="action-btn">
                                <i class="fas fa-share-alt"></i>
                                Forward to Processor
                            </a>
                        <% } else if (lab_status != null && lab_status.equals("Forwarded")) { %>
                            <div class="action-btn" style="background: var(--processor-purple); color: white; cursor: default;">
                                <i class="fas fa-check-circle"></i>
                                Already Forwarded
                            </div>
                        <% } else { %>
                            <a href="labtesting.jsp?herbId=<%= uniqueId %>&batchId=<%= batch_id %>&herbName=<%= java.net.URLEncoder.encode(herb_name, "UTF-8") %>" class="action-btn">
                                <i class="fas fa-vial"></i>
                                Continue Testing
                            </a>
                        <% } %> --%>
                        
                        <div class="flip-hint" style="color: rgba(255,255,255,0.8); margin-top: 20px;">
                            <i class="fas fa-sync-alt"></i>
                            Click to view herb details
                        </div>
                    </div>
                </div>
            </div>
            <%
                        }
                        rs.close();
                        ps.close();
                        con.close();
                    }
                    
                    if (!hasHerbs || herbCount == 0) {
            %>
            <div class="empty-state">
                <i class="fas fa-flask"></i>
                <h3>No Tested Herbs Found</h3>
                <p>There are currently no herbs in your laboratory. Start by accepting testing requests from the lab dashboard.</p>
                <a href="labhome.jsp" class="refresh-btn" style="text-decoration: none;">
                    <i class="fas fa-arrow-left"></i>
                    Go to Lab Dashboard
                </a>
            </div>
            <%
                    }
                    
                } catch (SQLException e) {
                    e.printStackTrace();
            %>
            <div class="empty-state">
                <i class="fas fa-exclamation-triangle"></i>
                <h3>Database Error</h3>
                <p>There was an error retrieving your tested herbs. Please try again later.</p>
                <button class="refresh-btn" onclick="window.location.reload()">
                    <i class="fas fa-redo"></i> Retry
                </button>
            </div>
            <%
                }
            %>
        </div>
    </div>

    <script>
        // Card flip functionality
        document.querySelectorAll('.herb-card').forEach(card => {
            card.addEventListener('click', function(e) {
                // Don't flip if clicking action buttons
                if (e.target.closest('.action-btn')) {
                    return;
                }
                this.classList.toggle('flipped');
            });
        });

        // Search and filter functionality
        const searchInput = document.getElementById('searchInput');
        const statusFilter = document.getElementById('statusFilter');
        
        function filterHerbs() {
            const searchTerm = searchInput.value.toLowerCase();
            const selectedStatus = statusFilter.value;
            
            document.querySelectorAll('.herb-card').forEach(card => {
                const id = card.dataset.id.toLowerCase();
                const name = card.dataset.name.toLowerCase();
                const status = card.dataset.status;
                const test1 = card.dataset.test1.toLowerCase();
                const test2 = card.dataset.test2.toLowerCase();
                const test3 = card.dataset.test3.toLowerCase();
                const test4 = card.dataset.test4.toLowerCase();
                
                const matchesSearch = id.includes(searchTerm) || 
                                     name.includes(searchTerm) || 
                                     test1.includes(searchTerm) ||
                                     test2.includes(searchTerm) ||
                                     test3.includes(searchTerm) ||
                                     test4.includes(searchTerm);
                
                const matchesStatus = !selectedStatus || status === selectedStatus;
                
                if (matchesSearch && matchesStatus) {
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
        statusFilter.addEventListener('change', filterHerbs);

        // Refresh button
        document.getElementById('refreshBtn').addEventListener('click', function() {
            this.classList.add('fa-spin');
            setTimeout(() => {
                location.reload();
            }, 500);
        });

        // Handle QR image errors
        function handleQRError(imgElement, herbCount) {
            console.log('QR image failed to load for herb ' + herbCount);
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

        // Auto-refresh every 3 minutes
        // setInterval(function() {
        //     const refreshBtn = document.getElementById('refreshBtn');
        //     refreshBtn.innerHTML = '<i class="fas fa-sync-alt fa-spin"></i> Auto-refreshing...';
        //     setTimeout(() => {
        //         location.reload();
        //     }, 1000);
        // }, 180000); // 3 minutes
    </script>
</body>
</html>