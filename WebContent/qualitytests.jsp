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
    <title>Approved Herbs - HerbTRACE Admin</title>
    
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
            max-width: 1800px;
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
            min-width: 400px;
            position: relative;
        }
        
        .search-input {
            width: 100%;
            padding: 0.75rem 1rem 0.75rem 3rem;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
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
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: #4a7c59;
        }
        
        .clear-btn {
            background: #e8f5e9;
            color: #2d5a27;
            border: 1px solid #8a9b69;
            padding: 0.75rem 1.5rem;
            border-radius: 10px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
            cursor: pointer;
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
        
        .herbs-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1400px;
        }
        
        .herbs-table thead {
            background: #e8f5e9;
        }
        
        .herbs-table th {
            padding: 1.2rem 1rem;
            text-align: left;
            font-weight: 600;
            color: #2d5a27;
            border-bottom: 2px solid #4a7c59;
            white-space: nowrap;
        }
        
        .herbs-table tbody tr {
            border-bottom: 1px solid #e9ecef;
            transition: background-color 0.2s ease;
        }
        
        .herbs-table tbody tr:hover {
            background-color: #f9fdf8;
        }
        
        .herbs-table td {
            padding: 1rem;
            vertical-align: middle;
            color: #495057;
        }
        
        .herb-image {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 12px;
            border: 2px solid #e8f5e9;
            transition: transform 0.3s ease;
        }
        
        .herb-image:hover {
            transform: scale(1.05);
            border-color: #4a7c59;
        }
        
        .herb-info {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .herb-avatar {
            width: 45px;
            height: 45px;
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
        
        .herb-details {
            flex: 1;
        }
        
        .herb-name {
            font-weight: 600;
            color: #2d5a27;
            margin-bottom: 0.2rem;
            font-size: 0.95rem;
        }
        
        .herb-id {
            font-size: 0.85rem;
            color: #4a7c59;
            background: #e8f5e9;
            padding: 0.2rem 0.5rem;
            border-radius: 10px;
            display: inline-block;
        }
        
        .action-buttons {
            display: flex;
            gap: 8px;
            flex-wrap: nowrap;
        }
        
        .btn-view {
            background: #4a7c59;
            color: white;
            padding: 0.5rem 1rem;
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
        }
        
        .btn-view:hover {
            background: #3d6a4a;
            transform: translateY(-2px);
            box-shadow: 0 3px 10px rgba(74, 124, 89, 0.3);
        }
        
        .btn-track {
            background: #3498db;
            color: white;
            padding: 0.5rem 1rem;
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
        }
        
        .btn-track:hover {
            background: #2980b9;
            transform: translateY(-2px);
            box-shadow: 0 3px 10px rgba(52, 152, 219, 0.3);
        }
        
        .status-badge {
            padding: 0.35rem 0.75rem;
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
        
        .map-link {
            color: #4a7c59;
            text-decoration: none;
            font-size: 0.85rem;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            margin-top: 4px;
            transition: color 0.3s ease;
        }
        
        .map-link:hover {
            color: #2d5a27;
            text-decoration: underline;
        }
        
        .quantity-badge {
            background: linear-gradient(135deg, #2d5a27 0%, #4a7c59 100%);
            color: white;
            padding: 0.3rem 0.8rem;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.9rem;
            display: inline-block;
        }
        
        .herb-category {
            background: #e8f5e9;
            color: #2d5a27;
            padding: 0.3rem 0.8rem;
            border-radius: 10px;
            font-size: 0.85rem;
            display: inline-block;
            font-weight: 500;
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
        
        @media (max-width: 1200px) {
            .herbs-table {
                display: block;
                overflow-x: auto;
            }
            
            .admin-container {
                max-width: 100%;
                padding: 15px;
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
            
            .header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .header-actions {
                width: 100%;
                justify-content: center;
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
        
        .herb-row {
            animation: fadeIn 0.3s ease forwards;
        }
        
        .search-highlight {
            background-color: #fff3cd;
            padding: 2px 4px;
            border-radius: 3px;
            color: #856404;
            font-weight: 600;
        }
    </style>
</head>
<body>
    
    <div class="leaf-decoration leaf-1"></div>
    
    <div class="admin-container">
       
        <header class="page-header">
            <div class="header-content">
                <div class="header-title">
                    <h1><i class="fas fa-flask"></i> Tested Herbs - Lab Results</h1>
                    <p>View laboratory test results for all tested Ayurvedic herbs</p>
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
                           placeholder="Search by batch ID, herb ID, herb name, test results, or remarks...">
                </div>
                <button class="clear-btn" id="clearSearch">
                    <i class="fas fa-times"></i> Clear Search
                </button>
            </div>
        </div>
        
        
        <div class="table-container">
            <div class="table-header">
                <h2><i class="fas fa-vial"></i> Laboratory Test Results</h2>
                <div class="table-count">
                    <span id="tableCount">0</span> tested herbs
                </div>
            </div>
            
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                int totalCount = 0;
                
                try {
                    con = dbconn.create();
                    ps = con.prepareStatement("SELECT * FROM `herbtrace`.`herbs` WHERE lab_status='Tested' ORDER BY id DESC");
                    rs = ps.executeQuery();
            %>
            
            <table class="herbs-table" id="herbsTable">
                <thead>
                    <tr>
                        <th><i class="fas fa-image"></i> Image</th>
                        <th><i class="fas fa-barcode"></i> Batch ID</th>
                        <th><i class="fas fa-fingerprint"></i> Herb ID</th>
                        <th><i class="fas fa-leaf"></i> Herb Name</th>
                        <th><i class="fas fa-flask"></i> Test 1</th>
                        <th><i class="fas fa-flask"></i> Test 2</th>
                        <th><i class="fas fa-flask"></i> Test 3</th>
                        <th><i class="fas fa-flask"></i> Test 4</th>
                        <th><i class="fas fa-sticky-note"></i> Remarks</th>
                    </tr>
                </thead>
                <tbody id="tableBody">
                    <% 
                        while (rs != null && rs.next()) { 
                        totalCount++;
                        
                        String batchid = rs.getString(2);
                        String herbid = rs.getString(3);
                        String hername = rs.getString(4);
                        String test1 = rs.getString(25);
                        String test2 = rs.getString(26);
                        String test3 = rs.getString(27);
                        String test4 = rs.getString(28);
                        String details = rs.getString(29);
                        
                        String imageBase64 = "";
                        Blob blob = rs.getBlob("file");
                        if (blob != null) {
                            byte[] imageBytes = blob.getBytes(1, (int) blob.length());
                            imageBase64 = Base64.getEncoder().encodeToString(imageBytes);
                        }
                        
                        if(details != null && details.length() > 50) {
                            details = details.substring(0, 50) + "...";
                        }
                    %>
                    <tr class="herb-row" data-search="<%= batchid.toLowerCase() %> <%= herbid.toLowerCase() %> <%= hername.toLowerCase() %> <%= (test1 != null ? test1.toLowerCase() : "") %> <%= (test2 != null ? test2.toLowerCase() : "") %> <%= (test3 != null ? test3.toLowerCase() : "") %> <%= (test4 != null ? test4.toLowerCase() : "") %> <%= (details != null ? details.toLowerCase() : "") %>">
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
                            <div class="herb-id"><%= batchid %></div>
                        </td>
                        <td>
                            <div class="herb-id"><%= herbid %></div>
                        </td>
                        <td>
                            <div class="herb-name"><%= hername %></div>
                            <span class="status-badge status-approved">
                                <i class="fas fa-check-circle"></i> Tested
                            </span>
                        </td>
                        
                        <td><span class="herb-category"><%= test1 != null ? test1 : "N/A" %></span></td>
                        <td><span class="herb-category"><%= test2 != null ? test2 : "N/A" %></span></td>
                        <td><span class="herb-category"><%= test3 != null ? test3 : "N/A" %></span></td>
                        <td><span class="herb-category"><%= test4 != null ? test4 : "N/A" %></span></td>
                        <td>
                            <span class="quantity-badge"><%= details != null ? details : "No remarks" %></span>
                        </td>
                    </tr>
                    <% 
                        } 
                        
                        if (totalCount == 0) { 
                    %>
                    <tr id="noResultsRow">
                        <td colspan="9" class="no-results">
                            <i class="fas fa-flask"></i>
                            <h4>No Tested Herbs Found</h4>
                            <p>All tested herbs will appear here</p>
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
            <p><i class="fas fa-flask"></i> Laboratory Test Results | <i class="fas fa-seedling"></i> Quality Assurance</p>
        </footer>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function() {
            const tableRows = document.querySelectorAll('.herb-row');
            const searchInput = document.getElementById('searchInput');
            const clearSearchBtn = document.getElementById('clearSearch');
            const tableCount = document.getElementById('tableCount');
            const tableBody = document.getElementById('tableBody');
            
            // Initialize count
            tableCount.textContent = tableRows.length;
            
            // Store original rows HTML
            const originalRowsHTML = tableBody.innerHTML;
            
            function filterTable() {
                const searchTerm = searchInput.value.toLowerCase().trim();
                let visibleCount = 0;
                
                // Get all current rows (including newly added ones)
                const currentRows = document.querySelectorAll('.herb-row');
                
                if (searchTerm !== '') {
                    currentRows.forEach(row => {
                        const searchData = row.getAttribute('data-search');
                        const matchesSearch = searchData.includes(searchTerm);
                        
                        if (matchesSearch) {
                            row.style.display = '';
                            visibleCount++;
                        } else {
                            row.style.display = 'none';
                        }
                    });
                } else {
                    // Show all rows when search is empty
                    currentRows.forEach(row => {
                        row.style.display = '';
                        visibleCount++;
                    });
                }
                
                // Update count
                tableCount.textContent = visibleCount;
                
                // Handle no results message
                const existingNoResults = document.getElementById('noResultsMessage');
                const noResultsRow = document.getElementById('noResultsRow');
                
                if (visibleCount === 0) {
                    if (!existingNoResults && !noResultsRow) {
                        const tr = document.createElement('tr');
                        tr.id = 'noResultsMessage';
                        tr.innerHTML = `
                            <td colspan="9" class="no-results">
                                <i class="fas fa-search"></i>
                                <h4>No matching test results found</h4>
                                <p>Try searching with different terms</p>
                            </td>
                        `;
                        tableBody.appendChild(tr);
                    }
                } else {
                    // Remove no results message if exists
                    if (existingNoResults) {
                        existingNoResults.remove();
                    }
                }
                
                // Apply search highlighting
                highlightSearchTerms(searchTerm);
            }
            
            function highlightSearchTerms(searchTerm) {
                if (searchTerm === '') {
                    // Remove all highlights
                    document.querySelectorAll('.search-highlight').forEach(highlight => {
                        const parent = highlight.parentNode;
                        const text = highlight.textContent;
                        parent.replaceChild(document.createTextNode(text), highlight);
                        parent.normalize();
                    });
                    return;
                }
                
                // Get all visible rows
                const visibleRows = document.querySelectorAll('.herb-row:not([style*="display: none"])');
                
                visibleRows.forEach(row => {
                    // Elements to search within
                    const searchableElements = row.querySelectorAll('.herb-name, .herb-id, .herb-category, .quantity-badge');
                    
                    searchableElements.forEach(element => {
                        const originalHTML = element.innerHTML;
                        const originalText = element.textContent;
                        const lowerText = originalText.toLowerCase();
                        
                        if (lowerText.includes(searchTerm)) {
                            // Create regex for case-insensitive search
                            const regex = new RegExp(`(${searchTerm})`, 'gi');
                            const highlightedHTML = originalText.replace(regex, '<span class="search-highlight">$1</span>');
                            
                            // Only update if different
                            if (element.innerHTML !== highlightedHTML) {
                                element.innerHTML = highlightedHTML;
                            }
                        } else {
                            // Remove any existing highlights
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
                
                // Restore original HTML
                tableBody.innerHTML = originalRowsHTML;
                
                // Reinitialize rows and count
                const rows = document.querySelectorAll('.herb-row');
                tableCount.textContent = rows.length;
                
                // Remove any highlights
                document.querySelectorAll('.search-highlight').forEach(highlight => {
                    const parent = highlight.parentNode;
                    const text = highlight.textContent;
                    parent.replaceChild(document.createTextNode(text), highlight);
                    parent.normalize();
                });
                
                // Reattach event listeners if needed
                initializeRowAnimations();
            }
            
            function initializeRowAnimations() {
                const rows = document.querySelectorAll('.herb-row');
                rows.forEach((row, index) => {
                    row.style.animationDelay = `${index * 0.05}s`;
                });
            }
            
            // Event listeners
            searchInput.addEventListener('input', filterTable);
            clearSearchBtn.addEventListener('click', clearSearch);
            
            // Add debouncing for better performance
            let searchTimeout;
            searchInput.addEventListener('input', function() {
                clearTimeout(searchTimeout);
                searchTimeout = setTimeout(filterTable, 300);
            });
            
            // Initialize row animations
            initializeRowAnimations();
            
            // Handle Enter key in search
            searchInput.addEventListener('keypress', function(e) {
                if (e.key === 'Enter') {
                    filterTable();
                }
            });
        });
    </script>
</body>
</html>