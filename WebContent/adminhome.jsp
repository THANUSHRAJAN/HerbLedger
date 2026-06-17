<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Dashboard - HerbTRACE</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
   
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    
    <style type="text/css">
        :root {
            --primary-green: #2d5a27;
            --secondary-green: #4a7c59;
            --light-green: #8a9b69;
            --accent-gold: #c8a951;
            --earth-brown: #8b7355;
            --leaf-light: #e8f5e9;
            --admin-gradient: linear-gradient(135deg, #1a3c16 0%, #2d5a27 100%);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f9fdf8;
            color: #333;
            line-height: 1.6;
            background-image: url("https://plus.unsplash.com/premium_photo-1674999950942-3c4581efc338?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8YXl1cnZlZGljJTIwaGVyYnN8ZW58MHx8MHx8fDA%3D");
        }
        
        /* Header Styles */
        .admin-header {
            background: var(--admin-gradient);
            color: white;
            padding: 0.8rem 0;
            box-shadow: 0 4px 12px rgba(45, 90, 39, 0.2);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            transition: all 0.3s ease;
            border-bottom: 3px solid #8a9b69;
        }
        
        .admin-header.sticky {
            padding: 0.5rem 0;
            box-shadow: 0 6px 20px rgba(45, 90, 39, 0.25);
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 2rem;
        }
        
        .logo-section {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .logo-icon {
            font-size: 2rem;
            color: #8a9b69;
            background: rgba(255, 255, 255, 0.1);
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 2px solid #8a9b69;
        }
        
        .logo-text h2 {
            font-size: 1.5rem;
            margin: 0;
            font-weight: 700;
        }
        
        .logo-text h2 em {
            color: #8a9b69;
            font-style: normal;
        }
        
        .logo-text small {
            font-size: 0.75rem;
            opacity: 0.8;
            display: block;
            color: #c8a951;
        }
        
        .admin-nav ul {
            display: flex;
            list-style: none;
            margin: 0;
            padding: 0;
            gap: 1.5rem;
        }
        
        .nav-item {
            position: relative;
        }
        
        .nav-link {
            color: white;
            text-decoration: none;
            font-weight: 500;
            padding: 0.5rem 1rem;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
            border-radius: 8px;
        }
        
        .nav-link:hover {
            color: #c8a951;
            background: rgba(255, 255, 255, 0.1);
        }
        
        .nav-link.active {
            background: rgba(138, 155, 105, 0.2);
            color: #c8a951;
            border-left: 3px solid #c8a951;
        }
        
        .dropdown-menu {
            background-color: white;
            border: none;
            border-radius: 8px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.2);
            padding: 0.5rem 0;
            min-width: 220px;
            margin-top: 10px;
            border: 1px solid #e8f5e9;
        }
        
        .dropdown-item {
            padding: 0.75rem 1.5rem;
            color: #2d5a27;
            font-weight: 500;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            border-left: 3px solid transparent;
        }
        
        .dropdown-item:hover {
            background-color: #e8f5e9;
            color: #1a3c16;
            padding-left: 1.75rem;
            border-left: 3px solid #c8a951;
        }
        
        .dropdown-item i {
            width: 20px;
            text-align: center;
            color: #4a7c59;
        }
        
        .logout-btn {
            background: linear-gradient(135deg, #8b7355, #c8a951);
            color: white;
            border: none;
            padding: 0.6rem 1.8rem;
            border-radius: 8px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(200, 169, 81, 0.2);
        }
        
        .logout-btn:hover {
            background: linear-gradient(135deg, #7a6345, #b89941);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(200, 169, 81, 0.3);
        }
        
        /* Hero Section */
        .admin-hero {
            background: linear-gradient(rgba(45, 90, 39, 0.9), rgba(74, 124, 89, 0.9)), 
                        url('https://plus.unsplash.com/premium_photo-1674999950942-3c4581efc338?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8YXl1cnZlZGljJTIwaGVyYnN8ZW58MHx8MHx8fDA%3D');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 180px 0 100px;
            text-align: center;
            margin-top: 70px;
            position: relative;
            overflow: hidden;
        }
        
        .admin-hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='200' height='200' viewBox='0 0 200 200'%3E%3Cpath fill='%238a9b69' fill-opacity='0.1' d='M45.2,-58.1C57.8,-48.2,66.5,-32.1,68.4,-16.1C70.4,-0.1,65.6,15.7,57.2,28.3C48.8,40.8,36.8,50,22.8,57.8C8.8,65.6,-7.2,71.9,-20.9,68.5C-34.6,65.1,-46,52,-57.7,37.9C-69.4,23.8,-81.4,8.8,-81.6,-6.3C-81.9,-21.4,-70.4,-36.5,-56.2,-46.7C-42,-56.9,-25,-62.2,-8.3,-58.4C8.4,-54.7,16.8,-42,45.2,-58.1Z' transform='translate(100 100)'/%3E%3C/svg%3E");
            background-size: 300px;
            opacity: 0.3;
        }
        
        .hero-content h1 {
            font-size: 3.5rem;
            font-weight: 800;
            margin-bottom: 1rem;
            background: linear-gradient(45deg, #fff, #c8a951);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            text-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
            position: relative;
            z-index: 1;
        }
        
        .hero-content p {
            font-size: 1.2rem;
            max-width: 600px;
            margin: 0 auto 2rem;
            opacity: 0.9;
            position: relative;
            z-index: 1;
        }
        
        .stats-container {
            display: flex;
            justify-content: center;
            gap: 2rem;
            margin-top: 3rem;
            flex-wrap: wrap;
            position: relative;
            z-index: 1;
        }
        
        .stat-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 1.5rem 2rem;
            text-align: center;
            min-width: 150px;
            border: 1px solid rgba(200, 169, 81, 0.3);
            transition: all 0.3s ease;
        }
        
        .stat-card:hover {
            transform: translateY(-10px);
            background: rgba(255, 255, 255, 0.15);
            border-color: #c8a951;
        }
        
        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            color: #c8a951;
            display: block;
        }
        
        .stat-label {
            font-size: 0.9rem;
            opacity: 0.9;
            margin-top: 0.5rem;
        }
        
        /* Features Section */
        .features-section {
            padding: 80px 0;
            background-color: #fff;
        }
        
        .section-title {
            text-align: center;
            margin-bottom: 3rem;
        }
        
        .section-title h2 {
            font-size: 2.5rem;
            color: #2d5a27;
            margin-bottom: 1rem;
            position: relative;
            display: inline-block;
        }
        
        .section-title h2:after {
            content: '';
            position: absolute;
            width: 80px;
            height: 4px;
            background: linear-gradient(to right, #2d5a27, #8a9b69);
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            border-radius: 2px;
        }
        
        .section-title p {
            color: #4a7c59;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }
        
        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            padding: 0 2rem;
        }
        
        .feature-card {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.1);
            transition: all 0.3s ease;
            border: 1px solid #e8f5e9;
            position: relative;
            overflow: hidden;
        }
        
        .feature-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 5px;
            height: 100%;
            background: linear-gradient(to bottom, #2d5a27, #8a9b69);
        }
        
        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(45, 90, 39, 0.15);
        }
        
        .feature-icon {
            font-size: 2.5rem;
            color: #2d5a27;
            margin-bottom: 1.5rem;
            background: #e8f5e9;
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .feature-card h4 {
            color: #2d5a27;
            margin-bottom: 1rem;
            font-size: 1.3rem;
        }
        
        .feature-card p {
            color: #4a7c59;
            font-size: 0.95rem;
        }
        
        /* Blockchain Status Section */
        .blockchain-section {
            padding: 80px 0;
            background: linear-gradient(135deg, #e8f5e9, #ffffff);
        }
        
        .status-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            padding: 0 2rem;
        }
        
        .status-card {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.1);
            text-align: center;
            border: 1px solid #e8f5e9;
            transition: all 0.3s ease;
        }
        
        .status-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(45, 90, 39, 0.15);
        }
        
        .status-icon {
            font-size: 3rem;
            color: #2d5a27;
            margin-bottom: 1rem;
        }
        
        .status-badge {
            display: inline-block;
            padding: 0.5rem 1.5rem;
            background: #e8f5e9;
            color: #2d5a27;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.9rem;
            margin-top: 1rem;
        }
        
        .status-badge.active {
            background: #d4edda;
            color: #155724;
        }
        
        .status-badge.warning {
            background: #fff3cd;
            color: #856404;
        }
        
        /* Footer */
        .admin-footer {
            background: #1a3c16;
            color: white;
            padding: 2rem 0;
            text-align: center;
            border-top: 3px solid #8a9b69;
        }
        
        .footer-content p {
            margin: 0;
            opacity: 0.8;
        }
        
        .blockchain-badge {
            display: inline-block;
            background: rgba(138, 155, 105, 0.2);
            color: #c8a951;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.9rem;
            margin-top: 1rem;
            font-weight: 600;
            border: 1px solid #8a9b69;
        }
        
        /* Leaf Decorations */
        .leaf-decoration {
            position: absolute;
            opacity: 0.1;
            z-index: 0;
        }
        
        .leaf-1 {
            top: 20px;
            left: 5%;
            width: 100px;
            height: 100px;
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
            background-size: contain;
        }
        
        .leaf-2 {
            bottom: 20px;
            right: 5%;
            width: 80px;
            height: 80px;
            transform: rotate(45deg);
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
            background-size: contain;
        }
        
        /* Responsive Design */
        @media (max-width: 992px) {
            .header-content {
                flex-direction: column;
                gap: 1rem;
                padding: 1rem;
            }
            
            .admin-nav ul {
                flex-wrap: wrap;
                justify-content: center;
                gap: 1rem;
            }
            
            .hero-content h1 {
                font-size: 2.5rem;
            }
        }
        
        @media (max-width: 768px) {
            .admin-hero {
                padding: 150px 1rem 60px;
            }
            
            .hero-content h1 {
                font-size: 2rem;
            }
            
            .stats-container {
                gap: 1rem;
            }
            
            .stat-card {
                min-width: 120px;
                padding: 1rem;
            }
            
            .stat-number {
                font-size: 2rem;
            }
            
            .features-grid, .status-cards {
                grid-template-columns: 1fr;
                padding: 0 1rem;
            }
        }
        
        /* Animations */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .animated {
            animation-duration: 0.5s;
            animation-fill-mode: both;
        }
        
        .fadeInUp {
            animation-name: fadeInUp;
        }
    </style>
