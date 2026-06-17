<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Farmer Registration - HerbTRACE</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        :root {
            --primary-green: #2d5a27;
            --secondary-green: #4a7c59;
            --light-green: #8a9b69;
            --accent-gold: #c8a951;
            --earth-brown: #8b7355;
            --leaf-light: #e8f5e9;
        }
        
        body {
            background: linear-gradient(rgba(45, 90, 39, 0.85), rgba(74, 124, 89, 0.9)), 
                        url('https://plus.unsplash.com/premium_photo-1674999950942-3c4581efc338?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8YXl1cnZlZGljJTIwaGVyYnN8ZW58MHx8MHx8fDA%3D');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            min-height: 100vh;
            font-family: 'Poppins', sans-serif;
        }
        
        .auth-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(45, 90, 39, 0.25);
            overflow: hidden;
            min-height: 600px;
            margin: 50px auto;
            border: 1px solid rgba(45, 90, 39, 0.1);
        }
        
        .auth-header {
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            color: white;
            padding: 40px 30px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .auth-header::before {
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
        
        .auth-header h2 {
            margin: 0;
            font-weight: 700;
            position: relative;
            z-index: 1;
        }
        
        .auth-header p {
            opacity: 0.95;
            margin: 10px 0 0 0;
            position: relative;
            z-index: 1;
        }
        
        .auth-tabs {
            display: flex;
            background: var(--leaf-light);
            border-bottom: 2px solid rgba(45, 90, 39, 0.1);
        }
        
        .auth-tab {
            flex: 1;
            padding: 18px;
            text-align: center;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
            border-bottom: 4px solid transparent;
            color: var(--primary-green);
            position: relative;
            overflow: hidden;
        }
        
        .auth-tab.active {
            background: white;
            color: var(--secondary-green);
            border-bottom: 4px solid var(--accent-gold);
        }
        
        .auth-tab:hover:not(.active) {
            background: rgba(74, 124, 89, 0.1);
        }
        
        .auth-tab i {
            margin-right: 8px;
        }
        
        .auth-form {
            padding: 40px;
            display: none;
            position: relative;
        }
        
        .auth-form.active {
            display: block;
            animation: fadeIn 0.5s;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        .form-control {
            padding: 14px 18px;
            border: 2px solid rgba(45, 90, 39, 0.15);
            border-radius: 12px;
            transition: all 0.3s;
            font-size: 15px;
            font-family: 'Poppins', sans-serif;
        }
        
        .form-control:focus {
            border-color: var(--secondary-green);
            box-shadow: 0 0 0 0.25rem rgba(74, 124, 89, 0.25);
        }
        
        .input-icon {
            position: relative;
        }
        
        .input-icon i {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--light-green);
            z-index: 2;
        }
        
        .input-icon .form-control {
            padding-left: 50px;
        }
        
        .btn-auth {
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 12px;
            font-weight: 600;
            width: 100%;
            transition: all 0.3s;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-family: 'Poppins', sans-serif;
        }
        
        .btn-auth:hover {
            background: linear-gradient(135deg, #1a3c16, #2d5a27);
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(45, 90, 39, 0.2);
        }
        
        .file-input-container {
            position: relative;
            overflow: hidden;
            display: inline-block;
            width: 100%;
        }
        
        .file-input-container input[type="file"] {
            position: absolute;
            left: 0;
            top: 0;
            opacity: 0;
            width: 100%;
            height: 100%;
            cursor: pointer;
        }
        
        .file-input-label {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 14px 18px;
            background: var(--leaf-light);
            border: 2px dashed rgba(74, 124, 89, 0.3);
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s;
            color: var(--primary-green);
        }
        
        .file-input-label:hover {
            border-color: var(--secondary-green);
            background: rgba(74, 124, 89, 0.1);
        }
        
        .file-input-label i {
            color: var(--secondary-green);
        }
        
        .farmer-icon {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 25px;
            box-shadow: 0 10px 25px rgba(45, 90, 39, 0.3);
            position: relative;
            z-index: 1;
        }
        
        .farmer-icon::before {
            content: '';
            position: absolute;
            width: 110px;
            height: 110px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            z-index: -1;
        }
        
        .farmer-icon i {
            font-size: 48px;
            color: white;
        }
        
        .form-footer {
            text-align: center;
            margin-top: 25px;
            color: var(--light-green);
        }
        
        .form-footer a {
            color: var(--secondary-green);
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .form-footer a:hover {
            color: var(--primary-green);
            text-decoration: underline;
        }
        
        .form-check-input:checked {
            background-color: var(--secondary-green);
            border-color: var(--secondary-green);
        }
        
        .form-check-label a {
            color: var(--secondary-green);
            font-weight: 500;
        }
        
        .leaf-decoration {
            position: absolute;
            opacity: 0.05;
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
            bottom: 10%;
            left: 5%;
            width: 120px;
            height: 120px;
            transform: rotate(-20deg);
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
            background-size: contain;
        }
        
        .brand-header {
            position: absolute;
            top: 25px;
            left: 25px;
            z-index: 100;
        }
        
        .brand-header h3 {
            margin: 0;
            font-weight: 700;
            color: white;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }
        
        .brand-header h3 .brand-herb {
            color: #e8f5e9;
            font-weight: 700;
        }
        
        .brand-header h3 .brand-trace {
            color: #ffdd40;
            font-weight: 700;
        }
        
        .brand-header small {
            color: rgba(255, 255, 255, 0.9);
            font-size: 12px;
            display: block;
            margin-top: -3px;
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
        
        @media (max-width: 768px) {
            .auth-container {
                margin: 20px;
                min-height: auto;
            }
            
            .auth-form {
                padding: 30px 20px;
            }
            
            .auth-header {
                padding: 30px 20px;
            }
            
            .farmer-icon {
                width: 80px;
                height: 80px;
            }
            
            .farmer-icon i {
                font-size: 36px;
            }
        }
    </style>
</head>
<body>
    <!-- Brand Header -->
    <div class="brand-header">
        <h3>
           <!--  <span class="brand-herb">Herb</span> -->
            <span class="brand-trace">AyurTraceQR</span>
        </h3>
        <small>Ayurvedic Herb Supply Chain with Blockchain</small>
    </div>

    <!-- Leaf Decorations -->
    <div class="leaf-decoration leaf-1"></div>
    <div class="leaf-decoration leaf-2"></div>

    <div class="container">
        <div class="row justify-content-center align-items-center min-vh-100">
            <div class="col-md-8 col-lg-6">
                <div class="auth-container">
                    
                    <!-- Farmer Header -->
                    <div class="auth-header">
                        <div class="farmer-icon">
                            <i class="fas fa-seedling"></i>
                        </div>
                        <h2>Farmer Portal</h2>
                        <p>Sustainable Herb Collection & Traceability</p>
                        <span class="blockchain-badge">Geo-tagged Collection Module</span>
                    </div>
                    
                    <!-- Tabs -->
                    <div class="auth-tabs">
                        <div class="auth-tab active" onclick="showForm('login')">
                            <i class="fas fa-sign-in-alt"></i>Farmer Sign In
                        </div>
                        <div class="auth-tab" onclick="showForm('register')">
                            <i class="fas fa-user-plus"></i>Farmer Registration
                        </div>
                    </div>
                    
                    <!-- Login Form -->
                    <div class="auth-form active" id="loginForm">
                        <form action="makerlog" method="post">
                            <div class="form-group">
                                <div class="input-icon">
                                    <i class="fas fa-envelope"></i>
                                    <input type="email" 
                                           class="form-control" 
                                           placeholder="Email Address" 
                                           name="email"
                                           required>
                                </div>
                            </div>
                            
                            <div class="form-group">
                                <div class="input-icon">
                                    <i class="fas fa-lock"></i>
                                    <input type="password" 
                                           class="form-control" 
                                           placeholder="Password" 
                                           name="password"
                                           required>
                                </div>
                            </div>
                            
                            <div class="form-group">
                                <button type="submit" class="btn-auth">
                                    <i class="fas fa-sign-in-alt me-2"></i>Sign In to Farmer Portal
                                </button>
                            </div>
                            
                            <div class="form-footer">
                                <div>New to HerbTRACE? 
                                    <a href="#" onclick="showForm('register')">Register as Farmer</a>
                                </div>
                            </div>
                        </form>
                    </div>
                    
                    <!-- Registration Form -->
                    <div class="auth-form" id="registerForm">
                        <form action="makerreg" method="post" enctype="multipart/form-data">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <div class="input-icon">
                                            <i class="fas fa-user"></i>
                                            <input type="text" 
                                                   class="form-control" 
                                                   placeholder="Full Name" 
                                                   name="user"
                                                   required>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <div class="input-icon">
                                            <i class="fas fa-phone"></i>
                                            <input type="text" 
                                                   class="form-control" 
                                                   placeholder="Contact Number" 
                                                   name="contact"
                                                   required>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="form-group">
                                <div class="input-icon">
                                    <i class="fas fa-envelope"></i>
                                    <input type="email" 
                                           class="form-control" 
                                           placeholder="Email Address" 
                                           name="email"
                                           required>
                                </div>
                            </div>
                            
                            <div class="form-group">
                                <div class="input-icon">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <input type="text" 
                                           class="form-control" 
                                           placeholder="Farmer Location" 
                                           name="location"
                                           required>
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <div class="input-icon">
                                            <i class="fas fa-lock"></i>
                                            <input type="password" 
                                                   class="form-control" 
                                                   placeholder="Password" 
                                                   name="pass"
                                                   required>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <div class="input-icon">
                                            <i class="fas fa-lock"></i>
                                            <input type="password" 
                                                   class="form-control" 
                                                   placeholder="Confirm Password"
                                                   required>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label" style="color: var(--primary-green); font-weight: 600;">
                                    <i class="fas fa-camera me-2"></i>Upload Farmer Proof
                                </label>
                                <div class="file-input-container">
                                    <label class="file-input-label">
                                        <span id="fileName">Choose file...</span>
                                        <i class="fas fa-cloud-upload-alt"></i>
                                    </label>
                                    <input type="file" 
                                           name="file" 
                                           id="fileInput"
                                           accept="image/*"
                                           required
                                           onchange="updateFileName()">
                                </div>
                                <small class="text-muted" style="color: var(--light-green) !important;">
                                    Accepted formats: JPG, PNG, GIF. Max size: 1MB
                                </small>
                            </div>
                            
                           
                            
                            <div class="form-group">
                                <button type="submit" class="btn-auth">
                                    <i class="fas fa-user-plus me-2"></i>Register as Farmer
                                </button>
                            </div>
                            
                            <div class="form-footer">
                                <div>Already have an account? 
                                    <a href="#" onclick="showForm('login')">Sign in here</a>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        function showForm(formType) {
            // Hide all forms
            document.getElementById('loginForm').classList.remove('active');
            document.getElementById('registerForm').classList.remove('active');
            
            // Remove active class from all tabs
            document.querySelectorAll('.auth-tab').forEach(tab => {
                tab.classList.remove('active');
            });
            
            // Show selected form and activate tab
            if (formType === 'login') {
                document.getElementById('loginForm').classList.add('active');
                document.querySelectorAll('.auth-tab')[0].classList.add('active');
            } else {
                document.getElementById('registerForm').classList.add('active');
                document.querySelectorAll('.auth-tab')[1].classList.add('active');
            }
        }
        
        function updateFileName() {
            const fileInput = document.getElementById('fileInput');
            const fileName = document.getElementById('fileName');
            
            if (fileInput.files.length > 0) {
                fileName.textContent = fileInput.files[0].name;
            } else {
                fileName.textContent = 'Choose file...';
            }
        }
        
        // Password validation
        document.addEventListener('DOMContentLoaded', function() {
            const forms = document.querySelectorAll('form');
            forms.forEach(form => {
                form.addEventListener('submit', function(e) {
                    const passwordInputs = form.querySelectorAll('input[type="password"]');
                    if (passwordInputs.length === 2) {
                        if (passwordInputs[0].value !== passwordInputs[1].value) {
                            e.preventDefault();
                            alert('Passwords do not match! Please ensure both passwords are identical.');
                            return false;
                        }
                    }
                    return true;
                });
            });
        });
        
        // Initialize with login form
        window.onload = function() {
            showForm('login');
        };
    </script>
</body>
</html>