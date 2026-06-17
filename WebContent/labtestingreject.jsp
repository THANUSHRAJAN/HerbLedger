<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String msg = request.getParameter("msg");
    if (msg == null || msg.trim().isEmpty()) {
        msg = "Lab Test Rejected";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Test Rejected | HerbTRACE</title>
    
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
            --error-red: #e74c3c;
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
            align-items: center;
            justify-content: center;
            padding: 20px;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
        }

        /* Main Container */
        .rejection-container {
            background: white;
            border-radius: 25px;
            padding: 50px;
            width: 100%;
            max-width: 700px;
            box-shadow: 0 20px 60px rgba(231, 76, 60, 0.15);
            border: 2px solid var(--leaf-light);
            position: relative;
            overflow: hidden;
            animation: slideUp 0.6s ease-out;
            text-align: center;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Decorative Border */
        .rejection-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 6px;
            background: linear-gradient(to right, var(--error-red), #c0392b);
            border-radius: 6px 6px 0 0;
        }

        /* Icon Container */
        .icon-container {
            width: 120px;
            height: 120px;
            background: linear-gradient(135deg, rgba(231, 76, 60, 0.1), rgba(192, 57, 43, 0.1));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            position: relative;
            border: 3px solid var(--error-red);
            box-shadow: 0 10px 30px rgba(231, 76, 60, 0.2);
        }

        .icon-container::after {
            content: '';
            position: absolute;
            width: 140px;
            height: 140px;
            border-radius: 50%;
            border: 2px dashed rgba(231, 76, 60, 0.3);
            animation: rotate 20s linear infinite;
        }

        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }

        .rejection-icon {
            font-size: 60px;
            color: var(--error-red);
            animation: pulse 2s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }

        /* Title */
        .title {
            font-size: 2.5rem;
            color: var(--error-red);
            margin-bottom: 15px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .title i {
            font-size: 2.2rem;
        }

        .subtitle {
            font-size: 1.1rem;
            color: var(--light-green);
            margin-bottom: 40px;
            max-width: 500px;
            margin-left: auto;
            margin-right: auto;
        }

        /* Message Box */
        .message-box {
            background: linear-gradient(135deg, rgba(231, 76, 60, 0.05), rgba(192, 57, 43, 0.05));
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 40px;
            border-left: 5px solid var(--error-red);
            position: relative;
            text-align: left;
            animation: fadeIn 0.8s ease-out 0.3s both;
        }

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

        .message-box::before {
            content: '"';
            position: absolute;
            top: -20px;
            left: 25px;
            font-size: 100px;
            color: rgba(231, 76, 60, 0.1);
            font-family: Georgia, serif;
        }

        .message-label {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 1.1rem;
            color: var(--primary-green);
            margin-bottom: 15px;
            font-weight: 600;
        }

        .message-label i {
            color: var(--error-red);
        }

        .message-content {
            font-size: 1.2rem;
            color: var(--dark-green);
            line-height: 1.6;
            padding: 15px 0;
            word-wrap: break-word;
            font-weight: 500;
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
            margin-top: 30px;
        }

        .btn {
            padding: 16px 35px;
            border-radius: 15px;
            font-size: 1rem;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 12px;
            transition: all 0.3s ease;
            cursor: pointer;
            border: 2px solid transparent;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
        }

        .btn-back {
            background: linear-gradient(135deg, var(--lab-blue), var(--secondary-green));
            color: white;
        }

        .btn-back:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(52, 152, 219, 0.3);
            background: linear-gradient(135deg, var(--secondary-green), var(--lab-blue));
        }

        .btn-home {
            background: white;
            color: var(--primary-green);
            border: 2px solid var(--leaf-light);
        }

        .btn-home:hover {
            background: var(--leaf-light);
            transform: translateY(-3px);
            border-color: var(--secondary-green);
        }

        /* Status Details */
        .status-details {
            background: var(--leaf-light);
            border-radius: 15px;
            padding: 25px;
            margin-top: 40px;
            border: 2px solid rgba(231, 76, 60, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
            animation: fadeIn 0.8s ease-out 0.5s both;
        }

        .status-item {
            display: flex;
            align-items: center;
            gap: 10px;
            color: var(--primary-green);
            font-weight: 500;
        }

        .status-item i {
            color: var(--error-red);
            font-size: 1.2rem;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .rejection-container {
                padding: 30px;
                max-width: 90%;
            }
            
            .title {
                font-size: 2rem;
                flex-direction: column;
                gap: 10px;
            }
            
            .icon-container {
                width: 100px;
                height: 100px;
            }
            
            .rejection-icon {
                font-size: 50px;
            }
            
            .message-box {
                padding: 20px;
            }
            
            .action-buttons {
                flex-direction: column;
                align-items: stretch;
            }
            
            .btn {
                justify-content: center;
            }
        }

        @media (max-width: 480px) {
            .rejection-container {
                padding: 25px;
            }
            
            .title {
                font-size: 1.8rem;
            }
            
            .subtitle {
                font-size: 1rem;
            }
            
            .message-content {
                font-size: 1.1rem;
            }
            
            .btn {
                padding: 14px 25px;
            }
        }
    </style>
</head>
<body>

    <div class="rejection-container">
        <!-- Icon -->
        <div class="icon-container">
            <i class="fas fa-times-circle rejection-icon"></i>
        </div>

        <!-- Title -->
        <h1 class="title">
            <i class="fas fa-vial-slash"></i>
            Lab Test Rejected
        </h1>
        <p class="subtitle">
            The laboratory testing process has been terminated due to quality concerns
        </p>

        <!-- Message Box -->
        <div class="message-box">
            <div class="message-label">
                <i class="fas fa-exclamation-triangle"></i>
                Rejection Reason:
            </div>
            <div class="message-content">
                <%= msg %>
            </div>
        </div>

        <!-- Status Details -->
        <div class="status-details">
            <div class="status-item">
                <i class="fas fa-calendar-times"></i>
                <span>Rejected on: <%= new java.text.SimpleDateFormat("dd MMM yyyy").format(new java.util.Date()) %></span>
            </div>
            <div class="status-item">
                <i class="fas fa-clock"></i>
                <span>Time: <%= new java.text.SimpleDateFormat("hh:mm a").format(new java.util.Date()) %></span>
            </div>
            <div class="status-item">
                <i class="fas fa-user-md"></i>
                <span>Status: Quality Failure</span>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="action-buttons">
            <a href="labrequest.jsp" class="btn btn-back">
                <i class="fas fa-arrow-left"></i>
                Back to Lab Testing
            </a>
            <a href="labhome.jsp" class="btn btn-home">
                <i class="fas fa-home"></i>
                Go to Lab Dashboard
            </a>
        </div>
    </div>

    <script>
       
        document.addEventListener('DOMContentLoaded', function() {
            const buttons = document.querySelectorAll('.btn');
            
            buttons.forEach(button => {
                button.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-3px) scale(1.02)';
                });
                
                button.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0) scale(1)';
                });
            });
            
          
            buttons.forEach(button => {
                button.addEventListener('click', function(e) {
                    const x = e.clientX - e.target.getBoundingClientRect().left;
                    const y = e.clientY - e.target.getBoundingClientRect().top;
                    
                    const ripple = document.createElement('span');
                    ripple.style.position = 'absolute';
                    ripple.style.background = 'rgba(255, 255, 255, 0.5)';
                    ripple.style.borderRadius = '50%';
                    ripple.style.transform = 'scale(0)';
                    ripple.style.animation = 'ripple 0.6s linear';
                    ripple.style.left = x + 'px';
                    ripple.style.top = y + 'px';
                    
                    this.appendChild(ripple);
                    
                    setTimeout(() => {
                        ripple.remove();
                    }, 600);
                });
            });
            
            
            const style = document.createElement('style');
            style.textContent = `
                @keyframes ripple {
                    to {
                        transform: scale(4);
                        opacity: 0;
                    }
                }
            `;
            document.head.appendChild(style);
        });
    </script>
</body>
</html>