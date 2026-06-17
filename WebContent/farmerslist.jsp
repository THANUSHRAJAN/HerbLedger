<%@ page import="DBcon.dbconn" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Farmers List - HerbTRACE Admin</title>
    
  
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
  
   
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
   
   
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style type="text/css">
        :root {
            --primary-green: #2d5a27;
            --secondary-green: #4a7c59;
            --light-green: #8a9b69;
            --accent-gold: #c8a951;
            --earth-brown: #8b7355;
            --leaf-light: #e8f5e9;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f9fdf8 0%, #e8f5e9 100%);
            min-height: 100vh;
            color: #333;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
        }
        
        .admin-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }
        
       
        .page-header {
            background: linear-gradient(135deg, #1a3c16 0%, #2d5a27 100%);
            color: white;
            padding: 1.5rem 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.2);
            position: relative;
            overflow: hidden;
            border-bottom: 3px solid #8a9b69;
        }
        
        .page-header:before {
            content: '';
            position: absolute;
            top: 0;
            right: 0;
            width: 300px;
            height: 300px;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 50%;
            transform: translate(30%, -30%);
        }
        
        .header-content {
            position: relative;
            z-index: 1;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }
        
        .header-title h1 {
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .header-title p {
            opacity: 0.9;
            font-size: 1rem;
            color: #c8a951;
        }
        
        .header-actions {
            display: flex;
            gap: 15px;
            align-items: center;
        }
        
        .back-btn {
            background: rgba(255, 255, 255, 0.1);
            color: white;
            border: 1px solid rgba(200, 169, 81, 0.3);
            padding: 0.75rem 1.5rem;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
        }
        
        .back-btn:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(200, 169, 81, 0.2);
            color: white;
        }
        
     
        .search-section {
            background: white;
            padding: 1.5rem;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(45, 90, 39, 0.1);
            margin-bottom: 2rem;
            border: 1px solid #e8f5e9;
        }
        
        .search-container {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            align-items: center;
        }
        
        .search-box {
            flex: 1;
            min-width: 500px;
            position: relative;
        }
        
        .search-input {
            width: 100%;
            padding: 0.75rem 1rem 0.75rem 3.5rem;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #f8f9fa;
            color: #2d5a27;
        }
        
        .search-input:focus {
            outline: none;
            border-color: #4a7c59;
            box-shadow: 0 0 0 3px rgba(74, 124, 89, 0.2);
            background: white;
        }
        
        .search-icon {
            position: absolute;
            left: 1.2rem;
            top: 50%;
            transform: translateY(-50%);
            color: #4a7c59;
            font-size: 1.1rem;
        }
        
        .clear-btn {
            background: #e8f5e9;
            color: #2d5a27;
            border: 1px solid #8a9b69;
            padding: 0.75rem 1.5rem;
            border-radius: 12px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
            cursor: pointer;
            border: none;
        }
        
        .clear-btn:hover {
            background: #d4e8d4;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(74, 124, 89, 0.1);
        }
        
        
        .table-container {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.1);
            margin-bottom: 2rem;
            border: 1px solid #e8f5e9;
        }
        
        .table-header {
            background: linear-gradient(135deg, #2d5a27 0%, #4a7c59 100%);
            color: white;
            padding: 1.5rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            border-bottom: 3px solid #8a9b69;
        }
        
        .table-header h2 {
            font-size: 1.5rem;
            font-weight: 600;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .table-count {
            background: rgba(255, 255, 255, 0.15);
            padding: 0.5rem 1.2rem;
            border-radius: 20px;
            font-size: 0.9rem;
            border: 1px solid rgba(200, 169, 81, 0.3);
        }
        
       
        .farmers-table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .farmers-table thead {
            background: #e8f5e9;
        }
        
        .farmers-table th {
            padding: 1.2rem 1rem;
            text-align: left;
            font-weight: 600;
            color: #2d5a27;
            border-bottom: 2px solid #4a7c59;
            white-space: nowrap;
        }
        
        .farmers-table tbody tr {
            border-bottom: 1px solid #e9ecef;
            transition: background-color 0.2s ease;
        }
        
        .farmers-table tbody tr:hover {
            background-color: #f9fdf8;
        }
        
        .farmers-table td {
            padding: 1.2rem 1rem;
            vertical-align: middle;
            color: #495057;
        }
        
        .farmer-info {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .farmer-avatar {
            width: 48px;
            height: 48px;
            background: linear-gradient(135deg, #2d5a27 0%, #8a9b69 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 1.1rem;
            border: 2px solid #c8a951;
        }
        
        .farmer-details {
            flex: 1;
        }
        
        .farmer-name {
            font-weight: 600;
            color: #2d5a27;
            margin-bottom: 0.2rem;
        }
        
        .farmer-id {
            font-size: 0.85rem;
            color: #4a7c59;
            background: #e8f5e9;
            padding: 0.2rem 0.5rem;
            border-radius: 10px;
            display: inline-block;
        }
        
        .btn-view {
            padding: 0.6rem 1.2rem;
            border: none;
            border-radius: 8px;
            font-weight: 500;
            font-size: 0.85rem;
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            gap: 5px;
            text-decoration: none;
            background: #4a7c59;
            color: white;
        }
        
        .btn-view:hover {
            background: #3d6a4a;
            transform: translateY(-2px);
            box-shadow: 0 3px 10px rgba(74, 124, 89, 0.3);
        }
        
        .status-badge {
            padding: 0.4rem 0.8rem;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            display: inline-block;
            border: 1px solid;
        }
        
        .status-approved {
            background: #d4edda;
            color: #155724;
            border-color: #c3e6cb;
        }
        
        .status-pending {
            background: #fff3cd;
            color: #856404;
            border-color: #ffeaa7;
        }
        
        .status-rejected {
            background: #f8d7da;
            color: #721c24;
            border-color: #f5c6cb;
        }
        
        .herbs-specialized {
            font-size: 0.85rem;
            color: #4a7c59;
            margin-top: 0.3rem;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .herb-badge {
            background: #e8f5e9;
            color: #2d5a27;
            padding: 0.2rem 0.5rem;
            border-radius: 10px;
            font-size: 0.75rem;
            display: inline-block;
            margin-right: 0.3rem;
            margin-bottom: 0.2rem;
        }
        
        .sustainability-badge {
            background: #d4edda;
            color: #155724;
            padding: 0.2rem 0.5rem;
            border-radius: 10px;
            font-size: 0.75rem;
            display: inline-block;
            margin-top: 0.3rem;
        }
        
        .no-results {
            text-align: center;
            padding: 3rem;
            color: #7f8c8d;
        }
        
        .no-results i {
            font-size: 3rem;
            margin-bottom: 1rem;
            opacity: 0.5;
            color: #8a9b69;
        }
        
       
        .page-footer {
            text-align: center;
            padding: 2rem;
            color: #4a7c59;
            font-size: 0.9rem;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(45, 90, 39, 0.1);
            border: 1px solid #e8f5e9;
        }
        
       
        .modal-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.7);
            z-index: 1000;
            align-items: center;
            justify-content: center;
        }
        
        .modal-content {
            background: white;
            border-radius: 15px;
            max-width: 700px;
            width: 90%;
            max-height: 90vh;
            overflow-y: auto;
            border: 2px solid #8a9b69;
        }
        
        .modal-header {
            background: linear-gradient(135deg, #1a3c16 0%, #2d5a27 100%);
            color: white;
            padding: 1.5rem;
            border-radius: 15px 15px 0 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid #8a9b69;
        }
        
        .modal-body {
            padding: 1.5rem;
        }
        
        .modal-close {
            background: none;
            border: none;
            color: white;
            font-size: 1.5rem;
            cursor: pointer;
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: background-color 0.3s;
        }
        
        .modal-close:hover {
            background: rgba(255, 255, 255, 0.1);
        }
        
        .detail-item {
            display: flex;
            margin-bottom: 1rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid #e8f5e9;
        }
        
        .detail-label {
            font-weight: 600;
            color: #2d5a27;
            min-width: 180px;
        }
        
        .detail-value {
            color: #495057;
            flex: 1;
        }
        
        
        @media (max-width: 992px) {
            .farmers-table {
                display: block;
                overflow-x: auto;
            }
            
            .header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .header-actions {
                width: 100%;
                justify-content: center;
            }
            
            .search-box {
                min-width: 100%;
            }
        }
        
        @media (max-width: 768px) {
            .search-container {
                flex-direction: column;
                align-items: stretch;
            }
            
            .search-box {
                min-width: 100%;
            }
            
            .clear-btn {
                width: 100%;
                justify-content: center;
            }
            
            .farmers-table th,
            .farmers-table td {
                padding: 0.8rem 0.5rem;
            }
            
            .detail-item {
                flex-direction: column;
                gap: 0.5rem;
            }
            
            .detail-label {
                min-width: 100%;
            }
        }
        
        @media (max-width: 576px) {
            .admin-container {
                padding: 10px;
            }
            
            .page-header {
                padding: 1rem;
            }
            
            .header-title h1 {
                font-size: 1.8rem;
            }
        }
        
       
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .farmer-row {
            animation: fadeIn 0.3s ease forwards;
        }
        
        .search-highlight {
            background-color: #fff3cd;
            padding: 2px 4px;
            border-radius: 3px;
            color: #856404;
            font-weight: 600;
        }
        
       
        .leaf-decoration {
            position: absolute;
            opacity: 0.1;
            z-index: 0;
        }
        
        .leaf-1 {
            top: 20px;
            right: 5%;
            width: 120px;
            height: 120px;
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
            background-size: contain;
        }
    </style>
</head>
<body>
    
    <div class="leaf-decoration leaf-1"></div>
    
    <div class="admin-container">
       
        <header class="page-header">
            <div class="header-content">
                <div class="header-title">
                    <h1><i class="fas fa-seedling"></i> Farmers List</h1>
                    <p>View all approved Ayurvedic herb farmers in the system</p>
                </div>
                <div class="header-actions">
                    <a href="adminhome.jsp" class="back-btn">
                        <i class="fas fa-arrow-left"></i> Back to Dashboard
                    </a>
                </div>
            </div>
        </header>
        
        
        <div class="search-section">
            <div class="search-container">
                <div class="search-box">
                    <i class="fas fa-search search-icon"></i>
                    <input type="text" id="searchInput" class="search-input" 
                           placeholder="Search farmers by name, email, location, ID, herbs, or sustainability...">
                </div>
                <button class="clear-btn" id="clearSearch">
                    <i class="fas fa-times"></i> Clear Search
                </button>
            </div>
        </div>
        
        
        <div class="table-container">
            <div class="table-header">
                <h2><i class="fas fa-users"></i> Approved Farmers</h2>
                <div class="table-count">
                    <span id="tableCount">0</span> farmers found
                </div>
            </div>
            
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                int totalCount = 0;
                
                try {
                    con = dbconn.create();
                    
                    ps = con.prepareStatement("SELECT * FROM `herbtrace`.`farmer` WHERE status='Approved' ORDER BY id DESC");
                    rs = ps.executeQuery();
            %>
            
            <table class="farmers-table" id="farmersTable">
                <thead>
                    <tr>
                        <th>Farmer Details</th>
                        <th>Contact Information</th>
                        <th>Location & Herbs</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody id="tableBody">
                    <% 
                        int count = 0;
                        while (rs != null && rs.next()) { 
                        count++;
                        String name = rs.getString(2);
                        String email = rs.getString(3);
                        String mobile = rs.getString(5);
                        String location = rs.getString(9);
                        String id = rs.getString(1);
                       
                        
                     
                        
                        String[] nameParts = name.split(" ");
                        String initials = nameParts[0].substring(0, 1) + 
                                        (nameParts.length > 1 ? nameParts[1].substring(0, 1) : nameParts[0].substring(1, 2));
                    %>
                    <tr class="farmer-row" data-search="<%= name.toLowerCase() %> <%= email.toLowerCase() %> <%= location.toLowerCase() %> <%= id.toLowerCase() %>">
                        <td>
                            <div class="farmer-info">
                                <div class="farmer-avatar">
                                    <%= initials.toUpperCase() %>
                                </div>
                                <div class="farmer-details">
                                    <div class="farmer-name"><%= name %></div>
                                    <div class="farmer-id">ID: <%= id %></div>
                                </div>
                            </div>
                        </td>
                        <td>
                            <div><i class="fas fa-envelope text-primary"></i> <span class="farmer-email"><%= email %></span></div>
                            <div><i class="fas fa-phone text-success"></i> <span class="farmer-phone"><%= mobile %></span></div>
                            
                        </td>
                        <td>
                            <div><i class="fas fa-map-marker-alt text-danger"></i> <span class="farmer-location"><%= location %></span></div>
                            
                        </td>
                        <td>
                            <span class="status-badge status-approved">
                                <i class="fas fa-check-circle"></i> Approved
                            </span>
                        </td>
                        <td>
                            <a href="viewfarmerproof.jsp?id=<%= id %>" class="btn-view" title="View Farmer Details">
                                <i class="fas fa-eye"></i> View Details
                            </a>
                        </td>
                    </tr>
                    <% 
                        totalCount = count;
                        } 
                        
                        if (totalCount == 0) { 
                    %>
                    <tr id="noResultsRow">
                        <td colspan="5" class="no-results">
                            <i class="fas fa-seedling"></i>
                            <h4>No Farmers Found</h4>
                            <p>No approved farmers in the system yet</p>
                        </td>
                    </tr>
                    <% 
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    } finally {
                        try {
                            if (rs != null) rs.close();
                            if (ps != null) ps.close();
                            if (con != null) con.close();
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                    %>
                </tbody>
            </table>
        </div>
        
        
        <footer class="page-footer">
            <p>HerbTRACE - Ayurvedic Herb Supply Chain Management System</p>
            <p><i class="fas fa-leaf"></i> Blockchain-based Traceability | <i class="fas fa-seedling"></i> Sustainable Sourcing</p>
        </footer>
    </div>

   
    <div class="modal-overlay" id="farmerModal">
        <div class="modal-content">
            <div class="modal-header">
                <h3><i class="fas fa-user"></i> Farmer Details</h3>
                <button class="modal-close" id="closeModal">&times;</button>
            </div>
            <div class="modal-body" id="modalBody">
                
            </div>
        </div>
    </div>

   
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function() {
           
            const tableRows = document.querySelectorAll('.farmer-row');
            const searchInput = document.getElementById('searchInput');
            const clearSearchBtn = document.getElementById('clearSearch');
            const tableCount = document.getElementById('tableCount');
            const tableBody = document.getElementById('tableBody');
            const farmerModal = document.getElementById('farmerModal');
            const closeModal = document.getElementById('closeModal');
            const modalBody = document.getElementById('modalBody');
            
            
            tableCount.textContent = tableRows.length;
            
           
            const originalRowsHTML = tableBody.innerHTML;
            
           
            function filterTable() {
                const searchTerm = searchInput.value.toLowerCase().trim();
                let visibleCount = 0;
                
               
                tableRows.forEach(row => {
                    row.style.display = '';
                });
                
                
                const currentRows = document.querySelectorAll('.farmer-row');
                
                
                if (searchTerm !== '') {
                    currentRows.forEach(row => {
                        const searchData = row.getAttribute('data-search');
                        const matchesSearch = searchData.includes(searchTerm);
                        
                        if (!matchesSearch) {
                            row.style.display = 'none';
                        }
                    });
                }
                
                
                currentRows.forEach(row => {
                    if (row.style.display !== 'none') {
                        visibleCount++;
                    }
                });
                
               
                tableCount.textContent = visibleCount;
                
               
                const noResultsRow = document.getElementById('noResultsRow');
                const hasExistingNoResults = noResultsRow !== null;
                const existingNoResultsMsg = document.getElementById('noResultsMessage');
                
                if (visibleCount === 0 && tableRows.length > 0) {
                    if (!hasExistingNoResults && !existingNoResultsMsg) {
                        const tr = document.createElement('tr');
                        tr.id = 'noResultsMessage';
                        tr.innerHTML = `
                            <td colspan="5" class="no-results">
                                <i class="fas fa-search"></i>
                                <h4>No farmers found</h4>
                                <p>Try adjusting your search criteria</p>
                            </td>
                        `;
                        tableBody.appendChild(tr);
                    }
                } else {
                    
                    if (existingNoResultsMsg) {
                        existingNoResultsMsg.remove();
                    }
                }
                
                
                highlightSearchTerms(searchTerm);
            }
            
           
            function highlightSearchTerms(searchTerm) {
                if (searchTerm === '') {
                    
                    document.querySelectorAll('.search-highlight').forEach(highlight => {
                        const parent = highlight.parentNode;
                        parent.replaceChild(document.createTextNode(highlight.textContent), highlight);
                        parent.normalize();
                    });
                    return;
                }
                
               
                const visibleRows = document.querySelectorAll('.farmer-row:not([style*="display: none"])');
                visibleRows.forEach(row => {
                    const searchableElements = row.querySelectorAll('.farmer-name, .farmer-email, .farmer-phone, .farmer-location, .farmer-id, .herb-badge, .sustainability-badge');
                    
                    searchableElements.forEach(element => {
                        const originalText = element.textContent;
                        const lowerText = originalText.toLowerCase();
                        
                        if (lowerText.includes(searchTerm)) {
                            const regex = new RegExp(`(${searchTerm})`, 'gi');
                            const highlightedText = originalText.replace(regex, '<span class="search-highlight">$1</span>');
                            
                          
                            if (element.innerHTML !== highlightedText) {
                                element.innerHTML = highlightedText;
                            }
                        } else {
                           
                            const highlights = element.querySelectorAll('.search-highlight');
                            if (highlights.length > 0) {
                                element.innerHTML = originalText;
                            }
                        }
                    });
                });
            }
            
            
            function clearSearch() {
                searchInput.value = '';
                
                
                tableBody.innerHTML = originalRowsHTML;
                
               
                const rows = document.querySelectorAll('.farmer-row');
                tableCount.textContent = rows.length;
                
              
                document.querySelectorAll('.search-highlight').forEach(highlight => {
                    const parent = highlight.parentNode;
                    parent.replaceChild(document.createTextNode(highlight.textContent), highlight);
                    parent.normalize();
                });
                
               
                initializeRowClickListeners();
            }
            
           
            function showFarmerDetails(row) {
                const name = row.querySelector('.farmer-name').textContent;
                const email = row.querySelector('.farmer-email').textContent;
                const phone = row.querySelector('.farmer-phone').textContent;
                const location = row.querySelector('.farmer-location').textContent;
                const id = row.querySelector('.farmer-id').textContent.replace('ID: ', '');
                const date = row.querySelector('.farmer-date') ? row.querySelector('.farmer-date').textContent : 'Not available';
                
                
                const herbBadges = row.querySelectorAll('.herb-badge');
                const herbs = Array.from(herbBadges).map(badge => badge.textContent).join(', ');
                
              
                const sustainabilityBadge = row.querySelector('.sustainability-badge');
                const sustainability = sustainabilityBadge ? 'Yes (Certified)' : 'No';
                
               
                modalBody.innerHTML = `
                    
                    <div class="detail-item">
                        <div class="detail-label">Full Name:</div>
                        <div class="detail-value">${name}</div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Email Address:</div>
                        <div class="detail-value">${email}</div>
                    </div>
                    
        
                  
                    <div class="detail-item">
                        <div class="detail-label">Status:</div>
                        <div class="detail-value">
                            <span class="status-badge status-approved">
                                <i class="fas fa-check-circle"></i> Approved
                            </span>
                        </div>
                    </div>
                  
                `;
                
                farmerModal.style.display = 'flex';
            }
            
            
            function initializeRowClickListeners() {
                const rows = document.querySelectorAll('.farmer-row');
                
                rows.forEach(row => {
                    row.addEventListener('click', function(e) {
                        
                        if (!e.target.closest('.btn-view')) {
                            showFarmerDetails(this);
                        }
                    });
                    
                   
                    row.addEventListener('mouseenter', function() {
                        this.style.cursor = 'pointer';
                    });
                });
            }
            
           
            searchInput.addEventListener('input', filterTable);
            clearSearchBtn.addEventListener('click', clearSearch);
            closeModal.addEventListener('click', function() {
                farmerModal.style.display = 'none';
            });
            
           
            farmerModal.addEventListener('click', function(e) {
                if (e.target === farmerModal) {
                    farmerModal.style.display = 'none';
                }
            });
            
           
            initializeRowClickListeners();
            
            
            let searchTimeout;
            searchInput.addEventListener('input', function() {
                clearTimeout(searchTimeout);
                searchTimeout = setTimeout(filterTable, 300);
            });
            
           
            tableRows.forEach((row, index) => {
                row.style.animationDelay = `${index * 0.05}s`;
            });
            
           
            document.addEventListener('keydown', function(e) {
                
                if (e.key === 'Escape' && farmerModal.style.display === 'flex') {
                    farmerModal.style.display = 'none';
                }
                
                
                if (e.ctrlKey && e.key === 'f') {
                    e.preventDefault();
                    searchInput.focus();
                }
                
                
                if (e.ctrlKey && e.key === 'Delete') {
                    e.preventDefault();
                    clearSearch();
                }
            });
        });
    </script>
</body>
</html>