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
    <title>Customers List - SCM Admin</title>
    
   
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
   
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style type="text/css">
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --accent-color: #e74c3c;
            --success-color: #27ae60;
            --warning-color: #f39c12;
            --light-color: #f8f9fa;
            --dark-color: #2c3e50;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            color: #333;
        }
        
        .admin-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }
        
      
        .page-header {
            background: linear-gradient(135deg, #2c3e50 0%, #4a6491 100%);
            color: white;
            padding: 1.5rem 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            position: relative;
            overflow: hidden;
        }
        
        .page-header:before {
            content: '';
            position: absolute;
            top: 0;
            right: 0;
            width: 300px;
            height: 300px;
            background: rgba(255, 255, 255, 0.1);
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
        }
        
        .header-title p {
            opacity: 0.9;
            font-size: 1rem;
        }
        
        .header-actions {
            display: flex;
            gap: 15px;
            align-items: center;
        }
        
        .back-btn {
            background: rgba(255, 255, 255, 0.1);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.3);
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
            color: white;
        }
        
        .export-btn {
            background: rgba(231, 76, 60, 0.9);
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
        }
        
        .export-btn:hover {
            background: #c0392b;
            transform: translateY(-2px);
            color: white;
        }
        
       
        .search-section {
            background: white;
            padding: 1.5rem;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            margin-bottom: 2rem;
        }
        
        .search-container {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }
        
        .search-box {
            flex: 1;
            min-width: 300px;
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
        }
        
        .search-input:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
            background: white;
        }
        
        .search-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: #7f8c8d;
        }
        
        .filter-select {
            padding: 0.75rem 1rem;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            background: #f8f9fa;
            font-size: 1rem;
            min-width: 200px;
        }
        
      
        .table-container {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            margin-bottom: 2rem;
        }
        
        .table-header {
            background: #2c3e50;
            color: white;
            padding: 1.5rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .table-header h2 {
            font-size: 1.5rem;
            font-weight: 600;
            margin: 0;
        }
        
        .table-count {
            background: rgba(255, 255, 255, 0.1);
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.9rem;
        }
        
        
        .manufacturers-table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .manufacturers-table thead {
            background: #f8f9fa;
        }
        
        .manufacturers-table th {
            padding: 1.2rem 1rem;
            text-align: left;
            font-weight: 600;
            color: #2c3e50;
            border-bottom: 2px solid #e9ecef;
            white-space: nowrap;
        }
        
        .manufacturers-table tbody tr {
            border-bottom: 1px solid #e9ecef;
            transition: background-color 0.2s ease;
        }
        
        .manufacturers-table tbody tr:hover {
            background-color: #f8f9fa;
        }
        
        .manufacturers-table td {
            padding: 1.2rem 1rem;
            vertical-align: middle;
            color: #495057;
        }
        
        .manufacturer-info {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .manufacturer-avatar {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, #3498db 0%, #2c3e50 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
        }
        
        .action-buttons {
            display: flex;
            gap: 8px;
            flex-wrap: nowrap;
        }
        
        .btn-view {
            padding: 0.5rem 1rem;
            border: none;
            border-radius: 6px;
            font-weight: 500;
            font-size: 0.85rem;
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            gap: 5px;
            text-decoration: none;
            background: #3498db;
            color: white;
        }
        
        .btn-view:hover {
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
        }
        
        .status-approved {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .status-pending {
            background: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }
        
        .status-rejected {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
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
        }
        
       
        .page-footer {
            text-align: center;
            padding: 2rem;
            color: #7f8c8d;
            font-size: 0.9rem;
        }
        
        
        @media (max-width: 992px) {
            .manufacturers-table {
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
        }
        
        @media (max-width: 768px) {
            .search-container {
                flex-direction: column;
            }
            
            .search-box {
                min-width: 100%;
            }
            
            .filter-select {
                min-width: 100%;
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .manufacturers-table th,
            .manufacturers-table td {
                padding: 0.8rem 0.5rem;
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
            max-width: 600px;
            width: 90%;
            max-height: 90vh;
            overflow-y: auto;
        }
        
        .modal-header {
            background: linear-gradient(135deg, #2c3e50 0%, #4a6491 100%);
            color: white;
            padding: 1.5rem;
            border-radius: 15px 15px 0 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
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
        }
        
        .detail-item {
            display: flex;
            margin-bottom: 1rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid #eee;
        }
        
        .detail-label {
            font-weight: 600;
            color: #2c3e50;
            min-width: 150px;
        }
        
        .detail-value {
            color: #495057;
        }
        
        .search-highlight {
            background-color: yellow;
            padding: 2px;
            border-radius: 2px;
        }
        
        .btn-primary {
            background: #3498db;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 8px;
            color: white;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        
        .btn-primary:hover {
            background: #2980b9;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <div class="admin-container">
       
        <header class="page-header">
            <div class="header-content">
                <div class="header-title">
                    <h1><i class="fas fa-industry"></i> Customers List</h1>
                    <p>View all approved customers in the system</p>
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
                    <input type="text" id="searchInput" class="search-input" placeholder="Search customers by name, email, location, or ID...">
                </div>
                <select class="filter-select" id="filterSelect">
                    <option value="all">All Processors</option>
                    <option value="recent">Recently Added</option>
                </select>
                <button class="btn btn-primary" id="clearSearch">
                    <i class="fas fa-times"></i> Clear Filters
                </button>
            </div>
        </div>
        
       
        <div class="table-container">
            <div class="table-header">
                <h2><i class="fas fa-list-alt"></i> Customers List</h2>
                <div class="table-count">
                    <span id="tableCount">0</span> customers found
                </div>
            </div>
            
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                int totalCount = 0;
                
                try {
                    con = dbconn.create();
                    ps = con.prepareStatement("SELECT * FROM `tracechain`.`customer` ORDER BY id DESC");
                    rs = ps.executeQuery();
            %>
            
            <table class="manufacturers-table" id="manufacturersTable">
                <thead>
                    <tr>
                        <th>Customers</th>
                        <th>Email</th>
                        <th>Contact</th>
                        <th>Location</th>
                        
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
                        String location = rs.getString(6);
                        String id = rs.getString(1);
                        
                        
                        String[] nameParts = name.split(" ");
                        String initials = nameParts[0].substring(0, 1) + 
                                        (nameParts.length > 1 ? nameParts[1].substring(0, 1) : nameParts[0].substring(1, 2));
                    %>
                    <tr class="manufacturer-row" data-search="<%= name.toLowerCase() %> <%= email.toLowerCase() %> <%= location.toLowerCase() %> <%= id.toLowerCase() %>">
                        <td>
                            <div class="manufacturer-info">
                                <div class="manufacturer-avatar">
                                    <%= initials.toUpperCase() %>
                                </div>
                                <div>
                                    <strong class="manufacturer-name"><%= name %></strong>
                                    <div class="text-muted" style="font-size: 0.85rem;">
                                        ID: <span class="manufacturer-id"><%= id %></span>
                                    </div>
                                </div>
                            </div>
                        </td>
                        <td>
                            <div><i class="fas fa-envelope text-primary"></i> <span class="manufacturer-email"><%= email %></span></div>
                            <div><i class="fas fa-phone text-success"></i> <span class="manufacturer-phone"><%= mobile %></span></div>
                        </td>
                        <td>
                            <i class="fas fa-map-marker-alt text-danger"></i> <span class="manufacturer-location"><%= location %></span>
                        </td>
                        <td>
                            <span class="status-badge status-approved">
                                <i class="fas fa-check-circle"></i> Approved
                            </span>
                        </td>
                        
                    </tr>
                    <% 
                        totalCount = count;
                        } 
                        
                        if (totalCount == 0) { 
                    %>
                       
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
            <p>SCM TRACE ... Supply Chain Management System</p>
        </footer>
    </div>

    
    <div class="modal-overlay" id="manufacturerModal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Manufacturer Details</h3>
                <button class="modal-close" id="closeModal">&times;</button>
            </div>
            <div class="modal-body" id="modalBody">
                
            </div>
        </div>
    </div>

    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function() {
           
            const tableRows = document.querySelectorAll('.manufacturer-row');
            const searchInput = document.getElementById('searchInput');
            const filterSelect = document.getElementById('filterSelect');
            const clearSearchBtn = document.getElementById('clearSearch');
            const tableCount = document.getElementById('tableCount');
            const tableBody = document.getElementById('tableBody');
            
           
            tableCount.textContent = tableRows.length;
            
            
            const originalRowsHTML = tableBody.innerHTML;
            
            
            function filterTable() {
                const searchTerm = searchInput.value.toLowerCase().trim();
                const filterValue = filterSelect.value;
                let visibleCount = 0;
                
                
                tableRows.forEach(row => {
                    row.style.display = '';
                });
                
                
                const currentRows = document.querySelectorAll('.manufacturer-row');
                
               
                if (searchTerm !== '') {
                    currentRows.forEach(row => {
                        const searchData = row.getAttribute('data-search');
                        const matchesSearch = searchData.includes(searchTerm);
                        
                        if (!matchesSearch) {
                            row.style.display = 'none';
                        }
                    });
                }
                
                
                currentRows.forEach((row, index) => {
                    if (row.style.display !== 'none') {
                        let matchesFilter = true;
                        
                        if (filterValue === 'recent') {
                            
                            matchesFilter = index < 5;
                        }
                        
                        if (matchesFilter) {
                            row.style.display = '';
                            visibleCount++;
                        } else {
                            row.style.display = 'none';
                        }
                    }
                });
                
                
                tableCount.textContent = visibleCount;
                
               
                const noResultsRow = document.getElementById('noResultsRow');
                const hasExistingNoResults = noResultsRow !== null;
                
                if (visibleCount === 0 && tableRows.length > 0) {
                    if (!hasExistingNoResults) {
                        const tr = document.createElement('tr');
                        tr.id = 'noResultsMessage';
                        tr.innerHTML = `
                            <td colspan="5" class="no-results">
                                <i class="fas fa-search"></i>
                                <h4>No manufacturers found</h4>
                                <p>Try adjusting your search or filter criteria</p>
                            </td>
                        `;
                        tableBody.appendChild(tr);
                    }
                } else if (hasExistingNoResults) {
                    noResultsRow.remove();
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
                
               
                const visibleRows = document.querySelectorAll('.manufacturer-row:not([style*="display: none"])');
                visibleRows.forEach(row => {
                    const searchableElements = row.querySelectorAll('.manufacturer-name, .manufacturer-email, .manufacturer-phone, .manufacturer-location, .manufacturer-id');
                    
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
                filterSelect.value = 'all';
                
                
                tableBody.innerHTML = originalRowsHTML;
                
                
                const rows = document.querySelectorAll('.manufacturer-row');
                tableCount.textContent = rows.length;
                
               
                document.querySelectorAll('.search-highlight').forEach(highlight => {
                    const parent = highlight.parentNode;
                    parent.replaceChild(document.createTextNode(highlight.textContent), highlight);
                    parent.normalize();
                });
                
                
                initializeRowListeners();
            }
            
           
            function initializeRowListeners() {
                const rows = document.querySelectorAll('.manufacturer-row');
                
                rows.forEach(row => {
                    row.addEventListener('click', function(e) {
                        if (!e.target.closest('.btn-view')) {
                            const name = this.querySelector('.manufacturer-name').textContent;
                            const email = this.querySelector('.manufacturer-email').textContent;
                            const phone = this.querySelector('.manufacturer-phone').textContent;
                            const location = this.querySelector('.manufacturer-location').textContent;
                            const id = this.querySelector('.manufacturer-id').textContent;
                            
                            showManufacturerDetails(name, email, phone, location, id);
                        }
                    });
                });
            }
            
            
            function showManufacturerDetails(name, email, phone, location, id) {
                const modalBody = document.getElementById('modalBody');
                modalBody.innerHTML = `
                    <div class="detail-item">
                        <div class="detail-label">Manufacturer ID:</div>
                        <div class="detail-value">${id}</div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Full Name:</div>
                        <div class="detail-value">${name}</div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Email Address:</div>
                        <div class="detail-value">${email}</div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Phone Number:</div>
                        <div class="detail-value">${phone}</div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Location:</div>
                        <div class="detail-value">${location}</div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Status:</div>
                        <div class="detail-value">
                            <span class="status-badge status-approved">
                                <i class="fas fa-check-circle"></i> Approved
                            </span>
                        </div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Actions:</div>
                        <div class="detail-value">
                            <a href="viewmakerproof.jsp?id=${id}" class="btn-view">
                                <i class="fas fa-eye"></i> View Proof Document
                            </a>
                        </div>
                    </div>
                `;
                document.getElementById('manufacturerModal').style.display = 'flex';
            }
            
           
            const modal = document.getElementById('manufacturerModal');
            const closeModal = document.getElementById('closeModal');
            
            closeModal.addEventListener('click', function() {
                modal.style.display = 'none';
            });
            
            modal.addEventListener('click', function(e) {
                if (e.target === modal) {
                    modal.style.display = 'none';
                }
            });
            
            
            searchInput.addEventListener('input', filterTable);
            filterSelect.addEventListener('change', filterTable);
            clearSearchBtn.addEventListener('click', clearSearch);
            
            
            initializeRowListeners();
            
           
            let searchTimeout;
            searchInput.addEventListener('input', function() {
                clearTimeout(searchTimeout);
                searchTimeout = setTimeout(filterTable, 300);
            });
        });
    </script>
</body>
</html>