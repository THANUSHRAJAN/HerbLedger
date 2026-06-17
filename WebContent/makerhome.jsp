<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Maker Dashboard - SCM TRACE</title>
    
    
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
            background-color: #f5f7fa;
            color: #333;
        }
        
      
        .navbar {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.1);
            padding: 15px 0;
        }
        
        .navbar-brand {
            color: white !important;
            font-weight: 700;
            font-size: 24px;
            display: flex;
            align-items: center;
        }
        
        .navbar-brand span {
            color: #2ecc71;
        }
        
        .navbar-brand small {
            font-size: 12px;
            opacity: 0.8;
            margin-left: 10px;
        }
        
        .navbar-nav .nav-link {
            color: rgba(255, 255, 255, 0.9) !important;
            font-weight: 500;
            padding: 10px 20px !important;
            margin: 0 5px;
            border-radius: 5px;
            transition: all 0.3s;
        }
        
        .navbar-nav .nav-link:hover,
        .navbar-nav .nav-link.active {
            background: rgba(255, 255, 255, 0.1);
            color: white !important;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            color: white;
            margin-left: 20px;
        }
        
        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: white;
            color: var(--secondary-color);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
            font-weight: bold;
        }
        
      
        .hero-section {
            background: linear-gradient(rgba(44, 62, 80, 0.9), rgba(52, 152, 219, 0.9)), 
                        url('https://www.manufacturingtodayindia.com/indias-manufacturing-seeing-success-across-industries');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 100px 0;
            border-radius: 0 0 20px 20px;
            margin-bottom: 50px;
        }
        
        .hero-content {
            text-align: center;
        }
        
        .hero-icon {
            width: 100px;
            height: 100px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
        }
        
        .hero-icon i {
            font-size: 48px;
            color: white;
        }
        
        .hero-content h1 {
            font-size: 42px;
            font-weight: 700;
            margin-bottom: 20px;
        }
        
        .hero-content p {
            font-size: 18px;
            opacity: 0.9;
            max-width: 600px;
            margin: 0 auto 30px;
        }
        
        .cta-buttons .btn {
            padding: 12px 30px;
            font-weight: 600;
            border-radius: 10px;
            margin: 0 10px;
        }
        
      
        .stats-section {
            margin-bottom: 50px;
        }
        
        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s, box-shadow 0.3s;
            height: 100%;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
        }
        
        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 20px;
            font-size: 24px;
            color: white;
        }
        
        .stat-icon.products {
            background: linear-gradient(45deg, #3498db, #2c3e50);
        }
        
        .stat-icon.qr-codes {
            background: linear-gradient(45deg, #2ecc71, #27ae60);
        }
        
        .stat-icon.pending {
            background: linear-gradient(45deg, #f39c12, #e67e22);
        }
        
        .stat-icon.revenue {
            background: linear-gradient(45deg, #9b59b6, #8e44ad);
        }
        
        .stat-number {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 5px;
        }
        
        .stat-label {
            color: #6c757d;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        
        .quick-actions {
            margin-bottom: 50px;
        }
        
        .section-title {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 30px;
            color: var(--primary-color);
            position: relative;
            padding-bottom: 10px;
        }
        
        .section-title:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 60px;
            height: 3px;
            background: var(--secondary-color);
            border-radius: 2px;
        }
        
        .action-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            transition: all 0.3s;
            height: 100%;
            border: 2px solid transparent;
        }
        
        .action-card:hover {
            border-color: var(--secondary-color);
            transform: translateY(-5px);
        }
        
        .action-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(45deg, var(--secondary-color), var(--primary-color));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            color: white;
            font-size: 32px;
        }
        
        .action-card h4 {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 15px;
            color: var(--primary-color);
        }
        
        .action-card p {
            color: #6c757d;
            margin-bottom: 20px;
            font-size: 14px;
        }
        
        .btn-action {
            background: linear-gradient(45deg, var(--secondary-color), var(--primary-color));
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s;
        }
        
        .btn-action:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.4);
        }
        
       
        .recent-products {
            margin-bottom: 50px;
        }
        
        .product-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s;
            height: 100%;
        }
        
        .product-card:hover {
            transform: translateY(-5px);
        }
        
        .product-image {
            height: 200px;
            background: linear-gradient(45deg, #f8f9fa, #e9ecef);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        .qr-preview {
            width: 150px;
            height: 150px;
            background: white;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 2px dashed #dee2e6;
        }
        
        .qr-preview i {
            font-size: 48px;
            color: var(--secondary-color);
        }
        
        .product-info {
            padding: 20px;
        }
        
        .product-info h5 {
            font-weight: 600;
            margin-bottom: 10px;
            color: var(--primary-color);
        }
        
        .product-meta {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            font-size: 13px;
        }
        
        .product-meta span {
            color: #6c757d;
        }
        
        .status-badge {
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }
        
        .status-active {
            background: rgba(46, 204, 113, 0.1);
            color: var(--success-color);
        }
        
        .status-pending {
            background: rgba(243, 156, 18, 0.1);
            color: var(--warning-color);
        }
        
      
        .process-timeline {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            margin-bottom: 50px;
        }
        
        .timeline-step {
            display: flex;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 30px;
            border-bottom: 1px solid #e9ecef;
            position: relative;
        }
        
        .timeline-step:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }
        
        .step-icon {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 20px;
            flex-shrink: 0;
            color: var(--secondary-color);
            font-size: 20px;
        }
        
        .step-content {
            flex: 1;
        }
        
        .step-content h6 {
            font-weight: 600;
            margin-bottom: 5px;
            color: var(--primary-color);
        }
        
        .step-content p {
            color: #6c757d;
            font-size: 14px;
            margin-bottom: 0;
        }
        
        .step-arrow {
            color: #dee2e6;
            font-size: 20px;
        }
        
       
        .footer {
            background: var(--primary-color);
            color: white;
            padding: 30px 0;
            margin-top: 50px;
            border-radius: 20px 20px 0 0;
        }
        
        .footer-content {
            text-align: center;
        }
        
        .footer-logo {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 10px;
        }
        
        .footer-logo span {
            color: #2ecc71;
        }
        
        .footer-text {
            opacity: 0.8;
            font-size: 14px;
            margin-bottom: 20px;
        }
        
        .footer-links a {
            color: rgba(255, 255, 255, 0.8);
            margin: 0 10px;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .footer-links a:hover {
            color: white;
        }
        
        
        @media (max-width: 768px) {
            .hero-content h1 {
                font-size: 32px;
            }
            
            .hero-content p {
                font-size: 16px;
            }
            
            .cta-buttons .btn {
                display: block;
                margin: 10px 0;
            }
            
            .section-title {
                font-size: 24px;
            }
            
            .navbar-nav {
                text-align: center;
                margin-top: 10px;
            }
        }
        
       
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .fade-in {
            animation: fadeIn 0.5s ease-out;
        }
    </style>
</head>
<body>

    
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
                SCM <span>TRACE</span>
                <small>Maker Portal</small>
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="#"><i class="fas fa-home me-1"></i> Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="addproduct.jsp"><i class="fas fa-industry me-1"></i> Manufacturing</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#"><i class="fas fa-chart-line me-1"></i> Analytics</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#"><i class="fas fa-cog me-1"></i> Settings</a>
                    </li>
                </ul>
                
                <div class="user-info">
                    <div class="user-avatar">
                        <i class="fas fa-user"></i>
                    </div>
                    <div>
                        <div class="fw-bold">Maker Account</div>
                        <small>Manufacturer</small>
                    </div>
                </div>
            </div>
        </div>
    </nav>

   
    <section class="hero-section">
        <div class="container">
            <div class="hero-content fade-in">
                <div class="hero-icon">
                    <i class="fas fa-industry"></i>
                </div>
                <h1>Maker Dashboard</h1>
                <p>Track, manage, and authenticate your products throughout the supply chain. Generate QR codes, monitor production, and ensure product authenticity from origin to consumer.</p>
                <div class="cta-buttons">
                    <a href="#quick-actions" class="btn btn-success btn-lg"><i class="fas fa-plus-circle me-2"></i> Add New Product</a>
                    <a href="#recent-products" class="btn btn-outline-light btn-lg"><i class="fas fa-qrcode me-2"></i> View All Products</a>
                </div>
            </div>
        </div>
    </section>

    

  
    <section class="quick-actions" id="quick-actions">
        <div class="container">
            <h2 class="section-title">Quick Actions</h2>
            <div class="row g-4">
                <div class="col-lg-3 col-md-6 fade-in" style="animation-delay: 0.1s;">
                    <div class="action-card">
                        <div class="action-icon">
                            <i class="fas fa-plus-circle"></i>
                        </div>
                        <h4>Register Product</h4>
                        <p>Add new products to the supply chain with origin details and specifications</p>
                        <button class="btn btn-action" onclick="window.location.href='makerreg.jsp'">
                            <i class="fas fa-plus me-2"></i> Add Product
                        </button>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6 fade-in" style="animation-delay: 0.2s;">
                    <div class="action-card">
                        <div class="action-icon">
                            <i class="fas fa-qrcode"></i>
                        </div>
                        <h4>Generate QR</h4>
                        <p>Create unique QR codes for product authentication and traceability</p>
                        <button class="btn btn-action">
                            <i class="fas fa-barcode me-2"></i> Generate Code
                        </button>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6 fade-in" style="animation-delay: 0.3s;">
                    <div class="action-card">
                        <div class="action-icon">
                            <i class="fas fa-eye"></i>
                        </div>
                        <h4>Track Products</h4>
                        <p>Monitor your products through the entire supply chain journey</p>
                        <button class="btn btn-action">
                            <i class="fas fa-search me-2"></i> View Tracking
                        </button>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6 fade-in" style="animation-delay: 0.4s;">
                    <div class="action-card">
                        <div class="action-icon">
                            <i class="fas fa-chart-bar"></i>
                        </div>
                        <h4>View Reports</h4>
                        <p>Access detailed analytics and reports on product performance</p>
                        <button class="btn btn-action">
                            <i class="fas fa-chart-pie me-2"></i> View Reports
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </section>

 

    <section class="process-timeline">
        <div class="container">
            <h2 class="section-title mb-4">Supply Chain Process</h2>
            <div class="row">
                <div class="col-lg-8 mx-auto">
                    <div class="timeline-step">
                        <div class="step-icon">
                            <i class="fas fa-industry"></i>
                        </div>
                        <div class="step-content">
                            <h6>Product Creation</h6>
                            <p>Register products with origin details, production dates, and specifications</p>
                        </div>
                        <div class="step-arrow">
                            <i class="fas fa-arrow-right"></i>
                        </div>
                    </div>
                    
                    <div class="timeline-step">
                        <div class="step-icon">
                            <i class="fas fa-qrcode"></i>
                        </div>
                        <div class="step-content">
                            <h6>QR Code Generation</h6>
                            <p>Generate unique QR codes for each product to begin traceability</p>
                        </div>
                        <div class="step-arrow">
                            <i class="fas fa-arrow-right"></i>
                        </div>
                    </div>
                    
                    <div class="timeline-step">
                        <div class="step-icon">
                            <i class="fas fa-truck"></i>
                        </div>
                        <div class="step-content">
                            <h6>Ship to Processor</h6>
                            <p>Products are shipped to processors for quality checks and packaging</p>
                        </div>
                        <div class="step-arrow">
                            <i class="fas fa-arrow-right"></i>
                        </div>
                    </div>
                    
                    <div class="timeline-step">
                        <div class="step-icon">
                            <i class="fas fa-check-circle"></i>
                        </div>
                        <div class="step-content">
                            <h6>Consumer Verification</h6>
                            <p>Customers scan QR codes to verify authenticity and view origin details</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-logo">SCM <span>TRACE</span></div>
                <p class="footer-text">Supply Chain Management System - Maker Portal</p>
                
            </div>
        </div>
    </footer>

    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if(target) {
                    target.scrollIntoView({
                        behavior: 'smooth'
                    });
                }
            });
        });
        
        
        const observerOptions = {
            threshold: 0.1,
            rootMargin: '0px 0px -50px 0px'
        };
        
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('fade-in');
                }
            });
        }, observerOptions);
        
       
        document.querySelectorAll('.stat-card, .action-card, .product-card').forEach(card => {
            observer.observe(card);
        });
        
        
        function updateStats() {
            const stats = document.querySelectorAll('.stat-number');
            stats.forEach(stat => {
                const target = parseInt(stat.textContent);
                let current = 0;
                const increment = target / 50;
                
                const timer = setInterval(() => {
                    current += increment;
                    if (current >= target) {
                        current = target;
                        clearInterval(timer);
                    }
                    stat.textContent = Math.floor(current).toLocaleString();
                }, 30);
            });
        }
        
        
        window.addEventListener('load', updateStats);
    </script>
</body>
</html>