</head>
<body>
    <!-- Leaf Decorations -->
    <div class="leaf-decoration leaf-1"></div>
    <div class="leaf-decoration leaf-2"></div>
   
    <header class="admin-header">
        <div class="header-content">
            <div class="logo-section">
                <div class="logo-icon">
                    <i class="fas fa-user-shield"></i>
                </div>
                <div class="logo-text">
                    <h2>Ayur<em>TraceQR</em></h2>
                    <small>Ayurvedic Supply Chain Admin</small>
                </div>
            </div>
            
            <nav class="admin-nav">
                <ul>
                    <li class="nav-item">
                        <a href="#home" class="nav-link active js-scroll" data-scroll-to="#home">
                            <i class="fas fa-home"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                            <i class="fas fa-seedling"></i> Farmers
                        </a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="approvefarmers.jsp">
                                <i class="fas fa-check-circle"></i> Approve Farmers
                            </a>
                            <a class="dropdown-item" href="farmerslist.jsp">
                                <i class="fas fa-list"></i> Farmers List
                            </a>
                            <a class="dropdown-item" href="sustainableharvests.jsp">
                                <i class="fas fa-leaf"></i> Harvest Records
                            </a>
                        </div>
                    </li>
                    <li class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                            <i class="fas fa-flask"></i> Laboratories
                        </a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="approvelabs.jsp">
                                <i class="fas fa-check-circle"></i> Approve Labs
                            </a>
                            <a class="dropdown-item" href="labslist.jsp">
                                <i class="fas fa-list"></i> Labs List
                            </a>
                            <a class="dropdown-item" href="qualitytests.jsp">
                                <i class="fas fa-vial"></i> Quality Tests
                            </a>
                        </div>
                    </li>
                    <li class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                            <i class="fas fa-mortar-pestle"></i> Processing
                        </a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="approveprocessors.jsp">
                                <i class="fas fa-check-circle"></i> Approve Processors
                            </a>
                            <a class="dropdown-item" href="processorslist.jsp">
                                <i class="fas fa-list"></i> Processors List
                            </a>
                            <a class="dropdown-item" href="processedlist.jsp">
                                <i class="fas fa-leaf"></i> Processed Herbs
                            </a>
                        </div>
                    </li>
                    <li class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                            <i class="fas fa-industry"></i> Manufacturers
                        </a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="approvemanufacturers.jsp">
                                <i class="fas fa-check-circle"></i> Approve Manufacturers
                            </a>
                            <a class="dropdown-item" href="manufacturerslist.jsp">
                                <i class="fas fa-list"></i> Manufacturers List
                            </a>
                            <a class="dropdown-item" href="formulations.jsp">
                                <i class="fas fa-prescription-bottle-alt"></i> Final Product
                            </a>
                        </div>
                    </li>
                </ul>
            </nav>
            
            <button class="logout-btn" onclick="window.location.href='index.jsp'">
                <i class="fas fa-sign-out-alt"></i> Logout
            </button>
        </div>
    </header>

   
    <section id="home" class="admin-hero animated fadeInUp">
        <div class="container">
            <div class="hero-content">
                <h1>Admin Dashboard</h1>
                <p>Welcome to AyurTraceQR Admin Portal. Monitor and manage the complete Ayurvedic herb supply chain with blockchain-based traceability and sustainability oversight.</p>
                
               
                
                <div class="blockchain-badge">
                    <i class="fas fa-link"></i> Hyperledger Fabric Network Active
                </div>
            </div>
        </div>
    </section>

   
    <section class="features-section">
        <div class="container">
            <div class="section-title">
                <h2>Admin Capabilities</h2>
                <p>Complete control over Ayurvedic herb supply chain with blockchain traceability</p>
            </div>
            
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-seedling"></i>
                    </div>
                    <h4>Farm & Collection Management</h4>
                    <p>Approve and monitor farmers, track sustainable harvesting practices, and verify GPS-tagged collection events.</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-flask"></i>
                    </div>
                    <h4>Laboratory Quality Control</h4>
                    <p>Manage lab certifications, monitor quality tests, and ensure species authentication against Ayurvedic standards.</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-mortar-pestle"></i>
                    </div>
                    <h4>Processing Oversight</h4>
                    <p>Monitor traditional processing methods, ensure proper drying and preparation, and maintain quality integrity.</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-industry"></i>
                    </div>
                    <h4>Manufacturing Control</h4>
                    <p>Approve formulations, manage QR code serialization, and ensure proper packaging and labeling compliance.</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-shield-alt"></i>
                    </div>
                    <h4>Blockchain Security</h4>
                    <p>Manage permissioned network, ensure data integrity, and maintain immutable records of all supply chain transactions.</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h4>Supply Chain Analytics</h4>
                    <p>Access comprehensive analytics on herb quality, sustainability metrics, and supply chain performance.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Blockchain Status Section -->
    <section class="blockchain-section">
        <div class="container">
            <div class="section-title">
                <h2>Blockchain Network Status</h2>
                <p>Real-time monitoring of herb traceability and sustainability verification</p>
            </div>
            
            <div class="status-cards">
                <div class="status-card">
                    <div class="status-icon">
                        <i class="fas fa-link"></i>
                    </div>
                    <h4>Network Status</h4>
                    <p>Hyperledger Fabric Network</p>
                    <span class="status-badge active">ACTIVE</span>
                </div>
                
                <div class="status-card">
                    <div class="status-icon">
                        <i class="fas fa-qrcode"></i>
                    </div>
                    <h4>QR Code Tracking</h4>
                    <p>Active QR codes in system</p>
                    <span class="status-badge active">250+ CODES</span>
                </div>
                
                <div class="status-card">
                    <div class="status-icon">
                        <i class="fas fa-leaf"></i>
                    </div>
                    <h4>Sustainability Verification</h4>
                    <p>Herb batches verified</p>
                    <span class="status-badge active">98% COMPLIANT</span>
                </div>
                
                <div class="status-card">
                    <div class="status-icon">
                        <i class="fas fa-database"></i>
                    </div>
                    <h4>Data Integrity</h4>
                    <p>Immutable records stored</p>
                    <span class="status-badge active">100% SECURE</span>
                </div>
            </div>
        </div>
    </section>

   
    <footer class="admin-footer">
        <div class="container">
            <div class="footer-content">
                <p>HerbTRACE - Ayurvedic Herb Supply Chain Management System</p>
                <p><i class="fas fa-lock"></i> Secured with Blockchain Technology | <i class="fas fa-leaf"></i> Sustainability Focused</p>
                
            </div>
        </div>
    </footer>

    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script type="text/javascript">
        
        function stickyNav() {
            const header = document.querySelector('.admin-header');
            const heroHeight = document.querySelector('.admin-hero').offsetHeight;
            
            window.addEventListener('scroll', function() {
                if (window.pageYOffset > heroHeight * 0.2) {
                    header.classList.add('sticky');
                } else {
                    header.classList.remove('sticky');
                }
            });
        }
        
       
        document.querySelectorAll('.js-scroll').forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('data-scroll-to'));
                if (target) {
                    window.scrollTo({
                        top: target.offsetTop - 70,
                        behavior: 'smooth'
                    });
                    
                    // Update active nav link
                    document.querySelectorAll('.nav-link').forEach(link => {
                        link.classList.remove('active');
                    });
                    this.classList.add('active');
                }
            });
        });
        
       
        function setCopyrightYear() {
            const year = new Date().getFullYear();
            document.getElementById('copyright-year').textContent = year;
        }
        
        // Animate stats counter
        function animateStats() {
            const statNumbers = document.querySelectorAll('.stat-number');
            statNumbers.forEach(stat => {
                const target = parseInt(stat.textContent);
                let current = 0;
                const increment = target / 50;
                const timer = setInterval(() => {
                    current += increment;
                    if (current >= target) {
                        stat.textContent = target;
                        clearInterval(timer);
                    } else {
                        stat.textContent = Math.floor(current);
                    }
                }, 30);
            });
        }
        
        // Initialize on page load
        document.addEventListener('DOMContentLoaded', function() {
            stickyNav();
            setCopyrightYear();
            
            // Animate stats when hero section is in view
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        animateStats();
                        observer.unobserve(entry.target);
                    }
                });
            }, { threshold: 0.5 });
            
            const heroSection = document.querySelector('.admin-hero');
            if (heroSection) {
                observer.observe(heroSection);
            }
        });
    </script>
</body>
</html>