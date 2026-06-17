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
%>
    
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Laboratory Dashboard | HerbTRACE</title>
    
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
            display: flex;
            flex-direction: column;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
        }

        /* Header */
        .header {
            background: white;
            box-shadow: 0 4px 20px rgba(45, 90, 39, 0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1.2rem 2rem;
            max-width: 1400px;
            margin: 0 auto;
            width: 100%;
            position: relative;
        }

        .logo-container {
            display: flex;
            align-items: center;
            gap: 1.2rem;
        }

        .logo-icon {
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, var(--lab-blue), var(--secondary-green));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.8rem;
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.3);
        }

        .logo-text h1 {
            font-size: 1.8rem;
            color: var(--primary-green);
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .brand-herb {
            color: var(--primary-green);
        }
        
        .brand-trace {
            color: var(--lab-blue);
        }

        .logo-text p {
            font-size: 0.9rem;
            color: var(--light-green);
            margin-top: -5px;
            font-weight: 500;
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
            font-size: 1rem;
            padding: 0.6rem 1.2rem;
            border-radius: 30px;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.6rem;
        }

        .nav-links a i {
            font-size: 1.1rem;
        }

        .nav-links a:hover {
            background-color: var(--leaf-light);
            color: var(--secondary-green);
            transform: translateY(-2px);
        }

        .nav-links a.active {
            background: linear-gradient(135deg, var(--lab-blue), var(--secondary-green));
            color: white;
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.3);
        }

        .logout-btn {
            background: linear-gradient(135deg, #e74c3c, #c0392b);
            color: white;
            padding: 0.7rem 1.5rem;
            border-radius: 30px;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.3s ease;
        }

        .logout-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(231, 76, 60, 0.3);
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
            border-radius: 5px;
            background: var(--leaf-light);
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
            background: linear-gradient(135deg, var(--lab-blue), var(--secondary-green));
            border-radius: 20px;
            padding: 3.5rem;
            color: white;
            margin-bottom: 2.5rem;
            position: relative;
            overflow: hidden;
        }

        .welcome-section::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 100%;
            height: 200%;
            background: rgba(255, 255, 255, 0.1);
            transform: rotate(45deg);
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
            margin-bottom: 1rem;
            font-weight: 700;
        }

        .welcome-text p {
            font-size: 1.2rem;
            opacity: 0.95;
            max-width: 700px;
            line-height: 1.6;
        }

        .lab-icon {
            font-size: 5rem;
            opacity: 0.2;
        }

        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2.5rem;
        }

        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 5px 20px rgba(45, 90, 39, 0.08);
            display: flex;
            align-items: center;
            gap: 1.5rem;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: 2px solid var(--leaf-light);
        }

        .stat-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(45, 90, 39, 0.15);
            border-color: var(--secondary-green);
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
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        .pending-icon { background: linear-gradient(135deg, var(--warning-orange), #e67e22); }
        .testing-icon { background: linear-gradient(135deg, var(--lab-blue), #2980b9); }
        .authenticated-icon { background: linear-gradient(135deg, var(--success-green), #2ecc71); }
        .forwarded-icon { background: linear-gradient(135deg, var(--secondary-green), var(--primary-green)); }

        .stat-info h3 {
            font-size: 2.5rem;
            color: var(--primary-green);
            margin-bottom: 0.2rem;
            font-weight: 700;
        }

        .stat-info p {
            color: var(--light-green);
            font-weight: 600;
            font-size: 0.95rem;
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
            padding-bottom: 10px;
        }

        .section-header h2::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 60px;
            height: 4px;
            background: linear-gradient(to right, var(--lab-blue), var(--secondary-green));
            border-radius: 2px;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 2rem;
        }

        .feature-card {
            background: white;
            border-radius: 15px;
            padding: 2.5rem;
            text-align: center;
            box-shadow: 0 8px 25px rgba(45, 90, 39, 0.08);
            transition: all 0.4s ease;
            border-top: 5px solid var(--lab-blue);
            border: 2px solid var(--leaf-light);
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 40px rgba(45, 90, 39, 0.15);
            border-color: var(--secondary-green);
        }

        .feature-card.urgent {
            border-top-color: var(--warning-orange);
        }

        .feature-card.completed {
            border-top-color: var(--success-green);
        }

        .feature-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--lab-blue), var(--secondary-green));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            color: white;
            font-size: 2.2rem;
            box-shadow: 0 8px 20px rgba(52, 152, 219, 0.3);
        }

        .feature-card h3 {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            color: var(--primary-green);
            font-weight: 600;
        }

        .feature-card p {
            color: var(--light-green);
            margin-bottom: 2rem;
            line-height: 1.6;
            font-size: 1rem;
        }

        .feature-btn {
            display: inline-block;
            padding: 0.9rem 2rem;
            background: linear-gradient(135deg, var(--lab-blue), var(--secondary-green));
            color: white;
            text-decoration: none;
            border-radius: 30px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.3);
        }

        .feature-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(52, 152, 219, 0.4);
            background: linear-gradient(135deg, var(--secondary-green), var(--lab-blue));
        }

        /* Activity Section */
        .activity-section {
            background: white;
            border-radius: 15px;
            padding: 2.5rem;
            box-shadow: 0 8px 25px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
        }

        .activity-section h2 {
            font-size: 1.8rem;
            margin-bottom: 2rem;
            color: var(--primary-green);
            font-weight: 700;
            position: relative;
            padding-bottom: 10px;
        }

        .activity-section h2::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 50px;
            height: 4px;
            background: linear-gradient(to right, var(--lab-blue), var(--secondary-green));
            border-radius: 2px;
        }

        .activity-list {
            list-style: none;
        }

        .activity-item {
            display: flex;
            align-items: center;
            gap: 1.5rem;
            padding: 1.2rem;
            border-bottom: 1px solid var(--leaf-light);
            transition: all 0.3s ease;
        }

        .activity-item:hover {
            background: var(--leaf-light);
            border-radius: 10px;
        }

        .activity-item:last-child {
            border-bottom: none;
        }

        .activity-icon {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.3rem;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        .activity-info h4 {
            font-size: 1.1rem;
            margin-bottom: 0.3rem;
            color: var(--primary-green);
        }

        .activity-info p {
            color: var(--light-green);
            font-size: 0.95rem;
        }

        .activity-time {
            margin-left: auto;
            color: var(--light-green);
            font-size: 0.85rem;
            background: var(--leaf-light);
            padding: 0.3rem 0.8rem;
            border-radius: 20px;
        }

        /* Footer */
        .footer {
            background: var(--dark-green);
            color: white;
            padding: 2rem;
            text-align: center;
            margin-top: 4rem;
        }

        .footer-content {
            max-width: 1400px;
            margin: 0 auto;
        }

        .footer p {
            opacity: 0.9;
            font-size: 1rem;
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
        }

        @media (max-width: 768px) {
            .mobile-menu-btn {
                display: block;
            }
            
            .nav-links {
                position: fixed;
                top: 90px;
                left: 0;
                width: 100%;
                background: white;
                flex-direction: column;
                padding: 2rem;
                gap: 1rem;
                box-shadow: 0 10px 30px rgba(45, 90, 39, 0.15);
                transform: translateY(-100%);
                opacity: 0;
                visibility: hidden;
                transition: all 0.3s ease;
                z-index: 999;
            }
            
            .nav-links.active {
                transform: translateY(0);
                opacity: 1;
                visibility: visible;
            }
            
            .welcome-header {
                flex-direction: column;
                gap: 2rem;
            }
            
            .lab-icon {
                align-self: flex-end;
            }
            
            .stats-grid {
                grid-template-columns: 1fr;
            }
            
            .features-grid {
                grid-template-columns: 1fr;
            }
            
            .welcome-text h2 {
                font-size: 2.2rem;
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
    </style>
</head>
<body>
    
    <header class="header fade-in">
        <nav class="navbar">
            <div class="logo-container">
                <div class="logo-icon">
                    <i class="fas fa-flask"></i>
                </div>
                <div class="logo-text">
                    <h1>
                        <span class="brand-herb">AyurTraceQR</span>
                    </h1>
                    <p>Laboratory Authentication Portal</p>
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
                <a href="labrequest.jsp">
                    <i class="fas fa-clipboard-list"></i>
                    Lab Requests
                </a>
                <a href="labtoforward.jsp">
                    <i class="fas fa-share-square"></i>
                    Forward to Processing
                </a>
                <a href="labmytesting.jsp">
                    <i class="fas fa-vial"></i>
                    My Testings
                </a>
                <a href="index.jsp" class="logout-btn" id="logoutBtn">
                    <i class="fas fa-sign-out-alt"></i>
                    Logout
                </a>
            </div>
        </nav>
    </header>

    
    <main class="main-content fade-in">
        
        <section class="welcome-section">
            <div class="welcome-header">
                <div class="welcome-text">
                    <h2>Welcome, Laboratory Scientist!</h2>
                    <p>Conduct quality authentication, adulteration detection, and species verification for Ayurvedic herbs. Ensure herb authenticity and maintain blockchain records for complete traceability.</p>
                </div>
                <div class="lab-icon">
                    <i class="fas fa-microscope"></i>
                </div>
            </div>
        </section>

       
        <section class="features-section">
            <div class="section-header">
                <h2>Quick Actions</h2>
                <a href="labrequest.jsp" class="feature-btn">View All Requests</a>
            </div>
            
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-vial"></i>
                    </div>
                    <h3>Herb Authentication</h3>
                    <p>Conduct species verification and quality testing for incoming herb batches. Ensure compliance with Ayurvedic standards.</p>
                    <a href="labrequest.jsp" class="feature-btn">Start Testing</a>
                </div>
                
                <div class="feature-card urgent">
                    <div class="feature-icon">
                        <i class="fas fa-exclamation-triangle"></i>
                    </div>
                    <h3>Urgent Analysis</h3>
                    <p>3 herb batches require immediate attention for quality assessment and adulteration detection.</p>
                    <a href="labrequest.jsp?priority=high" class="feature-btn" style="background: linear-gradient(135deg, var(--warning-orange), #e67e22);">
                        View Urgent
                    </a>
                </div>
                
                <div class="feature-card completed">
                    <div class="feature-icon">
                        <i class="fas fa-certificate"></i>
                    </div>
                    <h3>Generate Certificates</h3>
                    <p>Create lab certificates for authenticated herbs and update blockchain with quality verification data.</p>
                    <a href="labtoforward.jsp" class="feature-btn">Manage Certificates</a>
                </div>
            </div>
        </section>



   
    <footer class="footer fade-in">
        <div class="footer-content">
            <p>HerbTRACE Laboratory Module | Quality Authentication & Testing Division</p>
            <p style="font-size: 0.9rem; margin-top: 0.5rem; opacity: 0.8;">
                <i class="fas fa-shield-alt"></i> 
                Ayurvedic Compliance | 
                <i class="fas fa-dna"></i> 
                Species Verification | 
                <i class="fas fa-clipboard-check"></i> 
                Quality Certification
            </p>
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

        // Close mobile menu when clicking outside
        document.addEventListener('click', (e) => {
            if (!navLinks.contains(e.target) && !mobileMenuBtn.contains(e.target)) {
                navLinks.classList.remove('active');
                mobileMenuBtn.innerHTML = '<i class="fas fa-bars"></i>';
            }
        });

        // Logout confirmation
        document.getElementById('logoutBtn').addEventListener('click', function(e) {
            e.preventDefault();
            if (confirm('Are you sure you want to logout from the laboratory portal?')) {
                window.location.href = 'index.jsp';
            }
        });

        // Update stats dynamically (simulated)
        function updateStats() {
            document.getElementById('pendingCount').textContent = Math.floor(Math.random() * 15) + 8;
            document.getElementById('testingCount').textContent = Math.floor(Math.random() * 10) + 5;
            document.getElementById('authenticatedCount').textContent = Math.floor(Math.random() * 50) + 35;
            document.getElementById('forwardedCount').textContent = Math.floor(Math.random() * 40) + 28;
        }

        // Update stats every 30 seconds
        setInterval(updateStats, 30000);

        // Initialize stats
        updateStats();

        // Set active navigation item
        const currentPage = window.location.pathname.split('/').pop();
        const navItems = document.querySelectorAll('.nav-links a');
        
        navItems.forEach(item => {
            if (item.getAttribute('href') === currentPage || 
                (currentPage === 'labhome.jsp' && item.getAttribute('href') === '#')) {
                item.classList.add('active');
            } else {
                item.classList.remove('active');
            }
        });

        // Scroll animations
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
    </script>
</body>
</html>