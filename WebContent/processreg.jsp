<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <title>Processor Portal | HerbTRACE</title>
    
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
            justify-content: center;
            align-items: center;
            padding: 20px;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
        }

        .portal-container {
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            animation: fadeIn 0.8s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Header */
        .portal-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .logo-container {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 20px;
            margin-bottom: 25px;
        }

        .logo-icon {
            width: 70px;
            height: 70px;
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 32px;
            box-shadow: 0 15px 30px rgba(230, 126, 34, 0.2);
            position: relative;
            overflow: hidden;
        }

        .logo-icon::before {
            content: '';
            position: absolute;
            width: 80px;
            height: 80px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
        }

        .logo-text h1 {
            font-size: 3rem;
            color: var(--primary-green);
            font-weight: 800;
            margin: 0;
            text-shadow: 2px 2px 4px rgba(45, 90, 39, 0.1);
        }

        .logo-text p {
            color: var(--light-green);
            font-size: 1.2rem;
            margin-top: 10px;
            font-weight: 500;
        }

        .brand-highlight {
            color: var(--processor-orange);
        }

        /* Main Portal */
        .portal-main {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            background: white;
            border-radius: 25px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(45, 90, 39, 0.1);
            min-height: 650px;
            border: 3px solid var(--leaf-light);
        }

        /* Welcome Section */
        .welcome-section {
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            color: white;
            padding: 50px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        .welcome-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('https://images.unsplash.com/photo-1559056199-5a0e5b21f5bc?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80');
            background-size: cover;
            background-position: center;
            opacity: 0.08;
        }

        .welcome-content {
            position: relative;
            z-index: 2;
        }

        .welcome-title {
            font-size: 2.8rem;
            font-weight: 700;
            margin-bottom: 25px;
            line-height: 1.2;
            color: white;
        }

        .welcome-subtitle {
            font-size: 1.3rem;
            opacity: 0.95;
            margin-bottom: 35px;
            line-height: 1.6;
        }

        .features-list {
            list-style: none;
            margin: 30px 0;
        }

        .features-list li {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 25px;
            font-size: 1.2rem;
            font-weight: 500;
        }

        .feature-icon {
            width: 45px;
            height: 45px;
            background: rgba(255, 255, 255, 0.15);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.3rem;
            color: white;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .section-toggle {
            position: absolute;
            bottom: 40px;
            left: 40px;
            right: 40px;
            display: flex;
            justify-content: center;
        }

        .toggle-button {
            padding: 16px 45px;
            background: rgba(255, 255, 255, 0.15);
            color: white;
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 15px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 12px;
            backdrop-filter: blur(10px);
        }

        .toggle-button:hover {
            background: rgba(255, 255, 255, 0.25);
            border-color: rgba(255, 255, 255, 0.5);
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.2);
        }

        /* Forms Section */
        .forms-section {
            padding: 50px 40px;
            background: white;
            position: relative;
            overflow: hidden;
        }

        .form-container {
            height: 100%;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-card {
            width: 100%;
            opacity: 0;
            transform: translateX(100px);
            transition: all 0.8s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            position: absolute;
            top: 50px;
            left: 40px;
            right: 40px;
        }

        .form-card.active {
            opacity: 1;
            transform: translateX(0);
            position: relative;
            top: 0;
            left: 0;
            right: 0;
        }

        .form-header {
            margin-bottom: 40px;
        }

        .form-title {
            font-size: 2.5rem;
            color: var(--primary-green);
            margin-bottom: 15px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .form-subtitle {
            color: var(--light-green);
            font-size: 1.2rem;
            margin-bottom: 30px;
        }

        /* Form Styles */
        .form-switcher {
            display: flex;
            gap: 10px;
            margin-bottom: 35px;
            background: var(--leaf-light);
            padding: 8px;
            border-radius: 15px;
        }

        .switcher-button {
            flex: 1;
            padding: 18px;
            text-align: center;
            background: transparent;
            border: none;
            border-radius: 12px;
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--light-green);
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .switcher-button.active {
            background: white;
            color: var(--primary-green);
            box-shadow: 0 8px 20px rgba(45, 90, 39, 0.1);
            border: 2px solid var(--leaf-light);
        }

        .form-group {
            position: relative;
            margin-bottom: 28px;
        }

        .form-icon {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--secondary-green);
            font-size: 1.3rem;
            z-index: 2;
        }

        .form-input {
            width: 100%;
            padding: 20px 25px 20px 60px;
            border: 2px solid var(--leaf-light);
            border-radius: 15px;
            font-size: 1.1rem;
            color: var(--dark-green);
            transition: all 0.3s ease;
            background: var(--light-bg);
            font-weight: 500;
        }

        .form-input:focus {
            outline: none;
            border-color: var(--processor-orange);
            box-shadow: 0 0 0 4px rgba(230, 126, 34, 0.1);
            background: white;
            transform: translateY(-2px);
        }

        .file-input-wrapper {
            position: relative;
        }

        .file-input-wrapper .form-input {
            padding-right: 50px;
        }

        .file-input-wrapper::after {
            content: 'Browse';
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            color: white;
            padding: 10px 20px;
            border-radius: 10px;
            font-size: 0.95rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .file-input-wrapper:hover::after {
            transform: translateY(-50%) scale(1.05);
            background: linear-gradient(135deg, var(--warning-orange), var(--processor-orange));
        }

        .submit-button {
            width: 100%;
            padding: 22px;
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            color: white;
            border: none;
            border-radius: 15px;
            font-size: 1.2rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
            margin-top: 25px;
            box-shadow: 0 10px 25px rgba(230, 126, 34, 0.2);
        }

        .submit-button:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(230, 126, 34, 0.3);
            background: linear-gradient(135deg, var(--warning-orange), var(--processor-orange));
        }

        .signup-button {
            background: linear-gradient(135deg, var(--success-green), #27ae60);
            box-shadow: 0 10px 25px rgba(39, 174, 96, 0.2);
        }

        .signup-button:hover {
            box-shadow: 0 15px 35px rgba(39, 174, 96, 0.3);
            background: linear-gradient(135deg, #27ae60, var(--success-green));
        }

        .form-footer {
            text-align: center;
            margin-top: 35px;
            color: var(--light-green);
            font-size: 1.1rem;
        }

        .form-footer a {
            color: var(--processor-orange);
            text-decoration: none;
            font-weight: 600;
            margin-left: 8px;
            transition: all 0.3s ease;
        }

        .form-footer a:hover {
            color: var(--warning-orange);
            text-decoration: underline;
        }

        /* Error/Success Messages */
        .error-message {
            color: #e74c3c;
            font-size: 0.95rem;
            margin-top: 8px;
            display: none;
            font-weight: 500;
        }

        .form-input.error {
            border-color: #e74c3c;
            background: rgba(231, 76, 60, 0.05);
        }

        .form-input.error + .form-icon {
            color: #e74c3c;
        }

        .success-message {
            background: rgba(39, 174, 96, 0.1);
            color: var(--success-green);
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 25px;
            border: 2px solid rgba(39, 174, 96, 0.2);
            display: none;
            font-weight: 500;
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            .portal-main {
                grid-template-columns: 1fr;
            }
            
            .welcome-section {
                padding: 40px 30px;
            }
            
            .forms-section {
                padding: 40px 30px;
            }
        }

        @media (max-width: 768px) {
            .portal-header {
                margin-bottom: 30px;
            }
            
            .logo-text h1 {
                font-size: 2.5rem;
            }
            
            .welcome-title {
                font-size: 2.2rem;
            }
            
            .form-title {
                font-size: 2rem;
            }
            
            .form-switcher {
                flex-direction: column;
            }
        }

        @media (max-width: 480px) {
            body {
                padding: 10px;
            }
            
            .portal-container {
                padding: 10px;
            }
            
            .welcome-section,
            .forms-section {
                padding: 30px 20px;
            }
            
            .logo-text h1 {
                font-size: 2rem;
            }
            
            .welcome-title {
                font-size: 1.8rem;
            }
            
            .features-list li {
                font-size: 1.1rem;
            }
            
            .form-input {
                padding: 18px 20px 18px 50px;
            }
        }

        /* Animation for form switching */
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(50px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .slide-in {
            animation: slideIn 0.5s ease-out;
        }
    </style>
</head>
<body>
    <div class="portal-container">
        <!-- Header -->
        <div class="portal-header">
            <div class="logo-container">
                <div class="logo-icon">
                    <i class="fas fa-industry"></i>
                </div>
                <div class="logo-text">
                    <h1><span class="brand-highlight">AyurTraceQR</span> Processor Portal</h1>
                    <p>Transform Ayurvedic herbs into premium formulations</p>
                </div>
            </div>
        </div>

        <!-- Main Portal -->
        <div class="portal-main">
            <!-- Welcome Section -->
            <div class="welcome-section">
                <div class="welcome-content">
                    <h2 class="welcome-title">Welcome to Herb Processing</h2>
                    <p class="welcome-subtitle">Join our network of certified processors transforming Ayurvedic herbs into premium formulations with full traceability and quality assurance.</p>
                    
                    <ul class="features-list">
                        <li>
                            <div class="feature-icon">
                                <i class="fas fa-leaf"></i>
                            </div>
                            <span>Certified Ayurvedic herb processing</span>
                        </li>
                        <li>
                            <div class="feature-icon">
                                <i class="fas fa-vial"></i>
                            </div>
                            <span>Quality testing and certification</span>
                        </li>
                        <li>
                            <div class="feature-icon">
                                <i class="fas fa-qrcode"></i>
                            </div>
                            <span>Batch traceability and tracking</span>
                        </li>
                        <li>
                            <div class="feature-icon">
                                <i class="fas fa-shield-alt"></i>
                            </div>
                            <span>GMP and quality compliance</span>
                        </li>
                        <li>
                            <div class="feature-icon">
                                <i class="fas fa-network-wired"></i>
                            </div>
                            <span>Connect with labs and distributors</span>
                        </li>
                    </ul>
                </div>
                
                <div class="section-toggle">
                    <button class="toggle-button" id="switchFormBtn">
                        <i class="fas fa-exchange-alt"></i>
                        <span id="switchText">Switch to Login</span>
                    </button>
                </div>
            </div>

            <!-- Forms Section -->
            <div class="forms-section">
                <div class="form-container">
                    <!-- Form Switcher -->
                    <div class="form-switcher">
                        <button class="switcher-button active" data-form="signup">Register as Processor</button>
                        <button class="switcher-button" data-form="login">Processor Login</button>
                    </div>

                    <!-- Success Message -->
                    <div class="success-message" id="successMessage">
                        <i class="fas fa-check-circle"></i> Registration successful! Please login to access your processor dashboard.
                    </div>

                    <!-- Sign Up Form -->
                    <div class="form-card active" id="signupForm">
                        <div class="form-header">
                            <h2 class="form-title">
                                <i class="fas fa-industry"></i>
                                Register Processor
                            </h2>
                            <p class="form-subtitle">Join our certified network of Ayurvedic herb processors</p>
                        </div>
                        
                        <form class="form" action="distributorreg" method="post" enctype="multipart/form-data" id="signupFormElement">
                            <div class="form-group">
                                <i class="fas fa-user form-icon"></i>
                                <input type="text" placeholder="Processor Business Name" class="form-input" name="name" required>
                                <div class="error-message">Please enter your business name</div>
                            </div>
                            
                            <div class="form-group">
                                <i class="fas fa-envelope form-icon"></i>
                                <input type="email" placeholder="Business Email Address" class="form-input" name="email" required>
                                <div class="error-message">Please enter a valid email address</div>
                            </div>
                            
                            <div class="form-group">
                                <i class="fas fa-lock form-icon"></i>
                                <input type="password" placeholder="Secure Password" class="form-input" name="password" required minlength="6">
                                <div class="error-message">Password must be at least 6 characters</div>
                            </div>
                            
                            <div class="form-group">
                                <i class="fas fa-phone form-icon"></i>
                                <input type="text" placeholder="Contact Number" class="form-input" name="contact" required pattern="[0-9]{10}">
                                <div class="error-message">Please enter a valid 10-digit phone number</div>
                            </div>
                            
                            <div class="form-group">
                                <i class="fas fa-map-marker-alt form-icon"></i>
                                <input type="text" placeholder="Processing Facility Location" class="form-input" name="location" required>
                                <div class="error-message">Please enter your facility location</div>
                            </div>
                            
                            <div class="form-group">
                                <i class="fas fa-file-certificate form-icon"></i>
                                <div class="file-input-wrapper">
                                    <input type="file" class="form-input" name="file" accept=".jpg,.jpeg,.png,.pdf" required>
                                </div>
                                <div class="error-message">Please upload certification/license (JPG, PNG, PDF)</div>
                            </div>
                            
                            <button type="submit" class="submit-button signup-button">
                                <i class="fas fa-user-plus"></i>
                                Register Processor
                            </button>
                        </form>
                        
                        <div class="form-footer">
                            Already registered? 
                            <a href="#" id="switchToLogin">Login here</a>
                        </div>
                    </div>

                    <!-- Login Form -->
                    <div class="form-card" id="loginForm">
                        <div class="form-header">
                            <h2 class="form-title">
                                <i class="fas fa-sign-in-alt"></i>
                                Processor Login
                            </h2>
                            <p class="form-subtitle">Access your processing dashboard and manage herb batches</p>
                        </div>
                        
                        <form class="form" action="distributorlog" method="post" id="loginFormElement">
                            <div class="form-group">
                                <i class="fas fa-envelope form-icon"></i>
                                <input type="email" placeholder="Business Email" class="form-input" name="email" required>
                                <div class="error-message">Please enter your registered email</div>
                            </div>
                            
                            <div class="form-group">
                                <i class="fas fa-lock form-icon"></i>
                                <input type="password" placeholder="Password" class="form-input" name="password" required>
                                <div class="error-message">Please enter your password</div>
                            </div>
                            
                            <button type="submit" class="submit-button">
                                <i class="fas fa-sign-in-alt"></i>
                                Login to Processor Dashboard
                            </button>
                        </form>
                        
                        <div class="form-footer">
                            New to HerbTRACE? 
                            <a href="#" id="switchToSignup">Register as Processor</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Form Switching Logic
        const switchFormBtn = document.getElementById('switchFormBtn');
        const switchText = document.getElementById('switchText');
        const switchToLogin = document.getElementById('switchToLogin');
        const switchToSignup = document.getElementById('switchToSignup');
        const signupForm = document.getElementById('signupForm');
        const loginForm = document.getElementById('loginForm');
        const signupFormElement = document.getElementById('signupFormElement');
        const loginFormElement = document.getElementById('loginFormElement');
        const switcherButtons = document.querySelectorAll('.switcher-button');
        const successMessage = document.getElementById('successMessage');

        // Check for successful registration
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('success') === 'true') {
            showLoginForm();
            successMessage.style.display = 'block';
            setTimeout(() => {
                successMessage.style.display = 'none';
            }, 5000);
        }

        // Form switching functions
        function showSignupForm() {
            signupForm.classList.add('active');
            loginForm.classList.remove('active');
            switchText.textContent = 'Switch to Login';
            
            // Update switcher buttons
            switcherButtons.forEach(btn => {
                if (btn.dataset.form === 'signup') {
                    btn.classList.add('active');
                } else {
                    btn.classList.remove('active');
                }
            });
        }

        function showLoginForm() {
            loginForm.classList.add('active');
            signupForm.classList.remove('active');
            switchText.textContent = 'Switch to Register';
            
            // Update switcher buttons
            switcherButtons.forEach(btn => {
                if (btn.dataset.form === 'login') {
                    btn.classList.add('active');
                } else {
                    btn.classList.remove('active');
                }
            });
        }

        // Event Listeners
        switchFormBtn.addEventListener('click', () => {
            if (signupForm.classList.contains('active')) {
                showLoginForm();
            } else {
                showSignupForm();
            }
        });

        switchToLogin.addEventListener('click', (e) => {
            e.preventDefault();
            showLoginForm();
        });

        switchToSignup.addEventListener('click', (e) => {
            e.preventDefault();
            showSignupForm();
        });

        switcherButtons.forEach(btn => {
            btn.addEventListener('click', () => {
                const formType = btn.dataset.form;
                if (formType === 'login') {
                    showLoginForm();
                } else {
                    showSignupForm();
                }
            });
        });

        // Form Validation
        function validateForm(form) {
            let isValid = true;
            const inputs = form.querySelectorAll('input[required]');
            
            inputs.forEach(input => {
                const errorMsg = input.parentElement.querySelector('.error-message');
                
                if (!input.value.trim()) {
                    input.classList.add('error');
                    errorMsg.style.display = 'block';
                    isValid = false;
                } else if (input.type === 'email') {
                    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    if (!emailPattern.test(input.value)) {
                        input.classList.add('error');
                        errorMsg.textContent = 'Please enter a valid email address';
                        errorMsg.style.display = 'block';
                        isValid = false;
                    } else {
                        input.classList.remove('error');
                        errorMsg.style.display = 'none';
                    }
                } else if (input.type === 'text' && input.name === 'contact') {
                    const phonePattern = /^[0-9]{10}$/;
                    if (!phonePattern.test(input.value)) {
                        input.classList.add('error');
                        errorMsg.textContent = 'Please enter a valid 10-digit phone number';
                        errorMsg.style.display = 'block';
                        isValid = false;
                    } else {
                        input.classList.remove('error');
                        errorMsg.style.display = 'none';
                    }
                }  else {
                    input.classList.remove('error');
                    errorMsg.style.display = 'none';
                }
            });
            
            return isValid;
        }

        // Form Submission Validation
        signupFormElement.addEventListener('submit', function(e) {
            if (!validateForm(this)) {
                e.preventDefault();
                
                const invalidInputs = this.querySelectorAll('.error');
                invalidInputs.forEach(input => {
                    input.style.animation = 'none';
                    setTimeout(() => {
                        input.style.animation = 'shake 0.5s ease-in-out';
                    }, 10);
                });
            }
        });

        loginFormElement.addEventListener('submit', function(e) {
            if (!validateForm(this)) {
                e.preventDefault();
               
                const invalidInputs = this.querySelectorAll('.error');
                invalidInputs.forEach(input => {
                    input.style.animation = 'none';
                    setTimeout(() => {
                        input.style.animation = 'shake 0.5s ease-in-out';
                    }, 10);
                });
            }
        });

        // Real-time validation
        document.querySelectorAll('.form-input').forEach(input => {
            input.addEventListener('input', function() {
                if (this.value.trim()) {
                    this.classList.remove('error');
                    const errorMsg = this.parentElement.querySelector('.error-message');
                    if (errorMsg) {
                        errorMsg.style.display = 'none';
                    }
                }
            });
        });

        // Add shake animation for errors
        const style = document.createElement('style');
        style.textContent = `
            @keyframes shake {
                0%, 100% { transform: translateX(0); }
                10%, 30%, 50%, 70%, 90% { transform: translateX(-5px); }
                20%, 40%, 60%, 80% { transform: translateX(5px); }
            }
        `;
        document.head.appendChild(style);

        // File input styling
        document.querySelector('input[type="file"]').addEventListener('change', function(e) {
            if (this.files.length > 0) {
                this.style.color = 'var(--primary-green)';
                this.style.fontWeight = '600';
            }
        });
    </script>
</body>
</html>