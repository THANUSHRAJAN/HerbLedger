<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AyurTraceQR - Manufacturer Portal</title>

<!-- Bootstrap CSS -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.6.0/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<!-- Animate CSS -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">

<style>
    :root {
        --primary-green: #2d5a27;
        --secondary-green: #4a7c59;
        --light-green: #8a9b69;
        --accent-gold: #c8a951;
        --earth-brown: #8b7355;
        --leaf-light: #e8f5e9;
        --herb-dark: #1a3c16;
        --light-bg: #f9fdf8;
    }
    
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }
    
    body {
        font-family: 'Poppins', sans-serif;
        background-color: var(--light-bg);
        background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.05' fill-rule='evenodd'/%3E%3C/svg%3E");
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 20px;
    }
    
    .manufacturer-container {
        background: white;
        border-radius: 20px;
        box-shadow: 0 20px 40px rgba(45, 90, 39, 0.15);
        overflow: hidden;
        width: 100%;
        max-width: 900px;
        min-height: 750px;
        border: 1px solid rgba(138, 155, 105, 0.2);
    }
    
    .manufacturer-header {
        background: linear-gradient(135deg, var(--earth-brown), var(--accent-gold));
        color: white;
        padding: 35px;
        text-align: center;
        position: relative;
        overflow: hidden;
    }
    
    .manufacturer-header::before {
        content: '';
        position: absolute;
        top: -50%;
        left: -50%;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle, rgba(255,255,255,0.1) 1%, transparent 1%);
        background-size: 20px 20px;
        opacity: 0.3;
    }
    
    .manufacturer-logo {
        font-size: 2.8rem;
        font-weight: 700;
        margin-bottom: 10px;
        position: relative;
        z-index: 1;
    }
    
    .brand-herb {
        color: #e8f5e9 !important;
        font-weight: 700;
    }
    
    .brand-trace {
        color: #ffd700 !important;
    }
    
    .manufacturer-subtitle {
        font-size: 1.3rem;
        opacity: 0.95;
        position: relative;
        z-index: 1;
    }
    
    .manufacturer-role {
        display: inline-block;
        background: rgba(26, 60, 22, 0.3);
        padding: 8px 20px;
        border-radius: 50px;
        margin-top: 15px;
        font-size: 0.9rem;
        position: relative;
        z-index: 1;
        border: 1px solid rgba(200, 169, 81, 0.5);
    }
    
    .manufacturer-body {
        padding: 40px;
        display: flex;
        flex-direction: column;
        align-items: center;
    }
    
    .auth-tabs {
        display: flex;
        justify-content: center;
        margin-bottom: 40px;
        background: var(--leaf-light);
        border-radius: 50px;
        padding: 5px;
        width: 100%;
        max-width: 500px;
        border: 2px solid rgba(45, 90, 39, 0.1);
    }
    
    .auth-tab {
        flex: 1;
        text-align: center;
        padding: 15px 30px;
        cursor: pointer;
        border-radius: 50px;
        font-weight: 600;
        transition: all 0.3s ease;
        color: var(--herb-dark);
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }
    
    .auth-tab.active {
        background: linear-gradient(135deg, var(--earth-brown), var(--accent-gold));
        color: white;
        box-shadow: 0 5px 15px rgba(139, 115, 85, 0.3);
    }
    
    .auth-form {
        width: 100%;
        max-width: 600px;
        display: none;
        animation: fadeIn 0.5s ease;
    }
    
    .auth-form.active {
        display: block;
    }
    
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
    
    .form-group {
        margin-bottom: 25px;
        position: relative;
    }
    
    .form-label {
        display: block;
        margin-bottom: 8px;
        color: var(--herb-dark);
        font-weight: 600;
        font-size: 0.9rem;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }
    
    .form-control {
        width: 100%;
        padding: 15px 20px;
        border: 2px solid rgba(138, 155, 105, 0.3);
        border-radius: 10px;
        font-size: 1rem;
        transition: all 0.3s ease;
        background: white;
        font-family: 'Poppins', sans-serif;
    }
    
    .form-control:focus {
        border-color: var(--earth-brown);
        box-shadow: 0 0 0 3px rgba(139, 115, 85, 0.1);
        outline: none;
    }
    
    .input-icon {
        position: absolute;
        right: 20px;
        top: 42px;
        color: var(--light-green);
    }
    
    .btn-manufacturer {
        background: linear-gradient(135deg, var(--earth-brown), var(--accent-gold));
        color: white;
        border: none;
        padding: 16px 40px;
        border-radius: 10px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        width: 100%;
        margin-top: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        font-family: 'Poppins', sans-serif;
    }
    
    .btn-manufacturer:hover {
        transform: translateY(-3px);
        box-shadow: 0 10px 25px rgba(139, 115, 85, 0.3);
    }
    
    .btn-manufacturer:active {
        transform: translateY(0);
    }
    
    .btn-secondary {
        background: linear-gradient(135deg, var(--secondary-green), var(--light-green));
    }
    
    .btn-secondary:hover {
        box-shadow: 0 10px 25px rgba(74, 124, 89, 0.3);
    }
    
    .form-section-title {
        color: var(--herb-dark);
        font-size: 1.2rem;
        margin: 25px 0 15px 0;
        padding-bottom: 10px;
        border-bottom: 2px solid var(--leaf-light);
        display: flex;
        align-items: center;
        gap: 10px;
    }
    
    .form-section-title i {
        color: var(--earth-brown);
    }
    
    .quick-actions {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 25px;
        width: 100%;
        max-width: 800px;
        margin-top: 50px;
    }
    
    .action-card {
        background: white;
        border-radius: 15px;
        padding: 25px;
        text-align: center;
        box-shadow: 0 10px 25px rgba(45, 90, 39, 0.08);
        transition: all 0.3s ease;
        cursor: pointer;
        border: 2px solid transparent;
        position: relative;
        overflow: hidden;
    }
    
    .action-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 5px;
        background: linear-gradient(90deg, var(--earth-brown), var(--accent-gold));
    }
    
    .action-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 20px 40px rgba(45, 90, 39, 0.15);
        border-color: rgba(139, 115, 85, 0.2);
    }
    
    .action-icon {
        font-size: 2.8rem;
        color: var(--earth-brown);
        margin-bottom: 20px;
        display: inline-block;
        position: relative;
        padding: 15px;
        background: var(--leaf-light);
        border-radius: 50%;
        width: 70px;
        height: 70px;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    
    .action-title {
        font-size: 1.2rem;
        font-weight: 600;
        color: var(--herb-dark);
        margin-bottom: 12px;
    }
    
    .action-desc {
        color: #5d6d53;
        font-size: 0.9rem;
        line-height: 1.5;
    }
    
    .password-toggle {
        position: absolute;
        right: 45px;
        top: 42px;
        cursor: pointer;
        color: var(--light-green);
    }
    
    .alert {
        padding: 15px 20px;
        border-radius: 10px;
        margin-bottom: 25px;
        display: none;
        animation: fadeIn 0.5s ease;
        border-left: 4px solid;
    }
    
    .alert-success {
        background: rgba(45, 90, 39, 0.1);
        border-left-color: var(--primary-green);
        color: var(--primary-green);
    }
    
    .alert-error {
        background: rgba(231, 76, 60, 0.1);
        border-left-color: #e74c3c;
        color: #e74c3c;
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
    
    .cert-badge {
        background: linear-gradient(45deg, var(--primary-green), var(--secondary-green));
        color: white;
        padding: 4px 12px;
        border-radius: 20px;
        font-size: 0.75rem;
        font-weight: 600;
        display: inline-block;
        margin-left: 10px;
    }
    
    @media (max-width: 768px) {
        .manufacturer-container {
            margin: 10px;
            min-height: auto;
        }
        
        .manufacturer-body {
            padding: 25px;
        }
        
        .quick-actions {
            grid-template-columns: 1fr;
        }
        
        .auth-tab {
            padding: 12px 20px;
            font-size: 0.9rem;
        }
        
        .manufacturer-logo {
            font-size: 2.2rem;
        }
        
        .manufacturer-subtitle {
            font-size: 1.1rem;
        }
    }
    
    .return-home {
        color: var(--earth-brown);
        text-decoration: none;
        font-weight: 500;
        display: inline-flex;
        align-items: center;
        gap: 8px;
        margin-top: 20px;
        transition: all 0.3s;
    }
    
    .return-home:hover {
        color: var(--herb-dark);
        text-decoration: underline;
        transform: translateX(-5px);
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

<div class="manufacturer-container animate__animated animate__fadeIn">
    <div class="manufacturer-header">
        <div class="manufacturer-logo">
            <i class="fas fa-industry"></i> <span class="brand-herb">AyurTraceQR</span>
        </div>
        <div class="manufacturer-subtitle">Manufacturer Portal - Formulation & Packaging</div>
        <div class="manufacturer-role">
            <i class="fas fa-prescription-bottle-alt"></i> Ayurvedic Product Manufacturing
        </div>
    </div>
    
    <div class="manufacturer-body">
        <!-- Alert Messages -->
        <div id="successAlert" class="alert alert-success">
            <i class="fas fa-check-circle"></i> <strong>Success!</strong> Registration completed successfully.
        </div>
        
        <div id="errorAlert" class="alert alert-error">
            <i class="fas fa-exclamation-circle"></i> <strong>Error!</strong> Please fill in all required fields correctly.
        </div>
        
        <!-- Authentication Tabs -->
        <div class="auth-tabs">
            <div class="auth-tab active" onclick="showForm('login')">
                <i class="fas fa-sign-in-alt"></i> Manufacturer Login
            </div>
            <div class="auth-tab" onclick="showForm('signup')">
                <i class="fas fa-industry"></i> Manufacturer Registration
            </div>
        </div>
        
        <!-- Login Form -->
        <div id="loginForm" class="auth-form active">
            <h3 class="text-center mb-4" style="color: var(--herb-dark);">
                <i class="fas fa-prescription-bottle-alt"></i> Welcome Back, Manufacturer
            </h3>
            <p class="text-center mb-4" style="color: #5d6d53;">Login to access formulation tools, batch processing, and QR code generation</p>
            
            <form action="customerlog" method="post" id="loginFormElement">
                <div class="form-group">
                    <label class="form-label">Manufacturer Email</label>
                    <input type="text" name="email" class="form-control" placeholder="manufacturer@gmail.com" required>
                    <i class="fas fa-envelope input-icon"></i>
                </div>
                
                <div class="form-group">
                    <label class="form-label">Password</label>
                    <input type="password" name="pass" class="form-control" placeholder="Enter your password" id="loginPassword" required>
                    <i class="fas fa-lock input-icon"></i>
                    <span class="password-toggle" onclick="togglePassword('loginPassword', this)">
                        <i class="fas fa-eye"></i>
                    </span>
                </div>
                
                <div class="form-group">
                    <button type="submit" class="btn-manufacturer">
                        <i class="fas fa-sign-in-alt"></i> Login to Manufacturing Portal
                    </button>
                </div>
            </form>
            
            <div class="text-center mt-4">
                <a href="index.jsp" class="return-home">
                    <i class="fas fa-arrow-left"></i> Return to Main Website
                </a>
            </div>
        </div>
        
        <!-- Registration Form -->
        <div id="signupForm" class="auth-form">
            <h3 class="text-center mb-4" style="color: var(--herb-dark);">
                <i class="fas fa-industry"></i> Register New Manufacturing Unit
            </h3>
            <p class="text-center mb-4" style="color: #5d6d53;">Register your Ayurvedic manufacturing facility for blockchain traceability</p>
            
            <form action="customerreg" method="post" enctype="multipart/form-data" id="signupFormElement">
                <div class="form-section-title">
                    <i class="fas fa-building"></i> Company Information
                </div>
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label">Company Name </label>
                            <input type="text" name="company" class="form-control" placeholder="Enter Your Company Name" required>
                            <i class="fas fa-building input-icon"></i>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label">License Number <span class="cert-badge">GMP</span></label>
                            <input type="text" name="license" class="form-control" placeholder="Enter Your License Number" required>
                            <i class="fas fa-certificate input-icon"></i>
                        </div>
                    </div>
                </div>
                
                <div class="form-section-title">
                    <i class="fas fa-user-tie"></i> Contact Person
                </div>
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label">Manufacturer Name</label>
                            <input type="text" name="name" class="form-control" placeholder="Enter Manufacturer Name" required>
                            <i class="fas fa-user input-icon"></i>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label">Email Address <span class="cert-badge">REQUIRED</span></label>
                            <input type="email" name="email" class="form-control" placeholder="Enter Manufacturer Email Address" required>
                            <i class="fas fa-envelope input-icon"></i>
                        </div>
                    </div>
                </div>
                
                <div class="form-section-title">
                    <i class="fas fa-shield-alt"></i> Security & Access
                </div>
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label">Password </label>
                            <input type="password" name="pass" class="form-control" placeholder="Create secure password" id="signupPassword" required>
                            <i class="fas fa-lock input-icon"></i>
                            <span class="password-toggle" onclick="togglePassword('signupPassword', this)">
                                <i class="fas fa-eye"></i>
                            </span>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label">Confirm Password</label>
                            <input type="password" name="confirm_pass" class="form-control" placeholder="Confirm password" id="confirmPassword" required>
                            <i class="fas fa-lock input-icon"></i>
                            <span class="password-toggle" onclick="togglePassword('confirmPassword', this)">
                                <i class="fas fa-eye"></i>
                            </span>
                        </div>
                    </div>
                </div>
                
                <div class="form-section-title">
                    <i class="fas fa-map-marker-alt"></i> Location Details
                </div>
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label">Contact Number</label>
                            <input type="tel" name="contact" class="form-control" placeholder="+91 98765 43210" required>
                            <i class="fas fa-phone input-icon"></i>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label">Manufacturing Location</label>
                            <input type="text" name="location" class="form-control" placeholder="Enter Location" required>
                            <i class="fas fa-map-marker-alt input-icon"></i>
                        </div>
                    </div>
                </div>
                
                
                 <div class="form-section-title">
                    <i class="fas fa-map-marker-alt"></i> Manufacturer Proof
                </div>
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label">Upload Proof</label>
                            <input type="file" name="file" class="form-control" placeholder="Upload Proof" required>
                            <i class="fas fa-file input-icon"></i>
                        </div>
                    </div>
                   
                </div>
               
                
                <div class="form-group">
                    <button type="submit" class="btn-manufacturer btn-secondary">
                        <i class="fas fa-industry"></i> Register Manufacturing Unit
                    </button>
                </div>
            </form>
            
            <div class="text-center mt-4">
                <a href="index.jsp" class="return-home">
                    <i class="fas fa-arrow-left"></i> Return to Main Website
                </a>
            </div>
        </div>
        
      
    </div>
</div>

<!-- jQuery -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>

<script>
    // Show/Hide Forms
    function showForm(formType) {
        // Update active tab
        document.querySelectorAll('.auth-tab').forEach(tab => {
            tab.classList.remove('active');
        });
        
        if (formType === 'login') {
            document.querySelectorAll('.auth-tab')[0].classList.add('active');
        } else {
            document.querySelectorAll('.auth-tab')[1].classList.add('active');
        }
        
        // Show selected form
        document.querySelectorAll('.auth-form').forEach(form => {
            form.classList.remove('active');
        });
        document.getElementById(formType + 'Form').classList.add('active');
    }
    
    // Toggle Password Visibility
    function togglePassword(inputId, toggleIcon) {
        const input = document.getElementById(inputId);
        const icon = toggleIcon.querySelector('i');
        
        if (input.type === 'password') {
            input.type = 'text';
            icon.classList.remove('fa-eye');
            icon.classList.add('fa-eye-slash');
        } else {
            input.type = 'password';
            icon.classList.remove('fa-eye-slash');
            icon.classList.add('fa-eye');
        }
    }
    
    // Form Validation
    document.getElementById('signupFormElement').addEventListener('submit', function(e) {
        const password = document.getElementById('signupPassword').value;
        const confirmPassword = document.getElementById('confirmPassword').value;
        
        if (password !== confirmPassword) {
            e.preventDefault();
            showError('Passwords do not match! Please ensure both passwords are identical.');
            return false;
        }
        
        
        if (!document.getElementById('termsCheck').checked) {
            e.preventDefault();
            showError('You must agree to the terms and conditions to register.');
            return false;
        }
        
        showSuccess('Manufacturing unit registration submitted successfully!');
        return true;
    });
    
    // Show Success Message
    function showSuccess(message) {
        const alert = document.getElementById('successAlert');
        alert.querySelector('strong').nextSibling.textContent = ' ' + message;
        alert.style.display = 'block';
        setTimeout(() => {
            alert.style.display = 'none';
        }, 5000);
    }
    
    // Show Error Message
    function showError(message) {
        const alert = document.getElementById('errorAlert');
        alert.querySelector('strong').nextSibling.textContent = ' ' + message;
        alert.style.display = 'block';
        setTimeout(() => {
            alert.style.display = 'none';
        }, 5000);
    }
    
    // Check URL parameters for messages
    window.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        
        // Show success message if redirected from successful registration
        if (urlParams.has('success') && urlParams.get('success') === 'true') {
            showSuccess('Registration successful! Your manufacturing unit is now registered.');
            showForm('login');
        }
        
        // Show error message if registration failed
        if (urlParams.has('error')) {
            showError(urlParams.get('error'));
            showForm('signup');
        }
        
        // Auto-show login if redirected
        if (urlParams.has('action') && urlParams.get('action') === 'login') {
            showForm('login');
        }
    });
    
    // Add animation to action cards on hover
    document.querySelectorAll('.action-card').forEach(card => {
        card.addEventListener('mouseenter', function() {
            this.style.transform = 'translateY(-8px) scale(1.02)';
        });
        
        card.addEventListener('mouseleave', function() {
            this.style.transform = 'translateY(0) scale(1)';
        });
    });
</script>
</body>
</html>