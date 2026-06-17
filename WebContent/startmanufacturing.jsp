     <%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Calendar" %>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Manufacturing Details | AyurTraceQR</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
    
    <style>
        /* Add back button styles */
        .back-btn-container {
            position: absolute;
            top: 30px;
            left: 30px;
        }
        
        .back-btn {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 12px 24px;
            background: var(--leaf-light);
            color: var(--herb-dark);
            text-decoration: none;
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            box-shadow: 0 3px 10px rgba(45, 90, 39, 0.1);
        }
        
        .back-btn:hover {
            background: var(--earth-brown);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(139, 115, 85, 0.2);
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
            --error-red: #e74c3c;
            --success-green: #27ae60;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: var(--light-bg);
            color: #333;
            min-height: 100vh;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.05' fill-rule='evenodd'/%3E%3C/svg%3E");
        }

        /* Navigation Bar */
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

        /* Main Container */
        .container {
            max-width: 1400px;
            margin: 120px auto 40px;
            padding: 0 30px;
        }

        /* Page Header */
        .page-header {
            text-align: center;
            margin-bottom: 40px;
            padding: 35px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
            position: relative;
            overflow: hidden;
            border: 2px solid var(--leaf-light);
        }

        .page-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: var(--gradient-bg);
            border-radius: 5px 5px 0 0;
        }

        .page-header h1 {
            font-size: 2.5rem;
            color: var(--primary-green);
            margin-bottom: 10px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .page-header h1 span {
            background: var(--gradient-bg);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .page-header p {
            color: var(--light-green);
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }

        /* Form Container */
        .form-container {
            background: white;
            border-radius: 20px;
            padding: 40px;
            margin-bottom: 40px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            max-width: 800px;
            margin: 0 auto;
        }

        .form-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid var(--leaf-light);
        }

        .form-header h2 {
            color: var(--primary-green);
            font-size: 1.8rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .form-header p {
            color: var(--light-green);
            margin-top: 10px;
        }

        /* Herb Info Card */
        .herb-info-card {
            background: var(--leaf-light);
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
            border-left: 5px solid var(--earth-brown);
        }

        .herb-info-card h3 {
            color: var(--primary-green);
            margin-bottom: 15px;
            font-size: 1.3rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .herb-details-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
        }

        .detail-item {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .detail-label {
            font-size: 0.9rem;
            color: var(--light-green);
            font-weight: 500;
        }

        .detail-value {
            font-size: 1.1rem;
            color: var(--herb-dark);
            font-weight: 600;
        }

        /* Form Styles */
        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            display: block;
            margin-bottom: 10px;
            color: var(--herb-dark);
            font-weight: 600;
            font-size: 1rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-label .required {
            color: var(--error-red);
        }

        .form-input {
            width: 100%;
            padding: 16px 20px;
            border: 2px solid var(--leaf-light);
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: var(--light-bg);
            color: var(--herb-dark);
        }

        .form-input:focus {
            outline: none;
            border-color: var(--earth-brown);
            box-shadow: 0 0 0 3px rgba(139, 115, 85, 0.1);
        }

        .form-input.disabled {
            background: #f5f5f5;
            color: #666;
            cursor: not-allowed;
        }

        .date-group {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .date-info {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--light-green);
            font-size: 0.9rem;
            margin-top: 8px;
        }

        .date-info i {
            color: var(--accent-gold);
        }

        .expiry-note {
            background: rgba(39, 174, 96, 0.1);
            border: 1px solid rgba(39, 174, 96, 0.2);
            border-radius: 10px;
            padding: 15px;
            margin-top: 10px;
            font-size: 0.9rem;
            color: var(--success-green);
        }

        .expiry-note i {
            margin-right: 8px;
        }

        /* Button Styles */
        .form-actions {
            display: flex;
            gap: 20px;
            justify-content: center;
            margin-top: 40px;
            padding-top: 30px;
            border-top: 2px solid var(--leaf-light);
        }

        .primary-btn {
            padding: 16px 35px;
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
            padding: 16px 35px;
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

        .primary-btn:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none !important;
            box-shadow: none !important;
        }

        /* Form Validation */
        .error-message {
            color: var(--error-red);
            font-size: 0.9rem;
            margin-top: 5px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .success-message {
            color: var(--success-green);
            font-size: 0.9rem;
            margin-top: 5px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        /* Footer */
        .footer {
            background: var(--herb-dark);
            color: white;
            padding: 2.5rem;
            text-align: center;
            position: relative;
            overflow: hidden;
            border-top: 3px solid var(--leaf-light);
            margin-top: 40px;
            border-radius: 20px 20px 0 0;
        }

        .footer::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: var(--gradient-bg);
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

        /* Responsive Design */
        @media (max-width: 768px) {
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

            .container {
                margin-top: 100px;
                padding: 0 20px;
            }

            .page-header h1 {
                font-size: 2rem;
            }

            .form-container {
                padding: 25px;
            }

            .date-group {
                grid-template-columns: 1fr;
                gap: 15px;
            }

            .form-actions {
                flex-direction: column;
            }

            .primary-btn, .secondary-btn {
                width: 100%;
                justify-content: center;
            }
            
            /* Back button responsive */
            .back-btn-container {
                position: static;
                margin-bottom: 20px;
                display: flex;
                justify-content: flex-start;
            }
            
            .page-header {
                padding: 25px 20px;
            }
        }

        @media (max-width: 480px) {
            .container {
                padding: 10px;
            }
            
            .page-header {
                padding: 20px;
            }
            
            .herb-details-grid {
                grid-template-columns: 1fr;
            }
            
            .form-container {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
   
    <div class="container fade-in">
        <!-- Page Header -->
        <div class="page-header">
            <!-- Back Button -->
            <div class="back-btn-container">
                <a href="manufacturerformulation.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i>
                    Back to Requests
                </a>
            </div>
            
            <div style="margin-top: 20px;">
                <h1><i class="fas fa-cogs"></i> Manufacturing <span>Details</span></h1>
                <p>Enter final product details before forwarding to retail</p>
            </div>
        </div>

        <!-- Get parameters from request -->
        <%
            String herbId = request.getParameter("herbId");
            String batchId = request.getParameter("batchId");
            String herbName = request.getParameter("herbName");
            
            // Get current date for manufacturing date
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Calendar cal = Calendar.getInstance();
            String manufacturingDate = sdf.format(cal.getTime());
            
            // Calculate expiry date (24 months from now)
            cal.add(Calendar.MONTH, 24);
            String defaultExpiryDate = sdf.format(cal.getTime());
        %>

        <!-- Form Container -->
        <div class="form-container">
            <div class="form-header">
                <h2><i class="fas fa-pencil-alt"></i> Final Product Information</h2>
                <p>Complete the manufacturing details for retail distribution</p>
            </div>

            <!-- Herb Information Card -->
            <div class="herb-info-card">
                <h3><i class="fas fa-seedling"></i> Raw Herb Details</h3>
                <div class="herb-details-grid">
                    <div class="detail-item">
                        <span class="detail-label">Herb ID:</span>
                        <span class="detail-value"><%= herbId %></span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Herb Name:</span>
                        <span class="detail-value"><%= herbName != null ? java.net.URLDecoder.decode(herbName, "UTF-8") : "" %></span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Batch ID:</span>
                        <span class="detail-value"><%= batchId %></span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Manufacturer:</span>
                        <%
                            HttpSession sessionObj = request.getSession();
                            String manufacturerName = (String) sessionObj.getAttribute("name");
                            String manufacturerEmail = (String) sessionObj.getAttribute("email");
                        %>
                        <span class="detail-value"><%= manufacturerName %></span>
                    </div>
                </div>
            </div>

            <!-- Manufacturing Form -->
            <form id="manufacturingForm" action="retailing" method="post">
                
                <input type="hidden" name="herbId" value="<%= herbId %>">
                <input type="hidden" name="batchId" value="<%= batchId %>">
                <input type="hidden" name="herbName" value="<%= herbName %>">
               
                
                <!-- Field 1: Final Product Name -->
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-tag"></i> Final Product Name
                        <span class="required">*</span>
                    </label>
                    <input type="text" 
                           name="finalProductName" 
                           class="form-input" 
                           placeholder="Enter the final product name (e.g., 'Ayurvedic Ashwagandha Capsules')"
                           required
                           maxlength="100"
                           oninput="validateProductName(this)">
                    <div id="productNameError" class="error-message" style="display: none;">
                        <i class="fas fa-exclamation-circle"></i> Product name is required
                    </div>
                    <div id="productNameSuccess" class="success-message" style="display: none;">
                        <i class="fas fa-check-circle"></i> Valid product name
                    </div>
                </div>

                <!-- Field 2: Manufacturing Date (Read-only) -->
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-calendar-check"></i> Manufacturing Date
                    </label>
                    <input type="date" 
                           name="manufacturingDate" 
                           class="form-input disabled"
                           value="<%= manufacturingDate %>"
                           readonly
                           required>
                    <div class="date-info">
                        <i class="fas fa-info-circle"></i> Auto-filled with today's date
                    </div>
                </div>

                <!-- Field 3: Expiry Date -->
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-calendar-times"></i> Expiry Date
                        <span class="required">*</span>
                    </label>
                    <input type="date" 
                           name="expiryDate" 
                           id="expiryDate"
                           class="form-input" 
                           value="<%= defaultExpiryDate %>"
                           required
                           min="<%= manufacturingDate %>"
                           onchange="validateExpiryDate(this)">
                    <div class="date-info">
                        <i class="fas fa-clock"></i> Default set to 24 months from manufacturing date
                    </div>
                    <div id="expiryDateError" class="error-message" style="display: none;">
                        <i class="fas fa-exclamation-circle"></i> Expiry date must be at least 24 months after manufacturing
                    </div>
                    <div id="expiryDateSuccess" class="success-message" style="display: none;">
                        <i class="fas fa-check-circle"></i> Valid expiry date (≥24 months)
                    </div>
                    <div class="expiry-note">
                        <i class="fas fa-shield-alt"></i> For Ayurvedic products, standard shelf life is 24-36 months
                    </div>
                </div>

                <!-- Form Actions -->
                <div class="form-actions">
                    <button type="button" class="secondary-btn" onclick="window.history.back()">
                        <i class="fas fa-arrow-left"></i> Cancel
                    </button>
                    <button type="submit" class="primary-btn" id="submitBtn">
                        <i class="fas fa-paper-plane"></i> Forward to Retail
                    </button>
                </div>
            </form>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer fade-in">
        <div class="footer-content">
            <p><span class="footer-brand">AyurTraceQR</span> | Manufacturing Module</p>
            <p>GMP Certified Ayurvedic Manufacturing Platform</p>
        </div>
    </footer>

    <script>
        // Mobile menu functionality
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const navLinks = document.getElementById('navLinks');

        mobileMenuBtn.addEventListener('click', () => {
            navLinks.classList.toggle('active');
            mobileMenuBtn.innerHTML = navLinks.classList.contains('active') 
                ? '<i class="ri-close-line"></i>' 
                : '<i class="ri-menu-line"></i>';
        });

        // Close mobile menu when clicking outside
        document.addEventListener('click', (event) => {
            if (!event.target.closest('.navbar') && navLinks.classList.contains('active')) {
                navLinks.classList.remove('active');
                mobileMenuBtn.innerHTML = '<i class="ri-menu-line"></i>';
            }
        });

        // Form validation functions
        function validateProductName(input) {
            const errorElement = document.getElementById('productNameError');
            const successElement = document.getElementById('productNameSuccess');
            
            if (input.value.trim() === '') {
                errorElement.style.display = 'flex';
                successElement.style.display = 'none';
                input.style.borderColor = 'var(--error-red)';
                return false;
            } else if (input.value.trim().length < 3) {
                errorElement.innerHTML = '<i class="fas fa-exclamation-circle"></i> Product name must be at least 3 characters';
                errorElement.style.display = 'flex';
                successElement.style.display = 'none';
                input.style.borderColor = 'var(--error-red)';
                return false;
            } else {
                errorElement.style.display = 'none';
                successElement.style.display = 'flex';
                input.style.borderColor = 'var(--earth-brown)';
                return true;
            }
        }

        function validateExpiryDate(input) {
            const manufacturingDate = new Date('<%= manufacturingDate %>');
            const expiryDate = new Date(input.value);
            const errorElement = document.getElementById('expiryDateError');
            const successElement = document.getElementById('expiryDateSuccess');
            
            // Calculate difference in months
            const monthsDifference = (expiryDate.getFullYear() - manufacturingDate.getFullYear()) * 12 + 
                                    (expiryDate.getMonth() - manufacturingDate.getMonth());
            
            if (expiryDate <= manufacturingDate) {
                errorElement.innerHTML = '<i class="fas fa-exclamation-circle"></i> Expiry date must be after manufacturing date';
                errorElement.style.display = 'flex';
                successElement.style.display = 'none';
                input.style.borderColor = 'var(--error-red)';
                return false;
            } else if (monthsDifference < 24) {
                errorElement.innerHTML = '<i class="fas fa-exclamation-circle"></i> Expiry date must be at least 24 months after manufacturing';
                errorElement.style.display = 'flex';
                successElement.style.display = 'none';
                input.style.borderColor = 'var(--error-red)';
                return false;
            } else {
                errorElement.style.display = 'none';
                successElement.style.display = 'flex';
                input.style.borderColor = 'var(--earth-brown)';
                return true;
            }
        }

        // Form submission validation
        document.getElementById('manufacturingForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const productNameInput = document.querySelector('input[name="finalProductName"]');
            const expiryDateInput = document.getElementById('expiryDate');
            
            const isProductNameValid = validateProductName(productNameInput);
            const isExpiryDateValid = validateExpiryDate(expiryDateInput);
            
            if (isProductNameValid && isExpiryDateValid) {
                // Disable submit button to prevent double submission
                const submitBtn = document.getElementById('submitBtn');
                submitBtn.disabled = true;
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
                
                // Submit the form
                this.submit();
            } else {
                // Scroll to first error
                if (!isProductNameValid) {
                    productNameInput.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    productNameInput.focus();
                } else if (!isExpiryDateValid) {
                    expiryDateInput.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    expiryDateInput.focus();
                }
            }
        });

        // Auto-calculate expiry date when manufacturing date changes (if enabled in future)
        function calculateExpiryDate() {
            const manufacturingDate = new Date('<%= manufacturingDate %>');
            const expiryDateInput = document.getElementById('expiryDate');
            
            // Add 24 months
            const expiryDate = new Date(manufacturingDate);
            expiryDate.setMonth(expiryDate.getMonth() + 24);
            
            // Format as YYYY-MM-DD
            const formattedDate = expiryDate.toISOString().split('T')[0];
            expiryDateInput.value = formattedDate;
            
            // Re-validate
            validateExpiryDate(expiryDateInput);
        }

        // Initialize validation on page load
        document.addEventListener('DOMContentLoaded', function() {
            // Trigger validation for existing values
            const productNameInput = document.querySelector('input[name="finalProductName"]');
            const expiryDateInput = document.getElementById('expiryDate');
            
            if (productNameInput.value.trim() !== '') {
                validateProductName(productNameInput);
            }
            validateExpiryDate(expiryDateInput);
            
            // Add input event listeners
            productNameInput.addEventListener('blur', function() {
                validateProductName(this);
            });
            
            expiryDateInput.addEventListener('change', function() {
                validateExpiryDate(this);
            });
            
            // Add keyboard shortcuts
            document.addEventListener('keydown', function(e) {
                if (e.key === 'Escape') {
                    window.history.back();
                }
            });
        });
    </script>
</body>
</html>