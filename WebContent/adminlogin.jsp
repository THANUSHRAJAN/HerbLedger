<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Login - HerbTRACE</title>
    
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
            font-family: 'Poppins', sans-serif;
        }
        
        body {
            background: linear-gradient(rgba(45, 90, 39, 0.9), rgba(74, 124, 89, 0.9)), 
                        url('https://plus.unsplash.com/premium_photo-1674999950942-3c4581efc338?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8YXl1cnZlZGljJTIwaGVyYnN8ZW58MHx8MHx8fDA%3D');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            position: relative;
        }
        
        /* Leaf Pattern Overlay */
        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%23ffffff' fill-opacity='0.05' fill-rule='evenodd'/%3E%3C/svg%3E");
            opacity: 0.3;
            z-index: 0;
        }
        
        .login-container {
            display: flex;
            max-width: 1200px;
            width: 100%;
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(45, 90, 39, 0.3);
            position: relative;
            z-index: 1;
        }
        
        .login-left {
            flex: 1;
            background: linear-gradient(135deg, #1a3c16, #2d5a27);
            color: white;
            padding: 60px 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }
        
        .login-left::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 1%, transparent 1%);
            background-size: 30px 30px;
            opacity: 0.2;
            transform: rotate(15deg);
        }
        
        .logo-container {
            display: flex;
            align-items: center;
            margin-bottom: 50px;
            position: relative;
            z-index: 2;
        }
        
        .logo-icon {
            background: rgba(255, 255, 255, 0.15);
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 20px;
            font-size: 1.8rem;
            border: 3px solid rgba(255, 255, 255, 0.2);
        }
        
        .logo-text h1 {
            color: white;
            font-size: 2rem;
            font-weight: 700;
            line-height: 1.2;
        }
        
        .logo-text h1 em {
            color: #8a9b69;
            font-style: normal;
        }
        
        .logo-text p {
            color: rgba(255, 255, 255, 0.8);
            font-size: 0.9rem;
            margin-top: 5px;
        }
        
        .login-left h2 {
            font-size: 2.2rem;
            margin-bottom: 20px;
            font-weight: 600;
            position: relative;
            z-index: 2;
        }
        
        .login-left > p {
            font-size: 1.1rem;
            opacity: 0.9;
            margin-bottom: 40px;
            line-height: 1.6;
            position: relative;
            z-index: 2;
        }
        
        .features-list {
            margin-top: 40px;
            position: relative;
            z-index: 2;
        }
        
        .feature-item {
            display: flex;
            align-items: center;
            margin-bottom: 30px;
            padding: 15px;
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.1);
            transition: all 0.3s;
        }
        
        .feature-item:hover {
            background: rgba(255, 255, 255, 0.15);
            transform: translateX(10px);
        }
        
        .feature-icon {
            background: rgba(255, 255, 255, 0.2);
            width: 55px;
            height: 55px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 20px;
            font-size: 1.3rem;
            flex-shrink: 0;
        }
        
        .feature-content h4 {
            font-size: 1.1rem;
            margin-bottom: 5px;
            font-weight: 600;
        }
        
        .feature-content p {
            font-size: 0.9rem;
            opacity: 0.8;
        }
        
        .login-right {
            flex: 1;
            padding: 60px 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background: #f9fdf8;
            position: relative;
        }
        
        .login-right::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='200' height='200' viewBox='0 0 200 200'%3E%3Cpath fill='%232d5a27' fill-opacity='0.03' d='M45.2,-58.1C57.8,-48.2,66.5,-32.1,68.4,-16.1C70.4,-0.1,65.6,15.7,57.2,28.3C48.8,40.8,36.8,50,22.8,57.8C8.8,65.6,-7.2,71.9,-20.9,68.5C-34.6,65.1,-46,52,-57.7,37.9C-69.4,23.8,-81.4,8.8,-81.6,-6.3C-81.9,-21.4,-70.4,-36.5,-56.2,-46.7C-42,-56.9,-25,-62.2,-8.3,-58.4C8.4,-54.7,16.8,-42,45.2,-58.1Z' transform='translate(100 100)'/%3E%3C/svg%3E");
            background-size: 300px;
            opacity: 0.5;
            z-index: 0;
        }
        
        .login-header {
            text-align: center;
            margin-bottom: 40px;
            position: relative;
            z-index: 1;
        }
        
        .login-header h3 {
            font-size: 2.5rem;
            color: #2d5a27;
            margin-bottom: 15px;
            font-weight: 700;
            position: relative;
            display: inline-block;
        }
        
        .login-header h3::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 4px;
            background: linear-gradient(to right, #2d5a27, #8a9b69);
            border-radius: 2px;
        }
        
        .login-header p {
            color: #4a7c59;
            font-size: 1.1rem;
            margin-top: 25px;
            max-width: 400px;
            margin-left: auto;
            margin-right: auto;
        }
        
        .login-form {
            width: 100%;
            position: relative;
            z-index: 1;
        }
        
        .form-group {
            margin-bottom: 30px;
            position: relative;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 10px;
            color: #2d5a27;
            font-weight: 500;
            font-size: 1rem;
        }
        
        .input-with-icon {
            position: relative;
        }
        
        .input-with-icon i {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: #4a7c59;
            font-size: 1.2rem;
            z-index: 2;
        }
        
        .input-with-icon input {
            width: 100%;
            padding: 18px 20px 18px 60px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s;
            background: white;
            color: #333;
            position: relative;
            z-index: 1;
        }
        
        .input-with-icon input:focus {
            outline: none;
            border-color: #4a7c59;
            box-shadow: 0 0 0 4px rgba(74, 124, 89, 0.15);
        }
        
        .input-with-icon input:focus + i {
            color: #2d5a27;
        }
        
        .remember-forgot {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            font-size: 0.95rem;
        }
        
        .remember-me {
            display: flex;
            align-items: center;
            color: #4a7c59;
        }
        
        .remember-me input {
            margin-right: 10px;
            accent-color: #2d5a27;
            width: 18px;
            height: 18px;
        }
        
        .forgot-password {
            color: #2d5a27;
            text-decoration: none;
            transition: all 0.3s;
            font-weight: 500;
        }
        
        .forgot-password:hover {
            color: #1a3c16;
            text-decoration: underline;
        }
        
        .login-button {
            width: 100%;
            padding: 18px;
            background: linear-gradient(135deg, #2d5a27, #4a7c59);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            position: relative;
            overflow: hidden;
        }
        
        .login-button::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }
        
        .login-button:hover {
            background: linear-gradient(135deg, #1a3c16, #2d5a27);
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(45, 90, 39, 0.3);
        }
        
        .login-button:hover::before {
            left: 100%;
        }
        
        .login-button:active {
            transform: translateY(-1px);
        }
        
        .back-to-home {
            text-align: center;
            margin-top: 40px;
            position: relative;
            z-index: 1;
        }
        
        .back-to-home a {
            color: #4a7c59;
            text-decoration: none;
            font-size: 1rem;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s;
            padding: 10px 20px;
            border-radius: 30px;
            background: rgba(45, 90, 39, 0.1);
        }
        
        .back-to-home a:hover {
            color: #1a3c16;
            background: rgba(45, 90, 39, 0.15);
            transform: translateX(-5px);
        }
        
        .error-message {
            color: #d32f2f;
            font-size: 0.9rem;
            margin-top: 8px;
            display: none;
            padding-left: 10px;
            position: relative;
        }
        
        .error-message::before {
            content: '⚠';
            position: absolute;
            left: 0;
        }
        
        .secure-note {
            text-align: center;
            margin-top: 30px;
            color: #8a9b69;
            font-size: 0.9rem;
            position: relative;
            z-index: 1;
        }
        
        .secure-note i {
            color: #2d5a27;
            margin-right: 5px;
        }
        
        /* Leaf Decoration */
        .leaf-decoration {
            position: absolute;
            width: 120px;
            height: 120px;
            opacity: 0.1;
            z-index: 0;
        }
        
        .leaf-1 {
            bottom: 20px;
            left: 20px;
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
            background-size: contain;
        }
        
        .leaf-2 {
            top: 40px;
            right: 40px;
            transform: rotate(120deg);
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
            background-size: contain;
        }
        
        /* Responsive Design */
        @media (max-width: 992px) {
            .login-container {
                flex-direction: column;
                max-width: 700px;
            }
            
            .login-left, .login-right {
                padding: 50px 40px;
            }
            
            .logo-container {
                margin-bottom: 40px;
            }
        }
        
        @media (max-width: 576px) {
            body {
                padding: 15px;
            }
            
            .login-left, .login-right {
                padding: 40px 25px;
            }
            
            .login-left h2 {
                font-size: 1.8rem;
            }
            
            .login-header h3 {
                font-size: 2rem;
            }
            
            .feature-item {
                padding: 12px;
            }
            
            .feature-icon {
                width: 45px;
                height: 45px;
                font-size: 1.1rem;
                margin-right: 15px;
            }
            
            .remember-forgot {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .input-with-icon input {
                padding: 16px 20px 16px 55px;
            }
            
            .leaf-decoration {
                width: 80px;
                height: 80px;
            }
        }
    </style>
</head>
<body>
    <!-- Leaf Decorations -->
    <div class="leaf-decoration leaf-1"></div>
    <div class="leaf-decoration leaf-2"></div>
    
    <div class="login-container">
        <!-- Left Panel -->
        <div class="login-left">
            <div class="logo-container">
                <div class="logo-icon">
                    <i class="fas fa-user-shield"></i>
                </div>
                <div class="logo-text">
                    <h1>Ayur<em>TraceQR</em></h1>
                    <p>Ayurvedic Herb Supply Chain System</p>
                </div>
            </div>
            
            <h2>Admin Portal</h2>
            <p>Secure blockchain-based management system for Ayurvedic herb traceability and sustainability oversight.</p>
            
            <div class="features-list">
                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-users-cog"></i>
                    </div>
                    <div class="feature-content">
                        <h4>Supply Chain Oversight</h4>
                        <p>Monitor all herb transactions from farm to formulation</p>
                    </div>
                </div>
                
                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-leaf"></i>
                    </div>
                    <div class="feature-content">
                        <h4>Sustainability Verification</h4>
                        <p>Validate sustainable harvesting practices and certifications</p>
                    </div>
                </div>
                
                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-shield-alt"></i>
                    </div>
                    <div class="feature-content">
                        <h4>Blockchain Security</h4>
                        <p>Manage permissioned network and ensure data integrity</p>
                    </div>
                </div>
                
                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-chart-bar"></i>
                    </div>
                    <div class="feature-content">
                        <h4>Analytics Dashboard</h4>
                        <p>Track herb quality, supply chain performance, and compliance</p>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Right Panel -->
        <div class="login-right">
            <div class="login-header">
                <h3>Admin Login</h3>
                <p>Enter your credentials to access the Ayurvedic supply chain management dashboard</p>
            </div>
            
            <form action="admin" method="post" class="login-form">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <div class="input-with-icon">
                        <i class="fas fa-envelope"></i>
                        <input type="text" name="email" id="email" placeholder="admin@herbtrace.com" required>
                    </div>
                    <div class="error-message" id="email-error">Please enter a valid email address</div>
                </div>
                
                <div class="form-group">
                    <label for="password">Password</label>
                    <div class="input-with-icon">
                        <i class="fas fa-lock"></i>
                        <input type="password" name="password" id="password" placeholder="Enter your secure password" required>
                    </div>
                    <div class="error-message" id="password-error">Password must be at least 6 characters</div>
                </div>
                
                
                
                <button type="submit" class="login-button">
                    <i class="fas fa-sign-in-alt"></i>
                    Access Dashboard
                </button>
            </form>
            
            <div class="secure-note">
                <i class="fas fa-lock"></i>
                Secured with blockchain encryption
            </div>
            
            <div class="back-to-home">
                <a href="index.jsp">
                    <i class="fas fa-arrow-left"></i>
                    Back to HerbTRACE Home
                </a>
            </div>
        </div>
    </div>

    
</body>
</html>