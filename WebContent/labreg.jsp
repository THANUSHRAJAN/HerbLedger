<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <title>Lab Unit - HerbTRACE</title>
    
    <style>
        :root {
            --primary-green: #2d5a27;
            --secondary-green: #4a7c59;
            --light-green: #8a9b69;
            --accent-gold: #c8a951;
            --earth-brown: #8b7355;
            --leaf-light: #e8f5e9;
            --dark-green: #1a3c16;
            --processing-orange: #f39c12;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background-color: #f9fdf8;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            position: relative;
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
            left: 5%;
            width: 150px;
            height: 150px;
            transform: rotate(45deg);
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
            background-size: contain;
        }
        
        .leaf-2 {
            bottom: 20%;
            right: 3%;
            width: 100px;
            height: 100px;
            transform: rotate(120deg);
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
            background-size: contain;
        }

        .container {
            display: flex;
            width: 100%;
            max-width: 1100px;
            background: white;
            border-radius: 25px;
            overflow: hidden;
            box-shadow: 0 20px 50px rgba(45, 90, 39, 0.15);
            position: relative;
            z-index: 1;
            border: 2px solid var(--leaf-light);
        }

        .form-container {
            flex: 1;
            padding: 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .separator {
            position: relative;
            width: 1px;
            background: linear-gradient(to bottom, transparent, var(--light-green), transparent);
            margin: 30px 0;
        }

        .separator::before {
            content: "OR";
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: white;
            padding: 12px;
            color: var(--processing-orange);
            font-weight: 700;
            border-radius: 50%;
            width: 50px;
            height: 50px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 3px solid var(--processing-orange);
            font-size: 14px;
            box-shadow: 0 5px 15px rgba(243, 156, 18, 0.2);
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
        }

        .logo {
            margin-bottom: 20px;
        }

        .logo i {
            font-size: 50px;
            color: var(--processing-orange);
            background: linear-gradient(135deg, var(--processing-orange), #e67e22);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            display: inline-block;
            padding: 15px;
            background-color: var(--leaf-light);
            border-radius: 50%;
            margin-bottom: 15px;
            border: 3px solid rgba(243, 156, 18, 0.2);
        }

        .header h2 {
            color: var(--primary-green);
            font-size: 32px;
            margin-bottom: 10px;
            position: relative;
            display: inline-block;
            font-weight: 700;
        }

        .header h2::after {
            content: '';
            position: absolute;
            width: 60px;
            height: 4px;
            background: linear-gradient(to right, var(--processing-orange), var(--secondary-green));
            bottom: -15px;
            left: 50%;
            transform: translateX(-50%);
            border-radius: 2px;
        }

        .header p {
            color: var(--light-green);
            font-size: 15px;
            margin-top: 25px;
            line-height: 1.6;
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-group i {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--secondary-green);
            font-size: 18px;
            z-index: 2;
        }

        .form-group input {
            width: 100%;
            padding: 18px 20px 18px 55px;
            border: 2px solid var(--leaf-light);
            border-radius: 12px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #f9fdf8;
            color: var(--dark-green);
            font-family: 'Poppins', sans-serif;
        }

        .form-group input:focus {
            border-color: var(--processing-orange);
            box-shadow: 0 0 0 0.2rem rgba(243, 156, 18, 0.25);
            outline: none;
            background: white;
            transform: translateY(-2px);
        }

        .form-group input::placeholder {
            color: var(--light-green);
            opacity: 0.8;
        }

        .file-input-wrapper {
            position: relative;
            overflow: hidden;
            display: inline-block;
            width: 100%;
        }

        .file-input-wrapper input[type="file"] {
            font-size: 100px;
            position: absolute;
            left: 0;
            top: 0;
            opacity: 0;
            cursor: pointer;
        }

        .file-input-button {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 18px;
            background: var(--leaf-light);
            border: 3px dashed var(--processing-orange);
            border-radius: 12px;
            color: var(--processing-orange);
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 16px;
        }

        .file-input-button:hover {
            background: var(--processing-orange);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(243, 156, 18, 0.2);
        }

        .file-input-button i {
            margin-right: 12px;
            font-size: 20px;
        }

        .file-name {
            font-size: 14px;
            color: var(--light-green);
            margin-top: 8px;
            padding-left: 10px;
            font-style: italic;
        }

        .submit-btn {
            width: 100%;
            padding: 18px;
            background: linear-gradient(135deg, var(--processing-orange), #e67e22);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-top: 15px;
            box-shadow: 0 5px 15px rgba(243, 156, 18, 0.3);
        }

        .submit-btn i {
            margin-right: 12px;
            font-size: 18px;
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(243, 156, 18, 0.4);
            background: linear-gradient(135deg, #e67e22, var(--processing-orange));
        }

        .switch-form {
            text-align: center;
            margin-top: 25px;
            color: var(--light-green);
            font-size: 15px;
        }

        .switch-form a {
            color: var(--processing-orange);
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            position: relative;
            padding: 5px 0;
        }

        .switch-form a:hover {
            color: var(--secondary-green);
        }

        .switch-form a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            background: var(--secondary-green);
            bottom: 0;
            left: 0;
            transition: width 0.3s ease;
        }

        .switch-form a:hover::after {
            width: 100%;
        }

        .security-note {
            text-align: center;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid var(--leaf-light);
        }

        .security-note p {
            font-size: 13px;
            color: var(--light-green);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .security-note i {
            color: var(--secondary-green);
            font-size: 16px;
        }

        .herbtrace-badge {
            position: absolute;
            top: -15px;
            left: 50%;
            transform: translateX(-50%);
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            color: white;
            padding: 8px 25px;
            border-radius: 30px;
            font-size: 14px;
            font-weight: 600;
            box-shadow: 0 5px 15px rgba(45, 90, 39, 0.3);
            z-index: 2;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .brand-herb {
            color: #e8f5e9;
            font-weight: 700;
        }
        
        .brand-trace {
            color: #ffdd40;
            font-weight: 700;
        }

        @media (max-width: 768px) {
            .container {
                flex-direction: column;
                max-width: 500px;
                margin: 20px;
            }
            
            .form-container {
                padding: 30px;
            }
            
            .separator {
                width: 100%;
                height: 1px;
                margin: 0;
            }
            
            .separator::before {
                top: 50%;
                left: 50%;
                transform: translate(-50%, -50%);
            }
            
            .header h2 {
                font-size: 26px;
            }
            
            .logo i {
                font-size: 40px;
                padding: 12px;
            }
        }

        /* Form Container Specific Styles */
        .form-container:first-child {
            background: linear-gradient(135deg, rgba(243, 156, 18, 0.03), rgba(74, 124, 89, 0.03));
        }

        .form-container:last-child {
            background: linear-gradient(135deg, rgba(45, 90, 39, 0.03), rgba(232, 245, 233, 0.1));
        }

        /* Animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .fade-in {
            animation: fadeIn 0.6s ease-out;
        }

        /* Success/Error Messages */
        .message {
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 500;
            animation: fadeIn 0.5s ease-out;
        }

        .success {
            background-color: rgba(46, 204, 113, 0.1);
            color: #27ae60;
            border: 1px solid rgba(46, 204, 113, 0.3);
        }

        .error {
            background-color: rgba(231, 76, 60, 0.1);
            color: #e74c3c;
            border: 1px solid rgba(231, 76, 60, 0.3);
        }
    </style>
</head>

<body>
    <!-- Leaf Decorations -->
    <div class="leaf-decoration leaf-1"></div>
    <div class="leaf-decoration leaf-2"></div>
    
    
    <div class="container fade-in">
        <!-- Registration Form -->
        <div class="form-container">
            <div class="header">
                <div class="logo">
                    <i class="fas fa-mortar-pestle"></i>
                </div>
                <h2>Lab Unit Registration</h2>
                <p>Join HerbTRACE as a trusted Ayurvedic herb lab unit. Register to become part of our blockchain-based supply chain network.</p>
            </div>
            
            <form action="processreg" method="post" enctype="multipart/form-data">
                <div class="form-group">
                    <i class="fas fa-user"></i>
                    <input type="text" placeholder="Unit Name / Processor Name" name="name" required>
                </div>
                
                <div class="form-group">
                    <i class="fas fa-envelope"></i>
                    <input type="email" placeholder="Email Address" name="email" required>
                </div>
                
                <div class="form-group">
                    <i class="fas fa-lock"></i>
                    <input type="password" placeholder="Password" name="password" required>
                </div>
                
                <div class="form-group">
                    <i class="fas fa-phone"></i>
                    <input type="text" placeholder="Contact Number" name="contact" required>
                </div>
                
                <div class="form-group">
                    <i class="fas fa-map-marker-alt"></i>
                    <input type="text" placeholder="Processing Unit Location" name="location" required>
                </div>
                
                <div class="form-group">
                    <label class="file-input-wrapper">
                        <input type="file" name="file" required accept=".pdf,.jpg,.jpeg,.png">
                        <div class="file-input-button">
                            <i class="fas fa-cloud-upload-alt"></i>
                            Upload License/Certificate
                        </div>
                    </label>
                    <div class="file-name">No file chosen</div>
                </div>
                
                <button type="submit" class="submit-btn">
                    <i class="fas fa-user-plus"></i> Register Lab Unit
                </button>
            </form>
            
            <div class="switch-form">
                Already have a lab unit account? <a href="#login">Login here</a>
            </div>
        </div>
        
        <!-- Separator -->
        <div class="separator"></div>
        
        <!-- Login Form -->
        <div class="form-container">
            <div class="header">
                <div class="logo">
                    <i class="fas fa-sign-in-alt"></i>
                </div>
                <h2>Lab Unit Login</h2>
                <p>Access your lab dashboard to manage herb batches, update testing status, and maintain blockchain records.</p>
            </div>
            
            <form action="processlog" method="post">
                <div class="form-group">
                    <i class="fas fa-envelope"></i>
                    <input type="email" placeholder="Registered Email Address" name="email" required>
                </div>
                
                <div class="form-group">
                    <i class="fas fa-lock"></i>
                    <input type="password" placeholder="Password" name="password" required>
                </div>
                
                <button type="submit" class="submit-btn">
                    <i class="fas fa-sign-in-alt"></i> Login to Lab Dashboard
                </button>
            </form>
            
            <div class="switch-form">
                New to HerbTRACE? <a href="#register">Register your lab unit</a>
            </div>
            
            <div class="security-note">
                <p>
                    <i class="fas fa-shield-alt"></i>
                    Secured with blockchain encryption & Ayurvedic compliance standards
                </p>
            </div>
            
            <div class="switch-form" style="margin-top: 20px;">
                <a href="index.jsp" style="font-size: 14px; color: var(--secondary-green);">
                    <i class="fas fa-home"></i> Back to HerbTRACE Home
                </a>
            </div>
        </div>
    </div>
    
    <script>
        // File input display
        document.querySelector('input[type="file"]').addEventListener('change', function(e) {
            const fileName = e.target.files[0] ? e.target.files[0].name : 'No file chosen';
            document.querySelector('.file-name').textContent = fileName;
        });
        
        // Form switching for mobile
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function(e) {
                if(this.getAttribute('href') === '#login' || this.getAttribute('href') === '#register') {
                    e.preventDefault();
                    if(window.innerWidth <= 768) {
                        const targetSection = this.getAttribute('href') === '#login' ? 
                            document.querySelector('.container .form-container:last-child') : 
                            document.querySelector('.container .form-container:first-child');
                        targetSection.scrollIntoView({ behavior: 'smooth' });
                    }
                }
            });
        });
        
        // Form input focus effects
        document.querySelectorAll('.form-group input').forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'translateY(-2px)';
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'translateY(0)';
            });
        });
        
        // Add animation to form container
        document.querySelectorAll('.form-container').forEach((container, index) => {
            container.style.animationDelay = `${index * 0.2}s`;
        });
        
        // Handle form submission messages (placeholder for actual implementation)
        document.querySelectorAll('form').forEach(form => {
            form.addEventListener('submit', function(e) {
                // In a real application, you would handle form submission here
                // For now, just show a loading state
                const submitBtn = this.querySelector('.submit-btn');
                const originalText = submitBtn.innerHTML;
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
                submitBtn.disabled = true;
                
                // Re-enable button after 3 seconds (for demo)
                setTimeout(() => {
                    submitBtn.innerHTML = originalText;
                    submitBtn.disabled = false;
                }, 3000);
            });
        });
        
        // Display any messages from server
        window.addEventListener('load', function() {
            const urlParams = new URLSearchParams(window.location.search);
            const message = urlParams.get('message');
            const messageType = urlParams.get('type');
            
            if (message) {
                const messageDiv = document.createElement('div');
                messageDiv.className = `message ${messageType || 'success'}`;
                messageDiv.textContent = decodeURIComponent(message);
                
                // Insert message at the top of the appropriate form container
                const container = document.querySelector('.form-container:first-child');
                container.insertBefore(messageDiv, container.firstChild);
                
                // Remove message after 5 seconds
                setTimeout(() => {
                    messageDiv.style.opacity = '0';
                    messageDiv.style.transform = 'translateY(-10px)';
                    messageDiv.style.transition = 'all 0.3s ease';
                    setTimeout(() => messageDiv.remove(), 300);
                }, 5000);
            }
        });
    </script>
</body>

</html>