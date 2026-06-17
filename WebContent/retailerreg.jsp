<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Manufacturer - AyurTraceQR</title>
<link href="https://fonts.googleapis.com/css?family=Poppins:100,200,300,400,500,600,700,800,900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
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
}

body {
    font-family: 'Poppins', sans-serif;
    background-color: #f9fdf8;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.05' fill-rule='evenodd'/%3E%3C/svg%3E");
}

h1 {
    font-weight: 700;
    font-size: 2.5em;
    text-align: center;
    color: var(--primary-green);
    margin-bottom: 1rem;
}

#container {
    width: 95%;
    max-width: 900px;
    height: 600px;
    position: relative;
    border-radius: 20px;
    box-shadow: 0 14px 28px rgba(45, 90, 39, 0.1), 0 10px 10px rgba(45, 90, 39, 0.05);
    transform-style: preserve-3d;
    overflow: hidden;
    background: white;
}

#container > div {
    position: absolute;
    width: 50%;
    min-width: 350px;
    height: 100%;
    top: 0;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
}

.content {
    width: 100%;
    padding: 2em 4em;
    text-align: center;
}

.content p {
    font-size: 1.1em;
    color: #666;
    line-height: 1.6;
}

/* Login Section */
.login {
    left: 0;
    background: #fafafa;
    border-radius: 20px 0 0 20px;
    z-index: 2;
}

.login button {
    border-radius: 30px;
    width: 100%;
    background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
    border: none;
    color: white;
    font-size: 1.1em;
    font-weight: 600;
    padding: 12px;
    margin-top: 1em;
    cursor: pointer;
    transition: all 0.3s ease;
}

.login button:hover {
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(45, 90, 39, 0.2);
}

/* Register Section */
.register {
    right: 0;
    z-index: 1;
    border-radius: 0 20px 20px 0;
    background: #fafafa;
}

