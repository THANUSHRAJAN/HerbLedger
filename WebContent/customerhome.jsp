<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Manufacturer Dashboard | AyurTraceQR</title>

    <link
      href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css"
      rel="stylesheet"
    />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style type="text/css">
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        :root {
            --primary-green: #2d5a27;
            --secondary-green: #4a7c59;
            --light-green: #8a9b69;
            --accent-gold: #c8a951;
            --earth-brown: #8b7355;
            --leaf-light: #e8f5e9;
            --herb-dark: #1a3c16;
            --light-bg: #f9fdf8;
            --gradient-bg: linear-gradient(135deg, #8b7355, #c8a951);
            --gradient-green: linear-gradient(135deg, #2d5a27, #4a7c59);
            --gradient-secondary: linear-gradient(135deg, #4a7c59, #8a9b69);
        }

        body {
            background: var(--light-bg);
            min-height: 100vh;
            color: #333;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.05' fill-rule='evenodd'/%3E%3C/svg%3E");
        }

        
        .navbar {
            background: white;
            box-shadow: 0 4px 20px rgba(45, 90, 39, 0.1);
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1000;
            padding: 0 30px;
            border-bottom: 3px solid var(--earth-brown);
        }

        .nav-container {
            max-width: 1400px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 0;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 15px;
            text-decoration: none;
        }

        .logo-icon {
            background: var(--gradient-bg);
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px;
        }

        .logo-text {
            font-size: 28px;
            font-weight: 700;
            color: var(--herb-dark);
        }

        .logo-text span {
            background: var(--gradient-bg);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .nav-links {
            display: flex;
            gap: 20px;
            align-items: center;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 12px 24px;
            background: var(--leaf-light);
            color: var(--herb-dark);
            text-decoration: none;
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }

        .nav-link:hover {
            background: var(--earth-brown);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(139, 115, 85, 0.2);
        }

        .nav-link.active {
            background: var(--earth-brown);
            color: white;
            border-color: var(--accent-gold);
        }

        .nav-link.logout {
            background: var(--leaf-light);
            color: #e74c3c;
            border: 2px solid #e74c3c;
        }

        .nav-link.logout:hover {
            background: #e74c3c;
            color: white;
        }

        .mobile-menu-btn {
            display: none;
            background: none;
            border: none;
            font-size: 28px;
            color: var(--herb-dark);
            cursor: pointer;
        }

       
        .dashboard-section {
            padding-top: 120px;
            min-height: 90vh;
            position: relative;
            overflow: hidden;
        }

        .dashboard-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 30px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            align-items: center;
        }

        .dashboard-content {
            padding: 40px 0;
        }

        .dashboard-badge {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: rgba(139, 115, 85, 0.1);
            color: var(--earth-brown);
            padding: 12px 25px;
            border-radius: 25px;
            margin-bottom: 25px;
            font-weight: 600;
            border: 2px solid rgba(139, 115, 85, 0.3);
        }

        .dashboard-title {
            font-size: 4rem;
            color: var(--herb-dark);
            margin-bottom: 20px;
            line-height: 1.1;
        }

        .dashboard-title span {
            background: var(--gradient-bg);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .dashboard-subtitle {
            font-size: 1.2rem;
            color: var(--earth-brown);
            margin-bottom: 10px;
            font-weight: 600;
        }

        .dashboard-description {
            font-size: 1.3rem;
            color: #5d6d53;
            margin-bottom: 40px;
            line-height: 1.6;
        }

        .dashboard-actions {
            display: flex;
            gap: 20px;
            margin-bottom: 40px;
            flex-wrap: wrap;
        }

        .primary-btn {
            padding: 18px 35px;
            background: var(--gradient-bg);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
        }

        .primary-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(139, 115, 85, 0.3);
        }

        .secondary-btn {
            padding: 18px 35px;
            background: white;
            color: var(--earth-brown);
            border: 2px solid var(--earth-brown);
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
        }

        .secondary-btn:hover {
            background: var(--earth-brown);
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(139, 115, 85, 0.2);
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
            margin-top: 40px;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(45, 90, 39, 0.1);
            text-align: center;
            transition: transform 0.3s ease;
            border-top: 4px solid var(--earth-brown);
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, transparent, rgba(139, 115, 85, 0.05), transparent);
            transform: translateX(-100%);
            transition: transform 0.6s;
        }

        .stat-card:hover::before {
            transform: translateX(100%);
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(45, 90, 39, 0.15);
        }

        .stat-icon {
            width: 60px;
            height: 60px;
            background: var(--leaf-light);
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            color: var(--earth-brown);
            font-size: 24px;
            border: 2px solid rgba(139, 115, 85, 0.2);
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--herb-dark);
            margin-bottom: 5px;
        }

        .stat-label {
            color: #5d6d53;
            font-size: 0.9rem;
            font-weight: 500;
        }

        .dashboard-visual {
            position: relative;
        }

        .dashboard-image {
            width: 100%;
            border-radius: 20px;
            box-shadow: 0 25px 50px rgba(45, 90, 39, 0.15);
            animation: float 6s ease-in-out infinite;
            border: 5px solid white;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
        }

        
        .features-section {
            padding: 100px 30px;
            background: white;
            position: relative;
        }

        .section-title {
            text-align: center;
            font-size: 3rem;
            color: var(--herb-dark);
            margin-bottom: 20px;
        }

        .section-title span {
            background: var(--gradient-bg);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .section-subtitle {
            text-align: center;
            color: var(--earth-brown);
            font-size: 1.2rem;
            margin-bottom: 60px;
            max-width: 800px;
            margin-left: auto;
            margin-right: auto;
        }

        .features-grid {
            max-width: 1400px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 30px;
        }

        .feature-card {
            background: var(--leaf-light);
            padding: 40px 30px;
            border-radius: 20px;
            text-align: center;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            position: relative;
            overflow: hidden;
        }

        .feature-card::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: var(--gradient-bg);
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(45, 90, 39, 0.15);
            border-color: var(--earth-brown);
            background: white;
        }

        .feature-icon {
            width: 80px;
            height: 80px;
            background: var(--gradient-bg);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 25px;
            color: white;
            font-size: 32px;
            position: relative;
            z-index: 1;
        }

        .feature-icon::after {
            content: '';
            position: absolute;
            width: 90px;
            height: 90px;
            background: rgba(139, 115, 85, 0.1);
            border-radius: 25px;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            z-index: -1;
        }

        .feature-title {
            font-size: 1.5rem;
            color: var(--herb-dark);
            margin-bottom: 15px;
            font-weight: 700;
        }

        .feature-description {
            color: #5d6d53;
            line-height: 1.6;
            font-size: 1rem;
        }

       
        .process-section {
            padding: 100px 30px;
            background: linear-gradient(135deg, #f9fdf8 0%, #e8f5e9 100%);
            position: relative;
        }

        .process-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url("data:image/svg+xml,%3Csvg width='200' height='200' viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M66.2,-23.4C76.4,-2.5,68.5,27.7,49.5,43.9C30.5,60.1,0.5,62.4,-21.9,51.4C-44.2,40.5,-58,16.4,-56.4,-6.9C-54.9,-30.2,-38.1,-52.6,-15.2,-60.2C7.8,-67.9,36,-60.8,66.2,-23.4Z' transform='translate(100 100) scale(1.2)' fill='%238a9b69' fill-opacity='0.05'/%3E%3C/svg%3E");
            background-size: 400px;
            opacity: 0.5;
            pointer-events: none;
        }

        .steps-container {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: center;
            gap: 40px;
            position: relative;
            z-index: 1;
        }

        .steps-container::before {
            content: '';
            position: absolute;
            top: 40px;
            left: 100px;
            right: 100px;
            height: 4px;
            background: linear-gradient(to right, var(--earth-brown), var(--accent-gold));
            z-index: 1;
        }

        .step {
            position: relative;
            z-index: 2;
            text-align: center;
            flex: 1;
            max-width: 250px;
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.1);
        }

        .step-number {
            width: 80px;
            height: 80px;
            background: white;
            border: 4px solid var(--earth-brown);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            font-weight: 700;
            color: var(--earth-brown);
            margin: 0 auto 25px;
            box-shadow: 0 10px 20px rgba(139, 115, 85, 0.2);
            background: var(--gradient-bg);
            color: white;
            border: none;
        }

        .step-title {
            font-size: 1.3rem;
            color: var(--herb-dark);
            margin-bottom: 15px;
            font-weight: 600;
        }

        .step-description {
            color: #5d6d53;
            font-size: 0.95rem;
            line-height: 1.5;
        }

        
        .footer {
            background: var(--herb-dark);
            color: white;
            padding: 60px 30px 30px;
            position: relative;
            overflow: hidden;
        }

        .footer::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%23ffffff' fill-opacity='0.05' fill-rule='evenodd'/%3E%3C/svg%3E");
        }

        .footer-container {
            max-width: 1400px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
            position: relative;
            z-index: 1;
        }

        .footer-section h3 {
            font-size: 1.5rem;
            margin-bottom: 25px;
            color: var(--light-green);
        }

        .footer-section p {
            color: #bdc3c7;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        .footer-links {
            list-style: none;
        }

        .footer-links li {
            margin-bottom: 12px;
        }

        .footer-links a {
            color: #bdc3c7;
            text-decoration: none;
            transition: color 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .footer-links a:hover {
            color: var(--accent-gold);
        }

        .copyright {
            text-align: center;
            padding-top: 40px;
            margin-top: 40px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: #bdc3c7;
            position: relative;
            z-index: 1;
        }

       
        @media (max-width: 1024px) {
            .dashboard-container {
                grid-template-columns: 1fr;
                text-align: center;
                gap: 40px;
            }

            .dashboard-title {
                font-size: 3.5rem;
            }

            .dashboard-actions {
                justify-content: center;
                flex-wrap: wrap;
            }
        }

        @media (max-width: 768px) {
            .navbar {
                padding: 0 20px;
            }

            .mobile-menu-btn {
                display: block;
            }

            .nav-links {
                position: fixed;
                top: 80px;
                left: 0;
                right: 0;
                background: white;
                flex-direction: column;
                padding: 30px;
                gap: 20px;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                display: none;
                z-index: 999;
            }

            .nav-links.active {
                display: flex;
            }

            .dashboard-title {
                font-size: 2.8rem;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .steps-container {
                flex-direction: column;
                align-items: center;
                gap: 60px;
            }

            .steps-container::before {
                display: none;
            }

            .step {
                max-width: 100%;
            }
        }

        @media (max-width: 480px) {
            .dashboard-title {
                font-size: 2.2rem;
            }

            .section-title {
                font-size: 2.2rem;
            }

            .primary-btn, .secondary-btn {
                padding: 15px 25px;
                font-size: 1rem;
                width: 100%;
                justify-content: center;
            }

            .features-grid {
                grid-template-columns: 1fr;
            }

            .dashboard-actions {
                flex-direction: column;
            }
        }

      
        .fade-in {
            animation: fadeIn 0.8s ease-out;
        }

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

        .pulse {
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        .leaf-decoration {
            position: absolute;
            opacity: 0.1;
            z-index: 0;
            pointer-events: none;
        }

        .leaf-1 {
            top: 10%;
            right: 5%;
            width: 120px;
            height: 120px;
            transform: rotate(45deg);
        }

        .leaf-2 {
            bottom: 15%;
            left: 3%;
            width: 100px;
            height: 100px;
            transform: rotate(-20deg);
        }
    </style>
</head>
<body>
   
    <!-- Leaf Decorations -->
    <div class="leaf-decoration leaf-1">
        <i class="fas fa-leaf" style="font-size: 120px; color: var(--earth-brown);"></i>
    </div>
    <div class="leaf-decoration leaf-2">
        <i class="fas fa-seedling" style="font-size: 100px; color: var(--secondary-green);"></i>
    </div>

    <!-- Navigation -->
    <nav class="navbar">
        <div class="nav-container">
            <a href="#" class="logo">
                <div class="logo-icon">
                    <i class="fas fa-industry"></i>
                </div>
                <div class="logo-text">Ayur<span>TraceQR</span></div>
            </a>

            <button class="mobile-menu-btn" id="mobileMenuBtn">
                <i class="ri-menu-line"></i>
            </button>

            <div class="nav-links" id="navLinks">
                <a href="viewproducts.jsp" class="nav-link active">
                    <i class="fas fa-industry"></i>
                    Dashboard
                </a>
                <a href="manufacturerformulation.jsp" class="nav-link">
                    <i class="fas fa-mortar-pestle"></i>
                    Manufacturing Requests
                </a>
                <a href="finalproducts.jsp" class="nav-link">
                    <i class="fas fa-prescription-bottle-alt"></i>
                   Final Products
                </a>
                
                <a href="index.jsp" class="nav-link logout">
                    <i class="fas fa-sign-out-alt"></i>
                    Logout
                </a>
            </div>
        </div>
    </nav>

   
    <section class="dashboard-section fade-in">
        <div class="dashboard-container">
            <div class="dashboard-content">
                <div class="dashboard-badge">
                    <i class="fas fa-prescription-bottle-alt"></i>
                    Ayurvedic Manufacturing Portal
                </div>
                
                <h1 class="dashboard-title">
                    Welcome to Your
                    <span>Manufacturing Dashboard</span>
                </h1>
                
                <p class="dashboard-subtitle">
                    <i class="fas fa-building"></i> GMP Certified Ayurvedic Facility
                </p>
                
                <p class="dashboard-description">
                    Manage your herbal formulations, track batch processing, generate QR codes, 
                    and ensure blockchain traceability for all Ayurvedic products in your supply chain.
                </p>
                
                <div class="dashboard-actions">
                    <a href="manufacturerformulation.jsp" class="primary-btn pulse">
                        <i class="fas fa-mortar-pestle"></i>
                        Create New Formulation
                    </a>
                    <a href="manufacturerbatch.jsp" class="secondary-btn">
                        <i class="fas fa-cogs"></i>
                        Process Batch
                    </a>
                    <a href="#features" class="secondary-btn">
                        <i class="fas fa-chart-line"></i>
                        View Analytics
                    </a>
                </div>
                
                
                
            </div>
            
            <div class="dashboard-visual">
                <img src="https://cpimg.tistatic.com/11283874/b/4/Neem-Leaf-Extract-Powder..webp" 
                     alt="Ayurvedic Manufacturing" class="dashboard-image">
            </div>
        </div>
    </section>

    
    <section class="features-section" id="features">
        <h2 class="section-title">Manufacturing <span>Features</span></h2>
        <p class="section-subtitle">Complete tools for Ayurvedic product formulation and blockchain traceability</p>
        
        <div class="features-grid">
            <div class="feature-card fade-in" style="animation-delay: 0.1s">
                <div class="feature-icon">
                    <i class="fas fa-mortar-pestle"></i>
                </div>
                <h3 class="feature-title">Formulation Management</h3>
                <p class="feature-description">
                    Create and manage Ayurvedic formulations with precise herb ratios, 
                    traditional preparation methods, and quality parameters.
                </p>
            </div>
            
            <div class="feature-card fade-in" style="animation-delay: 0.2s">
                <div class="feature-icon">
                    <i class="fas fa-qrcode"></i>
                </div>
                <h3 class="feature-title">QR Code Generation</h3>
                <p class="feature-description">
                    Generate unique QR codes for each product batch with complete 
                    blockchain-linked traceability data for consumer verification.
                </p>
            </div>
            
            <div class="feature-card fade-in" style="animation-delay: 0.3s">
                <div class="feature-icon">
                    <i class="fas fa-layer-group"></i>
                </div>
                <h3 class="feature-title">Batch Processing</h3>
                <p class="feature-description">
                    Track complete batch lifecycle from raw herb intake to finished 
                    product packaging with detailed process documentation.
                </p>
            </div>
            
            <div class="feature-card fade-in" style="animation-delay: 0.4s">
                <div class="feature-icon">
                    <i class="fas fa-shield-alt"></i>
                </div>
                <h3 class="feature-title">Quality Control</h3>
                <p class="feature-description">
                    Implement GMP standards with quality checks at every stage. 
                    Document all quality parameters on blockchain for transparency.
                </p>
            </div>
            
            <div class="feature-card fade-in" style="animation-delay: 0.5s">
                <div class="feature-icon">
                    <i class="fas fa-seedling"></i>
                </div>
                <h3 class="feature-title">Herb Inventory</h3>
                <p class="feature-description">
                    Manage herb stock with blockchain verification of origin, 
                    lab test results, and sustainable sourcing credentials.
                </p>
            </div>
            
            <div class="feature-card fade-in" style="animation-delay: 0.6s">
                <div class="feature-icon">
                    <i class="fas fa-chart-line"></i>
                </div>
                <h3 class="feature-title">Analytics Dashboard</h3>
                <p class="feature-description">
                    Monitor production metrics, supply chain performance, 
                    and consumer scan data with detailed analytics and reports.
                </p>
            </div>
        </div>
    </section>

    
    <section class="process-section" id="how-it-works">
        <h2 class="section-title">Manufacturing <span>Process</span></h2>
        <p class="section-subtitle">End-to-end Ayurvedic product creation with blockchain integration</p>
        
        <div class="steps-container">
            <div class="step">
                <div class="step-number">1</div>
                <h3 class="step-title">Herb Verification</h3>
                <p class="step-description">
                    Verify blockchain-certified herbs with lab test results, 
                    sustainable sourcing, and proper documentation.
                </p>
            </div>
            
            <div class="step">
                <div class="step-number">2</div>
                <h3 class="step-title">Formulation Creation</h3>
                <p class="feature-description">
                    Create Ayurvedic formulations using traditional ratios 
                    and preparation methods documented on blockchain.
                </p>
            </div>
            
            <div class="step">
                <div class="step-number">3</div>
                <h3 class="step-title">Processing & Packaging</h3>
                <p class="step-description">
                    Process herbs into finished products with GMP compliance 
                    and package with unique serialized QR codes.
                </p>
            </div>
            
            <div class="step">
                <div class="step-number">4</div>
                <h3 class="step-title">Blockchain Recording</h3>
                <p class="step-description">
                    Record all manufacturing data on blockchain for immutable 
                    traceability and consumer transparency.
                </p>
            </div>
        </div>
    </section>

  
    <footer class="footer">
        <div class="footer-container">
            <div class="footer-section">
                <h3>AyurTraceQR</h3>
                <p>
                    Blockchain-powered Ayurvedic manufacturing platform. 
                    Ensuring authenticity, quality, and transparency in herbal products.
                </p>
                <div style="display: flex; gap: 15px; margin-top: 20px;">
                    <a href="#" style="color: var(--accent-gold); font-size: 20px;"><i class="fab fa-facebook"></i></a>
                    <a href="#" style="color: var(--accent-gold); font-size: 20px;"><i class="fab fa-twitter"></i></a>
                    <a href="#" style="color: var(--accent-gold); font-size: 20px;"><i class="fab fa-linkedin"></i></a>
                    <a href="#" style="color: var(--accent-gold); font-size: 20px;"><i class="fab fa-instagram"></i></a>
                </div>
            </div>
            
            <div class="footer-section">
                <h3>Manufacturing Tools</h3>
                <ul class="footer-links">
                    <li><a href="manufacturerformulation.jsp"><i class="fas fa-chevron-right"></i> Formulation Management</a></li>
                    <li><a href="manufacturerbatch.jsp"><i class="fas fa-chevron-right"></i> Batch Processing</a></li>
                    <li><a href="#"><i class="fas fa-chevron-right"></i> Quality Control</a></li>
                    <li><a href="#"><i class="fas fa-chevron-right"></i> Inventory Management</a></li>
                </ul>
            </div>
            
            <div class="footer-section">
                <h3>Contact & Support</h3>
                <ul class="footer-links">
                    <li><a href="#"><i class="fas fa-map-marker-alt"></i> Ayurvedic Manufacturing Hub</a></li>
                    <li><a href="tel:+911234567890"><i class="fas fa-phone"></i> +91 123 456 7890</a></li>
                    <li><a href="mailto:support@ayurtraceqr.com"><i class="fas fa-envelope"></i> support@ayurtraceqr.com</a></li>
                    <li><a href="#"><i class="fas fa-headset"></i> 24/7 Technical Support</a></li>
                </ul>
            </div>
        </div>
        
        <div class="copyright">
            <p>&copy; AyurTraceQR. All rights reserved. | GMP Certified Ayurvedic Manufacturing Platform</p>
        </div>
    </footer>

    <script type="text/javascript">
       
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const navLinks = document.getElementById('navLinks');

        mobileMenuBtn.addEventListener('click', () => {
            navLinks.classList.toggle('active');
            mobileMenuBtn.innerHTML = navLinks.classList.contains('active') 
                ? '<i class="ri-close-line"></i>' 
                : '<i class="ri-menu-line"></i>';
        });

       
        document.addEventListener('click', (event) => {
            if (!event.target.closest('.navbar') && navLinks.classList.contains('active')) {
                navLinks.classList.remove('active');
                mobileMenuBtn.innerHTML = '<i class="ri-menu-line"></i>';
            }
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

        
        document.querySelectorAll('.feature-card, .stat-card').forEach(card => {
            observer.observe(card);
        });

        
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                if (this.getAttribute('href') === '#') return;
                
                e.preventDefault();
                const targetId = this.getAttribute('href');
                const targetElement = document.querySelector(targetId);
                
                if (targetElement) {
                    window.scrollTo({
                        top: targetElement.offsetTop - 80,
                        behavior: 'smooth'
                    });
                    
                    
                    if (navLinks.classList.contains('active')) {
                        navLinks.classList.remove('active');
                        mobileMenuBtn.innerHTML = '<i class="ri-menu-line"></i>';
                    }
                }
            });
        });

        
        let lastScrollTop = 0;
        window.addEventListener('scroll', () => {
            const scrollTop = window.pageYOffset || document.documentElement.scrollTop;
            const navbar = document.querySelector('.navbar');
            
            if (scrollTop > lastScrollTop && scrollTop > 100) {
                navbar.style.transform = 'translateY(-100%)';
            } else {
                navbar.style.transform = 'translateY(0)';
            }
            
            if (scrollTop > 50) {
                navbar.style.boxShadow = '0 4px 20px rgba(45, 90, 39, 0.1)';
            } else {
                navbar.style.boxShadow = '0 4px 20px rgba(45, 90, 39, 0.05)';
            }
            
            lastScrollTop = scrollTop;
        });

        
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
    </script>
</body>
</html>