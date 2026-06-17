<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    HttpSession s = request.getSession(false);
    if (s == null || s.getAttribute("email") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
    
    String processorName = (String) s.getAttribute("name");
    String processorEmail = (String) s.getAttribute("email");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Processor Dashboard | HerbTRACE</title>
    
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
            --processor-orange: #e67e22;
            --warning-orange: #f39c12;
            --success-green: #27ae60;
            --light-bg: #f9fdf8;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background-color: var(--light-bg);
            color: #333;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
        }

        /* Header */
        .header {
            background: white;
            box-shadow: 0 4px 20px rgba(45, 90, 39, 0.15);
            position: sticky;
            top: 0;
            z-index: 1000;
            border-bottom: 3px solid var(--leaf-light);
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1.2rem 2rem;
            max-width: 1400px;
            margin: 0 auto;
            width: 100%;
        }

        .logo-container {
            display: flex;
            align-items: center;
            gap: 1.2rem;
        }

        .logo-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 28px;
            box-shadow: 0 8px 20px rgba(230, 126, 34, 0.2);
            position: relative;
            overflow: hidden;
        }

        .logo-icon::before {
            content: '';
            position: absolute;
            width: 70px;
            height: 70px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
        }

        .logo-text h1 {
            font-size: 1.8rem;
            color: var(--primary-green);
            font-weight: 800;
            line-height: 1.2;
        }

        .logo-text p {
            font-size: 0.9rem;
            color: var(--light-green);
            margin-top: 2px;
            font-weight: 500;
        }

        .brand-highlight {
            color: var(--processor-orange);
        }

        .nav-links {
            display: flex;
            gap: 1.5rem;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: var(--primary-green);
            font-weight: 600;
            font-size: 0.95rem;
            padding: 0.8rem 1.2rem;
            border-radius: 12px;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.8rem;
            position: relative;
            overflow: hidden;
            background: var(--leaf-light);
        }

        .nav-links a i {
            font-size: 1.2rem;
            color: var(--secondary-green);
        }

        .nav-links a:hover {
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(230, 126, 34, 0.2);
        }

        .nav-links a:hover i {
            color: white;
        }

        .nav-links a.active {
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            color: white;
            box-shadow: 0 8px 20px rgba(230, 126, 34, 0.3);
        }

        .nav-links a.active i {
            color: white;
        }

        .logout-btn {
            background: linear-gradient(135deg, #e74c3c, #c0392b);
            color: white;
            padding: 0.8rem 1.8rem;
            border-radius: 12px;
            display: flex;
            align-items: center;
            gap: 0.8rem;
            transition: all 0.3s ease;
            font-weight: 600;
            border: none;
            cursor: pointer;
        }

        .logout-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(231, 76, 60, 0.3);
            background: linear-gradient(135deg, #c0392b, #e74c3c);
        }

        .mobile-menu-btn {
            display: none;
            background: none;
            border: none;
            font-size: 1.5rem;
            color: var(--primary-green);
            cursor: pointer;
            padding: 0.5rem;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .mobile-menu-btn:hover {
            background-color: var(--leaf-light);
        }

        /* Main Content */
        .main-content {
            flex: 1;
            max-width: 1400px;
            margin: 0 auto;
            padding: 2rem;
            width: 100%;
        }

        /* Welcome Section */
        .welcome-section {
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            border-radius: 25px;
            padding: 3.5rem;
            color: white;
            margin-bottom: 2.5rem;
            position: relative;
            overflow: hidden;
            box-shadow: 0 15px 40px rgba(230, 126, 34, 0.2);
            border: 3px solid rgba(255, 255, 255, 0.2);
        }

        .welcome-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: url('https://images.unsplash.com/photo-1559056199-5a0e5b21f5bc?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80');
            background-size: cover;
            background-position: center;
            opacity: 0.08;
        }

        .welcome-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            position: relative;
            z-index: 1;
        }

        .welcome-text h2 {
            font-size: 2.8rem;
            margin-bottom: 1.2rem;
            font-weight: 700;
            color: white;
        }

        .welcome-text p {
            font-size: 1.2rem;
            opacity: 0.95;
            max-width: 700px;
            line-height: 1.6;
            margin-bottom: 1.5rem;
        }

        .processor-info {
            display: flex;
            gap: 1.5rem;
            flex-wrap: wrap;
            margin-top: 1.5rem;
        }

        .info-badge {
            background: rgba(255, 255, 255, 0.15);
            padding: 0.8rem 1.5rem;
            border-radius: 12px;
            display: flex;
            align-items: center;
            gap: 0.8rem;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .info-badge i {
            color: var(--accent-gold);
        }

        .processor-icon {
            font-size: 6rem;
            opacity: 0.2;
            animation: pulse 3s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }

        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 1.8rem;
            margin-bottom: 3rem;
        }

        .stat-card {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.1);
            display: flex;
            align-items: center;
            gap: 1.5rem;
            transition: all 0.4s ease;
            border-left: 5px solid var(--processor-orange);
            position: relative;
            overflow: hidden;
            border: 2px solid var(--leaf-light);
        }

        .stat-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 40px rgba(45, 90, 39, 0.15);
            border-color: var(--processor-orange);
        }

        .stat-icon {
            width: 70px;
            height: 70px;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: white;
            position: relative;
            z-index: 1;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
        }

        .pending-icon { background: linear-gradient(135deg, var(--warning-orange), #e67e22); }
        .processing-icon { background: linear-gradient(135deg, var(--processor-orange), #d35400); }
        .completed-icon { background: linear-gradient(135deg, var(--success-green), #27ae60); }
        .quality-icon { background: linear-gradient(135deg, var(--secondary-green), var(--primary-green)); }

        .stat-info {
            flex: 1;
        }

        .stat-info h3 {
            font-size: 2.5rem;
            color: var(--primary-green);
            margin-bottom: 0.3rem;
            font-weight: 700;
        }

        .stat-info p {
            color: var(--light-green);
            font-weight: 600;
            font-size: 1rem;
        }

        /* Features Section */
        .features-section {
            margin-bottom: 3rem;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2.5rem;
        }

        .section-header h2 {
            font-size: 2rem;
            color: var(--primary-green);
            font-weight: 700;
            position: relative;
            padding-left: 1.2rem;
        }

        .section-header h2::before {
            content: '';
            position: absolute;
            left: 0;
            top: 50%;
            transform: translateY(-50%);
            width: 5px;
            height: 80%;
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            border-radius: 3px;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 2rem;
        }

        .feature-card {
            background: white;
            border-radius: 20px;
            padding: 2.5rem;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.1);
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
            border: 2px solid var(--leaf-light);
        }

        .feature-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(45, 90, 39, 0.15);
            border-color: var(--processor-orange);
        }

        .feature-card.urgent::before {
            background: linear-gradient(135deg, var(--warning-orange), #e67e22);
        }

        .feature-card.priority::before {
            background: linear-gradient(135deg, var(--secondary-green), var(--primary-green));
        }

        .feature-icon {
            font-size: 3.5rem;
            margin-bottom: 1.5rem;
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .feature-card h3 {
            font-size: 1.6rem;
            margin-bottom: 1rem;
            color: var(--primary-green);
            font-weight: 700;
        }

        .feature-card p {
            color: var(--light-green);
            margin-bottom: 2rem;
            line-height: 1.6;
            font-size: 1.1rem;
        }

        .feature-btn {
            display: inline-flex;
            align-items: center;
            gap: 0.8rem;
            padding: 1rem 2.2rem;
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            color: white;
            text-decoration: none;
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            font-size: 1.1rem;
        }

        .feature-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(230, 126, 34, 0.3);
            background: linear-gradient(135deg, var(--warning-orange), var(--processor-orange));
        }

        /* Footer */
        .footer {
            background: var(--dark-green);
            color: white;
            padding: 2.5rem;
            text-align: center;
            margin-top: auto;
            position: relative;
            overflow: hidden;
            border-top: 3px solid var(--leaf-light);
        }

        .footer::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
        }

        .footer-content {
            max-width: 1400px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        .footer p {
            opacity: 0.9;
            font-size: 1rem;
            margin-bottom: 0.5rem;
        }

        .footer-brand {
            color: var(--accent-gold);
            font-weight: 700;
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            .navbar {
                padding: 1rem;
            }
            
            .nav-links {
                gap: 1rem;
            }
            
            .main-content {
                padding: 1.5rem;
            }
            
            .welcome-section {
                padding: 2.5rem;
            }
            
            .welcome-text h2 {
                font-size: 2.2rem;
            }
        }

        @media (max-width: 768px) {
            .mobile-menu-btn {
                display: block;
            }
            
            .nav-links {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100vh;
                background: white;
                flex-direction: column;
                padding: 2rem;
                gap: 1.5rem;
                transform: translateX(-100%);
                opacity: 0;
                visibility: hidden;
                transition: all 0.4s ease;
                z-index: 1001;
                justify-content: flex-start;
                padding-top: 5rem;
            }
            
            .nav-links.active {
                transform: translateX(0);
                opacity: 1;
                visibility: visible;
            }
            
            .nav-links a {
                font-size: 1.1rem;
                padding: 1rem 1.5rem;
                width: 100%;
                justify-content: flex-start;
            }
            
            .welcome-header {
                flex-direction: column;
                gap: 2rem;
            }
            
            .processor-icon {
                align-self: flex-end;
            }
            
            .stats-grid {
                grid-template-columns: 1fr;
            }
            
            .features-grid {
                grid-template-columns: 1fr;
            }
            
            .section-header {
                flex-direction: column;
                gap: 1.5rem;
                align-items: flex-start;
            }
        }

        @media (max-width: 480px) {
            .logo-text h1 {
                font-size: 1.5rem;
            }
            
            .welcome-text h2 {
                font-size: 1.8rem;
            }
            
            .feature-card {
                padding: 2rem;
            }
            
            .stat-card {
                padding: 1.5rem;
            }
            
            .stat-info h3 {
                font-size: 2rem;
            }
        }

        /* Animations */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .fade-in {
            animation: fadeIn 0.6s ease-out;
        }

        /* Badges */
        .urgent-badge {
            display: inline-block;
            background: linear-gradient(135deg, var(--warning-orange), #e67e22);
            color: white;
            padding: 0.3rem 1rem;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
            margin-left: 0.8rem;
        }

        /* Status Indicators */
        .status-indicator {
            display: inline-block;
            width: 10px;
            height: 10px;
            border-radius: 50%;
            margin-right: 8px;
        }

        .status-pending { background-color: var(--warning-orange); }
        .status-processing { background-color: var(--processor-orange); }
        .status-completed { background-color: var(--success-green); }
    </style>
</head>
<body>
    <!-- Header -->
    <header class="header fade-in">
        <nav class="navbar">
            <div class="logo-container">
                <div class="logo-icon">
                    <i class="fas fa-industry"></i>
                </div>
                <div class="logo-text">
                    <h1><span class="brand-highlight">AyurTraceQR</span> Processor</h1>
                    <p>Ayurvedic Herb Processing & Formulation</p>
                </div>
            </div>

            <button class="mobile-menu-btn" id="mobileMenuBtn">
                <i class="fas fa-bars"></i>
            </button>

            <div class="nav-links" id="navLinks">
                <a href="#" class="active">
                    <i class="fas fa-home"></i>
                    Dashboard
                </a>
                <a href="processingrequests.jsp">
                    <i class="fas fa-inbox"></i>
                    Processing Requests
                </a>
                <a href="forwardtoprocess.jsp">
                    <i class="fas fa-flask"></i>
                    Forward to Manufacturer
                </a>
                <a href="processedproducts.jsp">
                    <i class="fas fa-boxes"></i>
                    Processed Products
                </a>
                <button class="logout-btn" id="logoutBtn">
                    <i class="fas fa-sign-out-alt"></i>
                    Logout
                </button>
            </div>
        </nav>
    </header>

    <!-- Main Content -->
    <main class="main-content fade-in">
        <!-- Welcome Section -->
        <section class="welcome-section">
            <div class="welcome-header">
                <div class="welcome-text">
                    <h2>Welcome, <%= processorName != null ? processorName : "Processor" %>!</h2>
                    <p>Transform tested Ayurvedic herbs into premium formulations. Manage processing batches, ensure quality standards, and maintain complete traceability through every step of the processing journey.</p>
                    
                    <div class="processor-info">
                        <div class="info-badge">
                            <i class="fas fa-id-badge"></i>
                            <span><%= processorName != null ? processorName : "Certified Processor" %></span>
                        </div>
                        <div class="info-badge">
                            <i class="fas fa-envelope"></i>
                            <span><%= processorEmail != null ? processorEmail : "" %></span>
                        </div>
                        <div class="info-badge">
                            <i class="fas fa-shield-alt"></i>
                            <span>GMP Certified Processing</span>
                        </div>
                    </div>
                </div>
                <div class="processor-icon">
                    <i class="fas fa-mortar-pestle"></i>
                </div>
            </div>
        </section>

        

        <!-- Quick Actions Section -->
        <section class="features-section">
            <div class="section-header">
                <h2>Quick Actions</h2>
                <a href="processingrequests.jsp" class="feature-btn">
                    <i class="fas fa-list"></i> View All Requests
                </a>
            </div>
            
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-mortar-pestle"></i>
                    </div>
                    <h3>Start New Processing</h3>
                    <p>Begin processing of tested herb batches into Ayurvedic formulations with complete documentation and quality checks.</p>
                    <a href="processingrequests.jsp" class="feature-btn">
                        <i class="fas fa-play-circle"></i> Start Processing
                    </a>
                </div>
                
                <div class="feature-card urgent">
                    <div class="feature-icon">
                        <i class="fas fa-exclamation-triangle"></i>
                    </div>
                    <h3>Urgent Batches <span class="urgent-badge">3 NEW</span></h3>
                    <p>Priority herb batches requiring immediate processing for time-sensitive formulations and customer orders.</p>
                    <a href="processingrequests.jsp?priority=urgent" class="feature-btn">
                        <i class="fas fa-bolt"></i> Handle Urgent
                    </a>
                </div>
                
                <div class="feature-card priority">
                    <div class="feature-icon">
                        <i class="fas fa-flask"></i>
                    </div>
                    <h3>Send to Laboratory</h3>
                    <p>Forward processed formulations to laboratory for quality testing and certification before distribution.</p>
                    <a href="forwardtolab.jsp" class="feature-btn">
                        <i class="fas fa-share-square"></i> Forward to Lab
                    </a>
                </div>
            </div>
        </section>
    </main>

    <!-- Footer -->
    <footer class="footer fade-in">
        <div class="footer-content">
            <p><span class="footer-brand">HerbTRACE</span> | Processor Module</p>
            <p>Ayurvedic Herb Processing & Supply Chain Management System</p>
            
        </div>
    </footer>

    <script>
        // Mobile menu toggle
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const navLinks = document.getElementById('navLinks');
        
        mobileMenuBtn.addEventListener('click', () => {
            navLinks.classList.toggle('active');
            mobileMenuBtn.innerHTML = navLinks.classList.contains('active') 
                ? '<i class="fas fa-times"></i>' 
                : '<i class="fas fa-bars"></i>';
        });

        // Close menu when clicking outside
        document.addEventListener('click', (e) => {
            if (!navLinks.contains(e.target) && !mobileMenuBtn.contains(e.target)) {
                navLinks.classList.remove('active');
                mobileMenuBtn.innerHTML = '<i class="fas fa-bars"></i>';
            }
        });

        // Logout button
        document.getElementById('logoutBtn').addEventListener('click', function(e) {
            e.preventDefault();
            if (confirm('Are you sure you want to logout?')) {
                window.location.href = 'index.jsp';
            }
        });

        // Update stats dynamically
        function updateStats() {
            document.getElementById('pendingCount').textContent = Math.floor(Math.random() * 15) + 8;
            document.getElementById('processingCount').textContent = Math.floor(Math.random() * 12) + 4;
            document.getElementById('completedCount').textContent = Math.floor(Math.random() * 20) + 40;
            document.getElementById('qualityCount').textContent = (98 + Math.random()).toFixed(1) + '%';
        }

        // Update stats every 30 seconds
        setInterval(updateStats, 30000);

        // Initial stats update
        updateStats();

        // Active page highlighting
        const currentPage = window.location.pathname.split('/').pop();
        const navItems = document.querySelectorAll('.nav-links a');
        
        navItems.forEach(item => {
            if (item.getAttribute('href') === currentPage || 
                (currentPage === 'processorhome.jsp' && item.getAttribute('href') === '#')) {
                item.classList.add('active');
            } else {
                item.classList.remove('active');
            }
        });

        // Intersection Observer for animations
        const observerOptions = {
            threshold: 0.1,
            rootMargin: '0px 0px -50px 0px'
        };

        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.style.opacity = '1';
                    entry.target.style.transform = 'translateY(0)';
                }
            });
        }, observerOptions);

        // Animate cards on scroll
        document.querySelectorAll('.feature-card, .stat-card').forEach(card => {
            card.style.opacity = '0';
            card.style.transform = 'translateY(20px)';
            card.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
            observer.observe(card);
        });

        // Staggered animation for stat cards
        document.querySelectorAll('.stat-card').forEach((card, index) => {
            card.style.animationDelay = `${index * 0.1}s`;
        });

        // Ripple effect for buttons
        document.querySelectorAll('.feature-btn, .logout-btn').forEach(button => {
            button.addEventListener('click', function(e) {
                const ripple = document.createElement('span');
                const rect = this.getBoundingClientRect();
                const size = Math.max(rect.width, rect.height);
                const x = e.clientX - rect.left - size / 2;
                const y = e.clientY - rect.top - size / 2;
                
                ripple.style.cssText = `
                    position: absolute;
                    border-radius: 50%;
                    background: rgba(255, 255, 255, 0.7);
                    transform: scale(0);
                    animation: ripple-animation 0.6s linear;
                    width: ${size}px;
                    height: ${size}px;
                    top: ${y}px;
                    left: ${x}px;
                    pointer-events: none;
                `;
                
                this.appendChild(ripple);
                
                setTimeout(() => {
                    ripple.remove();
                }, 600);
            });
        });

        // Add ripple animation style
        const style = document.createElement('style');
        style.textContent = `
            @keyframes ripple-animation {
                to {
                    transform: scale(4);
                    opacity: 0;
                }
            }
        `;
        document.head.appendChild(style);
    </script>
</body>
</html>