.register button {
    border-radius: 30px;
    width: 100%;
    background: linear-gradient(135deg, var(--earth-brown), #a89272);
    border: none;
    color: white;
    font-size: 1.1em;
    font-weight: 600;
    padding: 12px;
    margin-top: 1em;
    cursor: pointer;
    transition: all 0.3s ease;
}

.register button:hover {
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(139, 115, 85, 0.2);
}

/* Page Sections (Side panels) */
.page {
    right: 0;
    color: white;
    border-radius: 0 20px 20px 0;
    transform-origin: left center;
    transition: transform 0.6s ease-in-out;
    z-index: 3;
}

.page button {
    border: 2px solid white;
    background: transparent;
    color: white;
    border-radius: 30px;
    padding: 12px 30px;
    font-size: 1.1em;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    margin-top: 2em;
}

.page button:hover {
    background: rgba(255, 255, 255, 0.1);
    transform: translateY(-2px);
}

.page p {
    margin: 2em auto;
    color: rgba(255, 255, 255, 0.9);
}

.front {
    background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
    z-index: 3;
}

.back {
    background: linear-gradient(135deg, var(--earth-brown), #a89272);
    z-index: 2;
}

.back .content {
    transform: rotateY(180deg);
}

/* Form Styles */
form input, form select {
    background: white;
    border: 2px solid #e8f5e9;
    padding: 12px 15px;
    margin: 8px 0;
    width: 100%;
    font-size: 1em;
    font-family: 'Poppins', sans-serif;
    border-radius: 8px;
    transition: all 0.3s ease;
}

form input:focus, form select:focus {
    outline: none;
    border-color: var(--light-green);
    box-shadow: 0 0 0 3px rgba(138, 155, 105, 0.2);
}

/* Labels and Text */
span {
    color: #555;
    font-size: 0.95em;
    display: inline-block;
    margin: 10px 0;
    font-weight: 400;
}

span.remember {
    float: left;
    cursor: pointer;
}

span.remember::before {
    content: "";
    display: inline-block;
    width: 1em;
    height: 1em;
    border: 2px solid var(--light-green);
    border-radius: 3px;
    vertical-align: top;
    margin-right: 8px;
    transition: all 0.3s ease;
}

span.forget {
    float: right;
    color: var(--secondary-green);
    cursor: pointer;
    transition: color 0.3s ease;
}

span.forget:hover {
    color: var(--primary-green);
    text-decoration: underline;
}

span.clearfix {
    clear: both;
    display: table;
}

span.loginwith {
    display: block;
    width: 100%;
    margin-top: 1.5em;
    white-space: nowrap;
    overflow: hidden;
    display: flex;
    justify-content: center;
    align-items: center;
    color: #888;
}

span.loginwith::before {
    content: "";
    display: inline-block;
    width: 42%;
    height: 1px;
    background: #ddd;
    vertical-align: middle;
    margin-right: 5%;
}

span.loginwith::after {
    content: "";
    display: inline-block;
    width: 45%;
    height: 1px;
    background: #ddd;
    vertical-align: middle;
    margin-left: 5%;
}

/* Social Icons */
.social-icons {
    display: flex;
    justify-content: center;
    gap: 15px;
    margin: 20px 0;
}

.social-icons a {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: var(--leaf-light);
    color: var(--primary-green);
    transition: all 0.3s ease;
}

.social-icons a:hover {
    background: var(--primary-green);
    color: white;
    transform: translateY(-3px);
}

/* Active States */
.active .front {
    animation: rot-front 0.6s ease-in-out normal forwards;
}

.active .back {
    animation: rot-back 0.6s ease-in-out normal forwards;
}

.close .front {
    animation: close-rot-front 0.6s ease-in-out normal forwards;
}

.close .back {
    animation: close-rot-back 0.6s ease-in-out normal forwards;
}

@keyframes rot-front {
    from {
        transform: translateZ(2px) rotateY(0deg);
    }
    to {
        transform: translateZ(1px) rotateY(-180deg);
    }
}

@keyframes close-rot-front {
    from {
        transform: translateZ(1px) rotateY(-180deg);
    }
    to {
        transform: translateZ(2px) rotateY(0deg);
    }
}

@keyframes rot-back {
    from {
        transform: translateZ(1px) rotateY(0deg);
    }
    to {
        transform: translateZ(2px) rotateY(-180deg);
    }
}

@keyframes close-rot-back {
    from {
        transform: translateZ(2px) rotateY(-180deg);
    }
    to {
        transform: translateZ(1px) rotateY(0deg);
    }
}

.active .register .content {
    animation: show 0.7s ease-in-out normal forwards;
}

.close .register .content {
    animation: hide 0.7s ease-in-out normal forwards;
}

.active .login .content {
    animation: hide 0.7s ease-in-out normal forwards;
}

.close .login .content {
    animation: show 0.7s ease-in-out normal forwards;
}

@keyframes show {
    from {
        opacity: 0;
        transform: scale(0.8);
    }
    to {
        opacity: 0.99;
        transform: scale(0.99);
    }
}

@keyframes hide {
    from {
        opacity: 0.99;
        transform: scale(0.99);
    }
    to {
        opacity: 0;
        transform: scale(0.8);
    }
}

/* Manufacturer-specific styling */
.manufacturer-icon {
    font-size: 48px;
    color: white;
    margin-bottom: 20px;
}

.manufacturer-badge {
    background: rgba(255, 255, 255, 0.2);
    color: white;
    padding: 5px 15px;
    border-radius: 20px;
    font-size: 0.9em;
    display: inline-block;
    margin-bottom: 20px;
}

/* Responsive Design */
@media (max-width: 768px) {
    #container {
        height: auto;
        max-width: 400px;
    }
    
    #container > div {
        position: relative;
        width: 100%;
        min-width: auto;
        height: auto;
    }
    
    .login, .register {
        border-radius: 20px;
    }
    
    .content {
        padding: 2em;
    }
    
    h1 {
        font-size: 2em;
    }
}

/* Header back button */
.header-back {
    position: absolute;
    top: 20px;
    left: 20px;
    z-index: 10;
}

.header-back a {
    color: var(--primary-green);
    text-decoration: none;
    font-weight: 500;
    display: flex;
    align-items: center;
    gap: 8px;
    transition: color 0.3s ease;
}

