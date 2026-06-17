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
    <title>Processed Herbs | HerbTRACE Lab</title>
    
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
            background: linear-gradient(to right, var(--processor-purple), var(--success-green));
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
            border: 2px solid var(--processor-purple);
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
            background: var(--processor-purple);
            color: white;
            transform: translateX(-3px);
            box-shadow: 0 5px 15px rgba(155, 89, 182, 0.2);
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
            border-color: var(--processor-purple);
            box-shadow: 0 0 0 3px rgba(155, 89, 182, 0.1);
        }

        .search-box i {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--secondary-green);
            font-size: 1.2rem;
        }

        .refresh-btn {
            padding: 16px 25px;
            background: linear-gradient(135deg, var(--processor-purple), var(--secondary-green));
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
            box-shadow: 0 5px 15px rgba(155, 89, 182, 0.3);
        }

        .refresh-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(155, 89, 182, 0.4);
            background: linear-gradient(135deg, var(--secondary-green), var(--processor-purple));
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

        .stat-icon.processed {
            background: linear-gradient(135deg, var(--success-green), var(--secondary-green));
        }

        .stat-icon.testing {
            background: linear-gradient(135deg, var(--lab-blue), #2980b9);
        }

        .stat-icon.pending {
            background: linear-gradient(135deg, var(--warning-orange), #e67e22);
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

        /* Table Container */
        .table-container {
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            margin-bottom: 40px;
            overflow: hidden;
        }

        .table-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            padding-bottom: 20px;
            border-bottom: 2px solid var(--leaf-light);
        }

        .table-header h2 {
            color: var(--primary-green);
            font-size: 1.5rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .table-wrapper {
            overflow-x: auto;
            border-radius: 15px;
            border: 1px solid var(--leaf-light);
        }

        .herbs-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1200px;
        }

        .herbs-table thead {
            background: linear-gradient(135deg, var(--processor-purple), var(--secondary-green));
        }

        .herbs-table th {
            padding: 20px;
            color: white;
            font-weight: 600;
            text-align: left;
            border: none;
            position: relative;
            font-size: 1rem;
        }

        .herbs-table th:after {
            content: '';
            position: absolute;
            right: 0;
            top: 25%;
            height: 50%;
            width: 1px;
            background: rgba(255, 255, 255, 0.2);
        }

        .herbs-table th:last-child:after {
            display: none;
        }

        .herbs-table tbody tr {
            transition: all 0.3s ease;
            border-bottom: 1px solid var(--leaf-light);
        }

        .herbs-table tbody tr:hover {
            background: rgba(74, 124, 89, 0.05);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.1);
        }

        .herbs-table td {
            padding: 20px;
            color: var(--dark-green);
            border: none;
            vertical-align: middle;
            font-size: 0.95rem;
        }

        .herb-image-cell {
            text-align: center;
        }

        .herb-image {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 12px;
            border: 2px solid var(--leaf-light);
            transition: transform 0.3s ease;
            background: var(--leaf-light);
        }

        .herb-image:hover {
            transform: scale(1.1);
        }

        .no-image {
            width: 80px;
            height: 80px;
            background: var(--leaf-light);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--secondary-green);
            font-size: 1.5rem;
            border: 2px solid var(--leaf-light);
        }

        .herb-name {
            color: var(--primary-green);
            font-weight: 600;
            font-size: 1.1rem;
        }

        .herb-id {
            font-family: 'Courier New', monospace;
            color: var(--light-green);
            font-size: 0.9rem;
        }

        .test-badge {
            display: inline-block;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            color: white;
            margin: 5px;
        }

        .test-completed {
            background: linear-gradient(135deg, var(--success-green), var(--secondary-green));
        }

        .test-pending {
            background: linear-gradient(135deg, var(--warning-orange), #e67e22);
        }

        .action-btn {
            padding: 10px 20px;
            background: linear-gradient(135deg, var(--processor-purple), var(--secondary-green));
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
            box-shadow: 0 5px 15px rgba(155, 89, 182, 0.2);
        }

        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(155, 89, 182, 0.3);
            background: linear-gradient(135deg, var(--secondary-green), var(--processor-purple));
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 80px 20px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            margin-bottom: 40px;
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
            
            .stats-container {
                grid-template-columns: 1fr;
            }
            
            .table-header {
                flex-direction: column;
                gap: 15px;
                align-items: stretch;
            }
        }

        @media (max-width: 480px) {
            .container {
                padding: 10px;
            }
            
            .header {
                padding: 20px;
            }
            
            .table-container {
                padding: 15px;
            }
            
            .herbs-table th,
            .herbs-table td {
                padding: 15px 10px;
                font-size: 0.9rem;
            }
            
            .action-btn {
                padding: 8px 15px;
                font-size: 0.8rem;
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
                    <h1><i class="fas fa-flask"></i> Tested Herbs</h1>
                    <p>Review and forward tested herbs to processing units with detailed test results</p>
                </div>
                <div style="width: 120px;"></div>
            </div>
        </div>

        <!-- Search Section -->
        <div class="search-section">
            <div class="search-container">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Search processed herbs by ID, name, or batch...">
                </div>
                <button class="refresh-btn" onclick="window.location.reload()">
                    <i class="fas fa-sync-alt"></i> Refresh List
                </button>
            </div>
        </div>

        <!-- Stats Cards -->
        <div class="stats-container">
            <%
                int totalHerbs = 0;
                try {
                    HttpSession s = request.getSession();
                    String labName = (String) s.getAttribute("name");
                    String labEmail = (String) s.getAttribute("email");
                    
                    Connection con = dbconn.create();
                    
                   
                    PreparedStatement psCount = con.prepareStatement(
                        "SELECT COUNT(*) as total FROM `herbtrace`.`herbs` WHERE lab_name=? AND lab_email=?");
                    psCount.setString(1, labName);
                    psCount.setString(2, labEmail);
                    ResultSet rsCount = psCount.executeQuery();
                    
                    if (rsCount.next()) {
                        totalHerbs = rsCount.getInt("total");
                    }
                    rsCount.close();
                    psCount.close();
                    
                    con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            %>
            <div class="stat-card">
                <div class="stat-icon processed">
                    <i class="fas fa-check-circle"></i>
                </div>
                <div class="stat-content">
                    <h3 id="totalHerbs"><%= totalHerbs %></h3>
                    <p>Total Tested Herbs</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon testing">
                    <i class="fas fa-vial"></i>
                </div>
                <div class="stat-content">
                    <h3 id="testedHerbs">0</h3>
                    <p>Successfully Tested</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon pending">
                    <i class="fas fa-clock"></i>
                </div>
                <div class="stat-content">
                    <h3 id="pendingForward">0</h3>
                    <p>Pending Forward</p>
                </div>
            </div>
        </div>

        <!-- Table Container -->
        <div class="table-container">
            <div class="table-header">
                <h2><i class="fas fa-list"></i> Tested Herb Collections</h2>
                <div class="table-info">
                    <span style="color: var(--light-green); font-size: 0.9rem;">
                        Showing <span id="visibleCount">0</span> of <%= totalHerbs %> herbs
                    </span>
                </div>
            </div>
            
            <%
                int productCount = 0;
                int testedCount = 0;
                int pendingCount = 0;
                boolean hasHerbs = false;
                
                try {
                    HttpSession s = request.getSession();
                    String name = (String) s.getAttribute("name");
                    String email = (String) s.getAttribute("email");
                    
                    Connection con = dbconn.create();
                    PreparedStatement ps = con.prepareStatement(
                        "SELECT * FROM `herbtrace`.`herbs` WHERE lab_name=? AND lab_email=? AND process_status=?");
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, "");
                    ResultSet rs = ps.executeQuery();
                    
                    if (rs.isBeforeFirst()) {
                        hasHerbs = true;
            %>
            <div class="table-wrapper">
                <table class="herbs-table" id="herbsTable">
                    <thead>
                        <tr>
                            <th><i class="fas fa-image"></i> Image</th>
                            <th><i class="fas fa-hashtag"></i> Batch ID</th>
                            <th><i class="fas fa-fingerprint"></i> Herb ID</th>
                            <th><i class="fas fa-tag"></i> Herb Name</th>
                            <th><i class="fas fa-vial"></i> Test 1</th>
                            <th><i class="fas fa-vial"></i> Test 2</th>
                            <th><i class="fas fa-vial"></i> Test 3</th>
                            <th><i class="fas fa-vial"></i> Test 4</th>
                            <th><i class="fas fa-file-medical"></i> Remarks</th>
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
                                String test1 = rs.getString(25);
                                String test2 = rs.getString(26);
                                String test3 = rs.getString(27);
                                String test4 = rs.getString(28);
                                String remarks = rs.getString(29);
                                String quantity = rs.getString(30);
                                
                                // Check test statuses
                                boolean isTested = (test1 != null && !test1.isEmpty()) ||
                                                  (test2 != null && !test2.isEmpty()) ||
                                                  (test3 != null && !test3.isEmpty()) ||
                                                  (test4 != null && !test4.isEmpty());
                                
                                if (isTested) testedCount++;
                                else pendingCount++;
                                
                                // Get image
                                String imageBase64 = "";
                                Blob blob = rs.getBlob("file");
                                if (blob != null) {
                                    byte[] imageBytes = blob.getBytes(1, (int) blob.length());
                                    imageBase64 = Base64.getEncoder().encodeToString(imageBytes);
                                }
                                
                                // Trim remarks if too long
                                if (remarks != null && remarks.length() > 50) {
                                    remarks = remarks.substring(0, 50) + "...";
                                }
                        %>
                        <tr class="herb-row" data-id="<%= herbid %>" data-name="<%= hername %>" 
                            data-batch="<%= batchid %>" data-test1="<%= test1 != null ? test1 : "" %>"
                            data-test2="<%= test2 != null ? test2 : "" %>"
                            data-test3="<%= test3 != null ? test3 : "" %>"
                            data-test4="<%= test4 != null ? test4 : "" %>">
                            <td class="herb-image-cell">
                                <% if (!imageBase64.isEmpty()) { %>
                                    <img src="data:image/jpeg;base64,<%= imageBase64 %>"
                                         alt="Herb Image"
                                         class="herb-image"
                                         onerror="this.onerror=null; this.parentElement.innerHTML='<div class=\"no-image\"><i class=\"fas fa-leaf\"></i></div>
                                <% } else { %>
                                    <div class="no-image">
                                        <i class="fas fa-leaf"></i>
                                    </div>
                                <% } %>
                            </td>
                            <td>
                                <div class="herb-name"><%= batchid %></div>
                            </td>
                            <td>
                                <div class="herb-id">#<%= herbid %></div>
                            </td>
                            <td>
                                <span class="herb-name"><%= hername %></span>
                            </td>
                            <td>
                                <% if (test1 != null && !test1.isEmpty()) { %>
                                    <span class="test-badge test-completed">
                                        <i class="fas fa-check"></i> Done
                                    </span>
                                <% } else { %>
                                    <span class="test-badge test-pending">
                                        <i class="fas fa-clock"></i> Pending
                                    </span>
                                <% } %>
                            </td>
                            <td>
                                <% if (test2 != null && !test2.isEmpty()) { %>
                                    <span class="test-badge test-completed">
                                        <i class="fas fa-check"></i> Done
                                    </span>
                                <% } else { %>
                                    <span class="test-badge test-pending">
                                        <i class="fas fa-clock"></i> Pending
                                    </span>
                                <% } %>
                            </td>
                            <td>
                                <% if (test3 != null && !test3.isEmpty()) { %>
                                    <span class="test-badge test-completed">
                                        <i class="fas fa-check"></i> Done
                                    </span>
                                <% } else { %>
                                    <span class="test-badge test-pending">
                                        <i class="fas fa-clock"></i> Pending
                                    </span>
                                <% } %>
                            </td>
                            <td>
                                <% if (test4 != null && !test4.isEmpty()) { %>
                                    <span class="test-badge test-completed">
                                        <i class="fas fa-check"></i> Done
                                    </span>
                                <% } else { %>
                                    <span class="test-badge test-pending">
                                        <i class="fas fa-clock"></i> Pending
                                    </span>
                                <% } %>
                            </td>
                            <td>
                                <%= remarks != null ? remarks : "No remarks" %>
                            </td>
                            <td>
                                <a href="processordetails.jsp?PUID=<%= herbid %>" class="action-btn">
                                    <i class="fas fa-share-alt"></i> Forward to Processor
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
            <%
                    } else {
                        hasHerbs = false;
                    }
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            %>
            
            <% if (!hasHerbs) { %>
            <div class="empty-state">
                <i class="fas fa-flask"></i>
                <h3>No Processed Herbs Found</h3>
                <p>You haven't processed any herbs yet. Start by testing incoming herb collections in the lab dashboard.</p>
                <a href="labhome.jsp" class="action-btn" style="padding: 12px 30px; font-size: 1rem;">
                    <i class="fas fa-arrow-left"></i> Go to Lab Dashboard
                </a>
            </div>
            <% } %>
        </div>
    </div>

    <script>
        // Update stats
        document.addEventListener('DOMContentLoaded', function() {
            const totalHerbs = <%= totalHerbs %>;
            const testedCount = <%= testedCount %>;
            const pendingCount = <%= pendingCount %>;
            
            document.getElementById('testedHerbs').textContent = testedCount;
            document.getElementById('pendingForward').textContent = pendingCount;
            document.getElementById('visibleCount').textContent = <%= productCount %>;
            
            // Filter functionality
            const searchInput = document.getElementById('searchInput');
            searchInput.addEventListener('input', filterHerbs);
            
            // Add animation to table rows
            const rows = document.querySelectorAll('.herb-row');
            rows.forEach((row, index) => {
                row.style.animationDelay = `${index * 0.05}s`;
            });
        });
        
        function filterHerbs() {
            const searchTerm = searchInput.value.toLowerCase();
            const rows = document.querySelectorAll('.herb-row');
            let visibleCount = 0;
            
            rows.forEach(row => {
                const herbId = row.dataset.id.toLowerCase();
                const herbName = row.dataset.name.toLowerCase();
                const batchId = row.dataset.batch.toLowerCase();
                const test1 = row.dataset.test1.toLowerCase();
                const test2 = row.dataset.test2.toLowerCase();
                const test3 = row.dataset.test3.toLowerCase();
                const test4 = row.dataset.test4.toLowerCase();
                
                const matchesSearch = herbId.includes(searchTerm) || 
                                     herbName.includes(searchTerm) || 
                                     batchId.includes(searchTerm) ||
                                     test1.includes(searchTerm) ||
                                     test2.includes(searchTerm) ||
                                     test3.includes(searchTerm) ||
                                     test4.includes(searchTerm);
                
                if (matchesSearch || searchTerm === '') {
                    row.style.display = '';
                    visibleCount++;
                } else {
                    row.style.display = 'none';
                }
            });
            
            // Update visible count
            document.getElementById('visibleCount').textContent = visibleCount;
        }
        
        // Auto-refresh every 2 minutes
        // setInterval(() => {
        //     const refreshBtn = document.querySelector('.refresh-btn');
        //     refreshBtn.innerHTML = '<i class="fas fa-sync-alt fa-spin"></i> Refreshing...';
        //     setTimeout(() => location.reload(), 1000);
        // }, 120000);
    </script>
</body>
</html>