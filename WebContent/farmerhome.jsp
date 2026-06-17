<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Farmer Home - HerbTRACE</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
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
            --success-green: #27ae60;
            --warning-orange: #f39c12;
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
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
        }
        
        /* Navigation Bar */
        .navbar {
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            box-shadow: 0 5px 20px rgba(45, 90, 39, 0.15);
            padding: 15px 0;
            position: relative;
            overflow: hidden;
        }
        
        .navbar::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 1%, transparent 1%);
            background-size: 20px 20px;
            opacity: 0.3;
            pointer-events: none;
        }
        
        .navbar-brand {
            color: white !important;
            font-weight: 700;
            font-size: 24px;
            display: flex;
            align-items: center;
        }
        
        .brand-herb {
            color: #e8f5e9;
            font-weight: 700;
        }
        
        .brand-trace {
            color: #ffdd40;
            font-weight: 700;
        }
        
        .navbar-brand small {
            font-size: 12px;
            opacity: 0.9;
            margin-left: 10px;
            font-weight: 400;
        }
        
        .navbar-nav .nav-link {
            color: rgba(255, 255, 255, 0.95) !important;
            font-weight: 500;
            padding: 10px 20px !important;
            margin: 0 5px;
            border-radius: 30px;
            transition: all 0.3s;
        }
        
        .navbar-nav .nav-link:hover,
        .navbar-nav .nav-link.active {
            background: rgba(255, 255, 255, 0.15);
            color: white !important;
            transform: translateY(-2px);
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
            background: rgba(255, 255, 255, 0.2);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
            font-weight: bold;
            border: 2px solid rgba(255, 255, 255, 0.3);
        }
        
        /* Hero Section */
        .hero-section {
            background: linear-gradient(rgba(45, 90, 39, 0.85), rgba(74, 124, 89, 0.9)), 
                        url('https://images.unsplash.com/photo-1615485737449-6157e44e1d0c?q=80&w=2070&auto=format&fit=crop');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 120px 0;
            text-align: center;
            margin-bottom: 80px;
            position: relative;
            overflow: hidden;
        }
        
        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url("data:image/svg+xml,%3Csvg width='200' height='200' viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M66.2,-23.4C76.4,-2.5,68.5,27.7,49.5,43.9C30.5,60.1,0.5,62.4,-21.9,51.4C-44.2,40.5,-58,16.4,-56.4,-6.9C-54.9,-30.2,-38.1,-52.6,-15.2,-60.2C7.8,-67.9,36,-60.8,66.2,-23.4Z' transform='translate(100 100) scale(1.2)' fill='%238a9b69' fill-opacity='0.1'/%3E%3C/svg%3E");
            background-size: 400px;
            opacity: 0.3;
        }
        
        .hero-content h1 {
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
            position: relative;
            z-index: 1;
        }
        
        .hero-content p {
            font-size: 20px;
            opacity: 0.95;
            max-width: 700px;
            margin: 0 auto 40px;
            line-height: 1.6;
            position: relative;
            z-index: 1;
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
            position: relative;
            z-index: 1;
            border: 3px solid rgba(255, 255, 255, 0.3);
        }
        
        .hero-icon i {
            font-size: 48px;
            color: white;
        }
        
        .hero-icon::before {
            content: '';
            position: absolute;
            width: 110px;
            height: 110px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            z-index: -1;
        }
        
        /* Action Buttons */
        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
            position: relative;
            z-index: 1;
        }
        
        .btn-hero {
            padding: 16px 40px;
            font-weight: 600;
            font-size: 18px;
            border-radius: 12px;
            border: 2px solid transparent;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 200px;
            font-family: 'Poppins', sans-serif;
        }
        
        .btn-hero i {
            margin-right: 10px;
            font-size: 20px;
        }
        
        .btn-primary-hero {
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            color: white;
            border-color: transparent;
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.3);
        }
        
        .btn-primary-hero:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(45, 90, 39, 0.4);
            background: linear-gradient(135deg, var(--dark-green), var(--primary-green));
        }
        
        .btn-secondary-hero {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 2px solid white;
            backdrop-filter: blur(10px);
        }
        
        .btn-secondary-hero:hover {
            background: white;
            color: var(--primary-green);
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(255, 255, 255, 0.2);
        }
        
        .btn-warning-hero {
            background: linear-gradient(135deg, var(--accent-gold), #e6b450);
            color: var(--dark-green);
            border-color: transparent;
            box-shadow: 0 5px 15px rgba(200, 169, 81, 0.3);
        }
        
        .btn-warning-hero:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(200, 169, 81, 0.4);
            background: linear-gradient(135deg, #d4a742, var(--accent-gold));
        }
        
        .btn-success-hero {
            background: linear-gradient(135deg, var(--light-green), #9aab79);
            color: white;
            border-color: transparent;
            box-shadow: 0 5px 15px rgba(138, 155, 105, 0.3);
        }
        
        .btn-success-hero:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(138, 155, 105, 0.4);
            background: linear-gradient(135deg, #7a8b59, var(--light-green));
        }
        
        /* Features Section */
        .features-section {
            padding: 80px 0;
            background: white;
        }
        
        .section-title {
            font-size: 36px;
            font-weight: 700;
            text-align: center;
            margin-bottom: 50px;
            color: var(--primary-green);
            position: relative;
            padding-bottom: 15px;
        }
        
        .section-title:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: linear-gradient(to right, var(--primary-green), var(--light-green));
            border-radius: 2px;
        }
        
        .feature-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            height: 100%;
            transition: all 0.4s;
            border: 2px solid var(--leaf-light);
            box-shadow: 0 10px 25px rgba(45, 90, 39, 0.08);
        }
        
        .feature-card:hover {
            transform: translateY(-15px);
            border-color: var(--secondary-green);
            box-shadow: 0 20px 40px rgba(45, 90, 39, 0.15);
        }
        
        .feature-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--secondary-green), var(--primary-green));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 25px;
            color: white;
            font-size: 32px;
            position: relative;
            overflow: hidden;
        }
        
        .feature-icon::before {
            content: '';
            position: absolute;
            width: 90px;
            height: 90px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
        }
        
        .feature-card h3 {
            font-size: 22px;
            font-weight: 600;
            margin-bottom: 15px;
            color: var(--primary-green);
        }
        
        .feature-card p {
            color: #666;
            line-height: 1.6;
        }
        
        /* Process Section */
        .process-section {
            padding: 80px 0;
            background: var(--leaf-light);
        }
        
        .process-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.1);
            transition: transform 0.3s;
            border-left: 4px solid var(--secondary-green);
        }
        
        .process-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 35px rgba(45, 90, 39, 0.15);
        }
        
        .process-number {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 20px;
            border: 3px solid white;
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.2);
        }
        
        .process-card h4 {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 15px;
            color: var(--primary-green);
        }
        
        .process-card p {
            color: #666;
            line-height: 1.6;
        }
        
        /* Stats Section */
        .stats-section {
            padding: 80px 0;
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            color: white;
            position: relative;
            overflow: hidden;
        }
        
        .stats-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url("data:image/svg+xml,%3Csvg width='200' height='200' viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M66.2,-23.4C76.4,-2.5,68.5,27.7,49.5,43.9C30.5,60.1,0.5,62.4,-21.9,51.4C-44.2,40.5,-58,16.4,-56.4,-6.9C-54.9,-30.2,-38.1,-52.6,-15.2,-60.2C7.8,-67.9,36,-60.8,66.2,-23.4Z' transform='translate(100 100) scale(1.2)' fill='%238a9b69' fill-opacity='0.1'/%3E%3C/svg%3E");
            background-size: 400px;
            opacity: 0.2;
        }
        
        .stat-item {
            text-align: center;
            margin-bottom: 30px;
            position: relative;
            z-index: 1;
        }
        
        .stat-number {
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 10px;
            color: white;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.2);
        }
        
        .stat-label {
            font-size: 16px;
            opacity: 0.95;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        /* Footer */
        .footer {
            background: var(--dark-green);
            color: white;
            padding: 40px 0;
            margin-top: 80px;
        }
        
        .footer-content {
            text-align: center;
        }
        
        .footer-logo {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 15px;
        }
        
        .footer-herb {
            color: #e8f5e9;
        }
        
        .footer-trace {
            color: #ffdd40;
        }
        
        .footer-text {
            opacity: 0.9;
            font-size: 14px;
            margin-bottom: 25px;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }
        
        .footer-links {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        
        .footer-links a {
            color: rgba(255, 255, 255, 0.9);
            text-decoration: none;
            transition: all 0.3s;
        }
        
        .footer-links a:hover {
            color: var(--accent-gold);
            transform: translateY(-2px);
        }
        
        .copyright {
            opacity: 0.7;
            font-size: 12px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            padding-top: 20px;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .hero-content h1 {
                font-size: 36px;
            }
            
            .hero-content p {
                font-size: 18px;
                padding: 0 20px;
            }
            
            .action-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .btn-hero {
                width: 100%;
                max-width: 300px;
            }
            
            .section-title {
                font-size: 28px;
            }
            
            .navbar-nav {
                text-align: center;
                margin-top: 15px;
            }
            
            .navbar-nav .nav-link {
                margin: 5px 0;
            }
            
            .user-info {
                justify-content: center;
                margin-top: 15px;
                margin-left: 0;
            }
        }
        
        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .fade-in {
            animation: fadeIn 0.8s ease-out;
        }
        
        /* Logout Button */
        .btn-logout {
            background: rgba(139, 0, 0, 0.2);
            color: white;
            border: 1px solid rgba(139, 0, 0, 0.4);
            border-radius: 20px;
            padding: 8px 20px;
            transition: all 0.3s;
        }
        
        .btn-logout:hover {
            background: rgba(139, 0, 0, 0.3);
            border-color: rgba(139, 0, 0, 0.6);
            transform: translateY(-2px);
        }
        
        /* Leaf Decorations */
        .leaf-decoration {
            position: absolute;
            opacity: 0.1;
            z-index: 0;
            pointer-events: none;
        }
        
        .leaf-1 {
            top: 10%;
            right: 5%;
            width: 150px;
            height: 150px;
            transform: rotate(45deg);
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
            background-size: contain;
        }
        
        .leaf-2 {
            bottom: 20%;
            left: 3%;
            width: 100px;
            height: 100px;
            transform: rotate(120deg);
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
            background-size: contain;
        }
        
        .blockchain-badge {
            background: linear-gradient(45deg, var(--primary-green), var(--light-green));
            color: white;
            padding: 8px 20px;
            border-radius: 30px;
            font-size: 14px;
            font-weight: 600;
            display: inline-block;
            margin-top: 15px;
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.2);
        }
    </style>
</head>
<body>
    <!-- Leaf Decorations -->
    <div class="leaf-decoration leaf-1"></div>
    <div class="leaf-decoration leaf-2"></div>

    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="farmerhome.jsp">
                <span class="brand-herb">Herb</span><span class="brand-trace">TRACE</span>
                <small>Farmer Portal</small>
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="farmerhome.jsp"><i class="fas fa-home me-1"></i> Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="addherb.jsp"><i class="fas fa-plus-circle me-1"></i> Add Herb Collection</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="viewmyherbs.jsp"><i class="fas fa-seedling me-1"></i> My Herbs</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="farmermyproducts.jsp"><i class="fas fa-qrcode me-1"></i> Herb QR Codes</a>
                    </li>
                </ul>
                
                <div class="user-info">
                    <div class="user-avatar">
                        <i class="fas fa-user-farmer"></i>
                    </div>
                    <div class="d-none d-md-block">
                        <div class="fw-bold">Farmer Account</div>
                        <small>Sustainable Collector</small>
                    </div>
                    <a href="index.jsp" class="btn btn-logout btn-sm ms-3">
                        <i class="fas fa-sign-out-alt me-1"></i> Logout
                    </a>
                </div>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section fade-in">
        <div class="container">
            <div class="hero-content">
                <div class="hero-icon">
                    <i class="fas fa-seedling"></i>
                </div>
                <h1>Welcome Farmer</h1>
                <p>Start the traceability journey by registering sustainable herb collections with GPS tagging. Your ethical practices build trust throughout the Ayurvedic supply chain.</p>
                
                <div class="action-buttons">
                    <a href="addherb.jsp" class="btn-hero btn-primary-hero">
                        <i class="fas fa-plus-circle"></i> Record New Collection
                    </a>
                    <a href="viewmyherbs.jsp" class="btn-hero btn-secondary-hero">
                        <i class="fas fa-eye"></i> View My Collections
                    </a>
                    <a href="farmermyproducts.jsp" class="btn-hero btn-warning-hero">
                        <i class="fas fa-qrcode"></i> Herb QR Codes
                    </a>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features-section">
        <div class="container">
            <h2 class="section-title">Farmer Capabilities</h2>
            
            <div class="row g-4">
                <div class="col-lg-3 col-md-6">
                    <div class="feature-card fade-in" style="animation-delay: 0.1s;">
                        <div class="feature-icon">
                            <i class="fas fa-map-marker-alt"></i>
                        </div>
                        <h3>GPS-tagged Collection</h3>
                        <p>Record herb collection with precise GPS coordinates to ensure geographic authenticity and sustainable harvesting practices.</p>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6">
                    <div class="feature-card fade-in" style="animation-delay: 0.2s;">
                        <div class="feature-icon">
                            <i class="fas fa-qrcode"></i>
                        </div>
                        <h3>Generate QR Codes</h3>
                        <p>Create unique QR codes for each herb batch that customers can scan to verify origin and view collection details.</p>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6">
                    <div class="feature-card fade-in" style="animation-delay: 0.3s;">
                        <div class="feature-icon">
                            <i class="fas fa-leaf"></i>
                        </div>
                        <h3>Sustainability Tracking</h3>
                        <p>Document sustainable harvesting methods and wild collection practices to support eco-friendly Ayurvedic products.</p>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6">
                    <div class="feature-card fade-in" style="animation-delay: 0.4s;">
                        <div class="feature-icon">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <h3>Track Herb Journey</h3>
                        <p>Monitor your herbs as they move through labs, processing units, and manufacturers in the supply chain.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Process Section -->
    <section class="process-section">
        <div class="container">
            <h2 class="section-title">Sustainable Collection Process</h2>
            
            <div class="row g-4">
                <div class="col-lg-6">
                    <div class="process-card fade-in" style="animation-delay: 0.1s;">
                        <div class="process-number">1</div>
                        <h4>GPS Location Recording</h4>
                        <p>Record the exact GPS coordinates of your herb collection site. This ensures geographic authenticity and helps monitor sustainable harvesting zones.</p>
                    </div>
                </div>
                
                <div class="col-lg-6">
                    <div class="process-card fade-in" style="animation-delay: 0.2s;">
                        <div class="process-number">2</div>
                        <h4>Collection Details</h4>
                        <p>Document herb species, collection date, quantity, and harvesting method. Include sustainability practices and traditional collection knowledge.</p>
                    </div>
                </div>
                
                <div class="col-lg-6">
                    <div class="process-card fade-in" style="animation-delay: 0.3s;">
                        <div class="process-number">3</div>
                        <h4>QR Code Generation</h4>
                        <p>Our system generates a unique QR code for each herb batch. This code will track the herb through the entire supply chain.</p>
                    </div>
                </div>
                
                <div class="col-lg-6">
                    <div class="process-card fade-in" style="animation-delay: 0.4s;">
                        <div class="process-number">4</div>
                        <h4>Ship to Laboratory</h4>
                        <p>Once registered, your herbs are ready for laboratory testing. The QR code ensures traceability throughout authentication and quality testing.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-logo">
                    <span class="footer-herb">Herb</span><span class="footer-trace">TRACE</span>
                </div>
                <p class="footer-text">Ayurvedic Herb Supply Chain System - Farmer Portal. Track, manage, and authenticate your sustainable herb collections with complete transparency from farm to formulation.</p>
                
                <div class="footer-links">
                    <a href="index.jsp"><i class="fas fa-home me-1"></i> Home</a>
                    <a href="addherb.jsp"><i class="fas fa-plus-circle me-1"></i> Add Herb</a>
                    <a href="viewmyherbs.jsp"><i class="fas fa-seedling me-1"></i> My Herbs</a>
                    <a href="farmermyproducts.jsp"><i class="fas fa-qrcode me-1"></i> QR Codes</a>
                </div>
                
                <div class="copyright">
                    HerbTRACE Farmer Portal | Designed for sustainable Ayurvedic herb traceability
                </div>
            </div>
        </div>
    </footer>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Intersection Observer for animations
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
        
        // Observe elements for animation
        document.querySelectorAll('.feature-card, .process-card').forEach(card => {
            observer.observe(card);
        });
        
        // Smooth scrolling for anchor links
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
        
        // Animated counter for stats
        function animateCounter(elementId, start, end, duration) {
            let startTimestamp = null;
            const step = (timestamp) => {
                if (!startTimestamp) startTimestamp = timestamp;
                const progress = Math.min((timestamp - startTimestamp) / duration, 1);
                const value = Math.floor(progress * (end - start) + start);
                document.getElementById(elementId).textContent = 
                    elementId === 'sustainabilityScore' ? `${value}%` : value;
                if (progress < 1) {
                    window.requestAnimationFrame(step);
                }
            };
            window.requestAnimationFrame(step);
        }
        
        // Initialize counters after page load
        document.addEventListener('DOMContentLoaded', function() {
            setTimeout(() => {
                animateCounter('herbsCollected', 0, 42, 1500);
                animateCounter('qrGenerated', 0, 38, 1500);
                animateCounter('sustainabilityScore', 0, 92, 1500);
                animateCounter('chainVerified', 0, 156, 1500);
            }, 1000);
        });
    </script>
</body>
</html>