.header-back a:hover {
    color: var(--secondary-green);
}

/* Form labels */
.form-group {
    text-align: left;
    margin-bottom: 15px;
}

.form-group label {
    display: block;
    margin-bottom: 5px;
    color: #555;
    font-size: 0.9em;
    font-weight: 500;
}
</style>
</head>
<body>

<!-- Back to Home Button -->
<div class="header-back">
    <a href="index.jsp">
        <i class="fas fa-arrow-left"></i> Back to Home
    </a>
</div>

<div id="container">
    <!-- Login Section -->
    <div class="login">
        <div class="content">
            <div class="manufacturer-icon">
                <i class="fas fa-industry"></i>
            </div>
            <h1>Manufacturer Login</h1>
            <p class="manufacturer-badge">Formulation & Packaging Module</p>
            
            <form action="manufacturerlog" method="post">
                <div class="form-group">
                    <label for="login-email">Email Address</label>
                    <input type="email" id="login-email" placeholder="Enter your email" name="email" required>
                </div>
                
                <div class="form-group">
                    <label for="login-password">Password</label>
                    <input type="password" id="login-password" placeholder="Enter your password" name="pass" required>
                </div>
                
                <span class="remember">Remember me</span>
                <span class="forget">Forgot password?</span>
                <span class="clearfix"></span>
                
                <button type="submit" id="login-btn">
                    <i class="fas fa-sign-in-alt"></i> Login to Manufacturer Portal
                </button>
            </form>
            
            <span class="loginwith">Or connect with</span>
            
            <div class="social-icons">
                <a href="#" title="Facebook"><i class="fab fa-facebook-f"></i></a>
                <a href="#" title="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                <a href="#" title="Google"><i class="fab fa-google"></i></a>
                <a href="#" title="Twitter"><i class="fab fa-twitter"></i></a>
            </div>
        </div>
    </div>
    
    <!-- Welcome Panel (Front) -->
    <div class="page front">
        <div class="content">
            <div class="manufacturer-icon">
                <i class="fas fa-user-plus"></i>
            </div>
            <h1>New Manufacturer?</h1>
            <p>Register your manufacturing unit to join our blockchain-based Ayurvedic supply chain network. Track formulations and generate QR codes for products.</p>
            <button type="button" id="register-panel-btn">
                Register Now <i class="fas fa-arrow-right-circle"></i>
            </button>
        </div>
    </div>
    
    <!-- Welcome Back Panel (Back) -->
    <div class="page back">
        <div class="content">
            <div class="manufacturer-icon">
                <i class="fas fa-sign-in-alt"></i>
            </div>
            <h1>Welcome Back!</h1>
            <p>Login to access the manufacturer dashboard, manage formulations, track batches, and generate product QR codes.</p>
            <button type="button" id="login-panel-btn">
                <i class="fas fa-arrow-left-circle"></i> Login to Account
            </button>
        </div>
    </div>
    
    <!-- Register Section -->
    <div class="register">
        <div class="content">
            <div class="manufacturer-icon" style="color: var(--earth-brown);">
                <i class="fas fa-industry"></i>
            </div>
            <h1>Manufacturer Registration</h1>
            <p class="manufacturer-badge" style="background: rgba(139, 115, 85, 0.2); color: var(--earth-brown);">Join the Supply Chain</p>
            
            <form action="manufacturerreg" method="post" enctype="multipart/form-data">
                <div class="form-group">
                    <label for="reg-name">Manufacturer Name</label>
                    <input type="text" id="reg-name" placeholder="Enter manufacturer name" name="name" required>
                </div>
                
                <div class="form-group">
                    <label for="reg-email">Email Address</label>
                    <input type="email" id="reg-email" placeholder="Enter email address" name="email" required>
                </div>
                
                <div class="form-group">
                    <label for="reg-password">Password</label>
                    <input type="password" id="reg-password" placeholder="Create a password" name="password" required>
                </div>
                
                <div class="form-group">
                    <label for="reg-contact">Contact Number</label>
                    <input type="text" id="reg-contact" placeholder="Enter contact number" name="contact" required>
                </div>
                
                <div class="form-group">
                    <label for="reg-address">Manufacturing Unit Address</label>
                    <input type="text" id="reg-address" placeholder="Enter full address" name="address" required>
                </div>
                
                <div class="form-group">
                    <label for="reg-license">Manufacturing License Number</label>
                    <input type="text" id="reg-license" placeholder="Enter license number" name="license" required>
                </div>
                
                <div class="form-group">
                    <label for="reg-certification">Ayurvedic Certification</label>
                    <select id="reg-certification" name="certification" required>
                        <option value="">Select certification</option>
                        <option value="GMP">Good Manufacturing Practice (GMP)</option>
                        <option value="ISO">ISO Certification</option>
                        <option value="AYUSH">AYUSH Certified</option>
                        <option value="other">Other</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="reg-file">Upload Documents (License/Certificate)</label>
                    <input type="file" id="reg-file" name="file" accept=".pdf,.jpg,.png" required>
                </div>
                
                <span class="remember">
                    <input type="checkbox" id="terms" name="terms" required style="display: inline-block; width: auto; margin-right: 8px;">
                    <label for="terms" style="display: inline; cursor: pointer;">I accept terms & conditions</label>
                </span>
                
                <span class="clearfix"></span>
                
                <button type="submit" id="register-btn">
                    <i class="fas fa-user-plus"></i> Register Manufacturer
                </button>
            </form>
        </div>
    </div>
