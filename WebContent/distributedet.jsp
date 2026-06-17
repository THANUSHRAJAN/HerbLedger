<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="DBcon.dbconn" %><%@ page import="DBcon.dbconn" %>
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
    <title>Select Distributor - SCM TRACE</title>
    
   
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --accent-color: #27ae60;
            --light-bg: #f8f9fa;
            --dark-bg: #2c3e50;
            --success-color: #2ecc71;
            --warning-color: #f39c12;
            --danger-color: #e74c3c;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(rgba(44, 62, 80, 0.95), rgba(52, 152, 219, 0.95)), 
                        url('https://images.unsplash.com/photo-1581094794329-c8112a89af12?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            min-height: 100vh;
            color: #333;
            padding: 20px;
        }
        
       
        .container {
            max-width: 1400px;
            margin: 0 auto;
        }
        
       
        .page-header {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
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
            gap: 15px;
        }
        
        .page-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(45deg, var(--warning-color), #e67e22);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px;
        }
        
        .title-text h1 {
            font-size: 32px;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 5px;
        }
        
        .title-text p {
            color: #6c757d;
            font-size: 14px;
            margin: 0;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }
        
        .btn-back {
            background: #f8f9fa;
            color: var(--primary-color);
            border: 2px solid #e9ecef;
            padding: 10px 25px;
            border-radius: 10px;
            font-weight: 500;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            transition: all 0.3s;
        }
        
        .btn-back:hover {
            background: #e9ecef;
            transform: translateX(-3px);
            color: var(--primary-color);
        }
        
        .btn-back i {
            margin-right: 8px;
        }
        
       
        .search-section {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            animation: fadeIn 0.6s ease-out 0.2s both;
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
            padding: 14px 50px 14px 20px;
            border: 2px solid #e9ecef;
            border-radius: 10px;
            font-size: 15px;
            transition: all 0.3s;
        }
        
        .search-input:focus {
            border-color: var(--secondary-color);
            box-shadow: 0 0 0 0.2rem rgba(52, 152, 219, 0.25);
            outline: none;
        }
        
        .search-icon {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
        }
        
        .filter-select {
            padding: 14px 20px;
            border: 2px solid #e9ecef;
            border-radius: 10px;
            font-size: 15px;
            min-width: 200px;
            background: white;
            cursor: pointer;
        }
        
        .filter-select:focus {
            border-color: var(--secondary-color);
            outline: none;
        }
        
        
        .processors-container {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            animation: fadeIn 0.6s ease-out 0.4s both;
        }
        
        .processors-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 25px;
        }
        
       
        .processor-card {
            background: #f8f9fa;
            border-radius: 15px;
            overflow: hidden;
            transition: all 0.3s;
            border: 2px solid transparent;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.08);
        }
        
        .processor-card:hover {
            transform: translateY(-5px);
            border-color: var(--secondary-color);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }
        
        .card-header {
            background: linear-gradient(45deg, var(--primary-color), var(--secondary-color));
            padding: 25px;
            color: white;
            text-align: center;
            position: relative;
        }
        
        .processor-icon {
            width: 80px;
            height: 80px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            font-size: 32px;
        }
        
        .processor-name {
            font-size: 22px;
            font-weight: 600;
            margin-bottom: 5px;
        }
        
        .processor-category {
            font-size: 14px;
            opacity: 0.9;
            margin: 0;
        }
        
        .card-body {
            padding: 25px;
        }
        
        .contact-info {
            margin-bottom: 20px;
        }
        
        .contact-item {
            display: flex;
            align-items: center;
            margin-bottom: 12px;
            color: #6c757d;
            font-size: 14px;
        }
        
        .contact-item i {
            width: 20px;
            color: var(--secondary-color);
            margin-right: 10px;
            font-size: 16px;
        }
        
        .location-info {
            background: white;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        
        .location-header {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
        }
        
        .location-header i {
            color: var(--accent-color);
            margin-right: 10px;
            font-size: 18px;
        }
        
        .location-header h5 {
            font-size: 16px;
            font-weight: 600;
            color: var(--primary-color);
            margin: 0;
        }
        
        .location-text {
            font-size: 14px;
            color: #6c757d;
            line-height: 1.5;
        }
        
        .forward-btn {
            display: block;
            width: 100%;
            background: linear-gradient(45deg, var(--accent-color), #2ecc71);
            color: white;
            border: none;
            padding: 14px;
            border-radius: 10px;
            font-weight: 600;
            font-size: 15px;
            transition: all 0.3s;
            text-decoration: none;
            text-align: center;
        }
        
        .forward-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(46, 204, 113, 0.3);
            color: white;
        }
        
        .forward-btn i {
            margin-right: 8px;
        }
        
     
        .verified-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
       
        .no-processors {
            text-align: center;
            padding: 60px 20px;
            color: #6c757d;
        }
        
        .no-processors-icon {
            font-size: 60px;
            color: #e9ecef;
            margin-bottom: 20px;
        }
        
        .no-processors h3 {
            color: var(--primary-color);
            margin-bottom: 10px;
        }
        
        .no-processors p {
            margin-bottom: 30px;
            max-width: 500px;
            margin-left: auto;
            margin-right: auto;
        }
        
        
        .product-info-banner {
            background: linear-gradient(45deg, #9b59b6, #8e44ad);
            color: white;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 15px;
            box-shadow: 0 5px 20px rgba(155, 89, 182, 0.3);
        }
        
        .product-info-content {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .product-info-icon {
            width: 50px;
            height: 50px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }
        
        .product-info-text h4 {
            font-size: 18px;
            font-weight: 600;
            margin: 0 0 5px 0;
        }
        
        .product-info-text p {
            font-size: 14px;
            opacity: 0.9;
            margin: 0;
        }
        
        
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .page-title {
                justify-content: center;
            }
            
            .action-buttons {
                justify-content: center;
            }
            
            .search-container {
                flex-direction: column;
            }
            
            .search-box, .filter-select {
                min-width: 100%;
            }
            
            .processors-grid {
                grid-template-columns: 1fr;
            }
            
            .processor-card {
                max-width: 100%;
            }
            
            .product-info-banner {
                flex-direction: column;
                text-align: center;
            }
        }
        
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
       
        .fade-in-card {
            animation: fadeIn 0.6s ease-out;
        }
    </style>
</head>
<body>

    <div class="container">
       
        <div class="page-header">
            <div class="header-content">
                <div class="page-title">
                    <div class="page-icon">
                        <i class="fas fa-truck-loading"></i>
                    </div>
                    <div class="title-text">
                        <h1>Select Distributor</h1>
                        <p>Choose a distributor to forward your product for distributing</p>
                    </div>
                </div>
                
                <div class="action-buttons">
                    <a href="forwardtodistributor.jsp" class="btn-back">
                        <i class="fas fa-arrow-left"></i> Back to Products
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
                PreparedStatement ps = con.prepareStatement("SELECT * FROM `tracechain`.`products` WHERE product_uniqueid=?");
                ps.setString(1, ProductId);
                ResultSet rs = ps.executeQuery();
                if(rs.next()) {
                    productName = rs.getString(1);
                }
                rs.close();
                ps.close();
                con.close();
            } catch(Exception e) {
                e.printStackTrace();
            }
        %>
        
       
        <div class="product-info-banner">
            <div class="product-info-content">
                <div class="product-info-icon">
                    <i class="fas fa-box"></i>
                </div>
                <div class="product-info-text">
                    <h4>Forwarding Product: <%= productName %></h4>
                    <p>Product ID: <%= ProductId %></p>
                </div>
            </div>
            <div>
                <span class="verified-badge" style="position: static; background: rgba(255, 255, 255, 0.3);">
                    <i class="fas fa-info-circle"></i> Select a distributor below
                </span>
            </div>
        </div>
        
        
        <div class="search-section">
            <div class="search-container">
                <div class="search-box">
                    <input type="text" 
                           id="searchInput" 
                           class="search-input" 
                           placeholder="Search processors by name, email, location..."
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
        
        
        <div class="processors-container">
            <%
                int processorCount = 0;
                try {
                    HttpSession s = request.getSession();
                    String name = (String) s.getAttribute("name");
                    String contact = (String) s.getAttribute("contact");

                    Connection con = dbconn.create();
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM `tracechain`.`distributor` WHERE status='Approved'");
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
                        String location = rs.getString(6);
                       
                        
                       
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
                        <p class="processor-category">Approved Distributor</p>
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
                        
                        <a href="processtodistribute.jsp?distribute_location=<%= location %>&&distribute_name=<%= processorName %>&&distribute_contact=<%= phone %>&&ProductId=<%= ProductId %>&&distribute_email=<%= email %>" 
                           class="forward-btn">
                            <i class="fas fa-forward"></i> Forward Product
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
                <h3>No Processors Available</h3>
                <p>Currently there are no registered processors in the system. Please check back later or contact support.</p>
                <a href="viewmyproducts.jsp" class="btn btn-primary">
                    <i class="fas fa-arrow-left me-2"></i> Back to Products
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
                
                
                if (locationFilter) {
                    matchesLocation = processorLocation.includes(locationFilter);
                }
                
                
                if (matchesSearch && matchesLocation) {
                    card.style.display = 'block';
                    visibleCount++;
                    
                    card.style.animation = 'fadeIn 0.5s ease-out';
                } else {
                    card.style.display = 'none';
                }
            });
            
            
            const visibleCountElement = document.getElementById('visibleCount');
            if (visibleCountElement) {
                if (visibleCount === 0 && processorCards.length > 0) {
                    visibleCountElement.innerHTML = '<i class="fas fa-search me-1"></i> No processors match your search';
                    visibleCountElement.style.color = '#e74c3c';
                } else {
                    visibleCountElement.textContent = `Showing ${visibleCount} processor(s)`;
                    visibleCountElement.style.color = '#6c757d';
                }
            }
            
           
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
                        <button class="btn btn-outline-primary" onclick="clearFilters()">
                            <i class="fas fa-times me-2"></i> Clear Filters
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
        
        
        function clearFilters() {
            document.getElementById('searchInput').value = '';
            document.getElementById('locationFilter').value = '';
            filterProcessors();
        }
        
        
        document.addEventListener('DOMContentLoaded', function() {
            
            const processorCards = document.querySelectorAll('.processor-item');
            processorCards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
            });
            
            
            populateLocationFilter();
        });
        
        
        function populateLocationFilter() {
            const processorCards = document.querySelectorAll('.processor-item');
            const locationSet = new Set();
            const locationFilter = document.getElementById('locationFilter');
            
            processorCards.forEach(card => {
                const location = card.getAttribute('data-location');
                if (location) {
                   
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
            
            
            locationSet.forEach(city => {
                const option = document.createElement('option');
                option.value = city;
                option.textContent = city.charAt(0).toUpperCase() + city.slice(1);
                locationFilter.appendChild(option);
            });
        }
        
       
        function confirmForward(event, processorName) {
            if (confirm(`Are you sure you want to forward your product to ${processorName}?`)) {
                return true;
            } else {
                event.preventDefault();
                return false;
            }
        }
        
        
        document.addEventListener('DOMContentLoaded', function() {
            const forwardButtons = document.querySelectorAll('.forward-btn');
            forwardButtons.forEach(button => {
                const processorName = button.closest('.processor-card').querySelector('.processor-name').textContent;
                button.addEventListener('click', function(event) {
                    return confirmForward(event, processorName);
                });
            });
        });
    </script>
</body>
</html>