</div>

<script>
    const registerPanelBtn = document.getElementById('register-panel-btn');
    const loginPanelBtn = document.getElementById('login-panel-btn');
    const container = document.getElementById('container');

    // Switch to registration form
    registerPanelBtn.addEventListener('click', () => {
        container.classList.add('active');
        container.classList.remove('close');
    });

    // Switch to login form
    loginPanelBtn.addEventListener('click', () => {
        container.classList.add('close');
        container.classList.remove('active');
    });

    // Initialize with login form visible
    container.classList.add('close');

    // Form validation
    const loginForm = document.querySelector('.login form');
    const registerForm = document.querySelector('.register form');

    loginForm.addEventListener('submit', function(e) {
        const email = document.getElementById('login-email').value;
        const password = document.getElementById('login-password').value;
        
        if (!email || !password) {
            e.preventDefault();
            alert('Please fill in all required fields.');
            return false;
        }
        
        if (!validateEmail(email)) {
            e.preventDefault();
            alert('Please enter a valid email address.');
            return false;
        }
    });

    registerForm.addEventListener('submit', function(e) {
        const name = document.getElementById('reg-name').value;
        const email = document.getElementById('reg-email').value;
        const password = document.getElementById('reg-password').value;
        const contact = document.getElementById('reg-contact').value;
        const address = document.getElementById('reg-address').value;
        const license = document.getElementById('reg-license').value;
        const certification = document.getElementById('reg-certification').value;
        const file = document.getElementById('reg-file').value;
        const terms = document.getElementById('terms').checked;
        
        if (!name || !email || !password || !contact || !address || !license || !certification || !file) {
            e.preventDefault();
            alert('Please fill in all required fields.');
            return false;
        }
        
        if (!validateEmail(email)) {
            e.preventDefault();
            alert('Please enter a valid email address.');
            return false;
        }
        
        if (!terms) {
            e.preventDefault();
            alert('You must accept the terms and conditions.');
            return false;
        }
        
        if (password.length < 6) {
            e.preventDefault();
            alert('Password must be at least 6 characters long.');
            return false;
        }
    });

    function validateEmail(email) {
        const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return re.test(email);
    }

    // Add animation on load
    document.addEventListener('DOMContentLoaded', function() {
        container.style.opacity = '0';
        container.style.transform = 'translateY(20px)';
        container.style.transition = 'opacity 0.5s, transform 0.5s';
        
        setTimeout(() => {
            container.style.opacity = '1';
            container.style.transform = 'translateY(0)';
        }, 100);
    });
</script>

</body>
</html>