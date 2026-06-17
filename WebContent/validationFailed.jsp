<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Validation Failed | FarmConnect</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        :root {
            --primary-green: #2E7D32;
            --secondary-green: #4CAF50;
            --light-green: #8BC34A;
            --dark-green: #1B5E20;
            --error-red: #f44336;
            --error-light: #ffebee;
            --error-dark: #d32f2f;
            --white: #FFFFFF;
            --light-gray: #F5F5F5;
            --dark-text: #333333;
        }

        body {
            background-color: var(--light-gray);
            color: var(--dark-text);
            line-height: 1.6;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
            overflow: hidden;
        }

        /* Background elements with error theme */
        .background-elements {
            position: fixed;
            width: 100%;
            height: 100%;
            z-index: -1;
            overflow: hidden;
        }

        .error-sun {
            position: absolute;
            top: 10%;
            right: 10%;
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #ff6b6b, #ff5252);
            border-radius: 50%;
            box-shadow: 0 0 60px rgba(255, 107, 107, 0.8);
            animation: sunGlow 3s infinite alternate;
        }

        .cloud {
            position: absolute;
            background: rgba(255, 255, 255, 0.9);
            border-radius: 50%;
            opacity: 0.8;
        }

        .cloud-1 {
            width: 120px;
            height: 60px;
            top: 15%;
            left: 5%;
            animation: cloudMove 25s infinite linear;
        }

        .cloud-2 {
            width: 180px;
            height: 80px;
            top: 8%;
            right: 15%;
            animation: cloudMove 35s infinite linear reverse;
        }

        .cloud-3 {
            width: 150px;
            height: 70px;
            top: 25%;
            left: 20%;
            animation: cloudMove 30s infinite linear;
        }

        .field-row {
            position: absolute;
            bottom: 0;
            width: 100%;
            height: 200px;
            background: rgba(244, 67, 54, 0.1);
        }

        .field-row:nth-child(2) {
            height: 180px;
            background: rgba(244, 67, 54, 0.15);
            bottom: 200px;
        }

        .field-row:nth-child(3) {
            height: 160px;
            background: rgba(244, 67, 54, 0.2);
            bottom: 380px;
        }

        /* Error Card Container */
        .error-container {
            width: 100%;
            max-width: 500px;
            padding: 20px;
            z-index: 10;
        }

        .error-card {
            background: rgba(255, 255, 255, 0.97);
            border-radius: 24px;
            padding: 50px 40px;
            box-shadow: 
                0 20px 60px rgba(244, 67, 54, 0.2),
                0 8px 30px rgba(0, 0, 0, 0.12);
            text-align: center;
            animation: errorShake 0.5s ease-out, fadeInUp 0.8s ease-out;
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.4);
            position: relative;
            overflow: hidden;
        }

        /* Error gradient border */
        .error-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            border-radius: 24px;
            padding: 2px;
            background: linear-gradient(135deg, #ff5252, #ff8a80);
            -webkit-mask: 
                linear-gradient(#fff 0 0) content-box, 
                linear-gradient(#fff 0 0);
            -webkit-mask-composite: xor;
            mask-composite: exclude;
            pointer-events: none;
            opacity: 0.4;
        }

        /* Warning icon animation */
        .warning-circle {
            position: absolute;
            top: -50px;
            right: -50px;
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, rgba(244, 67, 54, 0.1), rgba(244, 67, 54, 0.05));
            border-radius: 50%;
            z-index: 0;
        }

        .warning-circle::after {
            content: '';
            position: absolute;
            width: 150px;
            height: 150px;
            border: 2px dashed rgba(244, 67, 54, 0.3);
            border-radius: 50%;
            top: -25px;
            left: -25px;
            animation: rotate 20s linear infinite;
        }

        .error-icon {
            font-size: 70px;
            color: var(--error-red);
            margin-bottom: 20px;
            position: relative;
            z-index: 1;
            animation: pulse 2s infinite ease-in-out;
            display: inline-block;
            width: 100px;
            height: 100px;
            line-height: 100px;
            background: rgba(244, 67, 54, 0.1);
            border-radius: 50%;
        }

        h2 {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 15px;
            color: var(--error-dark);
            letter-spacing: -0.5px;
            position: relative;
        }

        h2::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 3px;
            background: linear-gradient(90deg, transparent, var(--error-red), transparent);
        }

        .error-message {
            margin: 30px 0;
            padding: 20px;
            background: linear-gradient(135deg, rgba(244, 67, 54, 0.08), rgba(244, 67, 54, 0.04));
            border-radius: 15px;
            text-align: center;
            color: var(--error-dark);
            font-size: 16px;
            font-weight: 500;
            line-height: 1.8;
            border-left: 4px solid var(--error-red);
            box-shadow: inset 0 2px 10px rgba(244, 67, 54, 0.05);
            position: relative;
            overflow: hidden;
        }

        .error-message::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.4), transparent);
            transform: translateX(-100%);
            animation: shimmer 3s infinite;
        }

        .error-message i {
            margin-right: 10px;
            color: var(--error-red);
        }

        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            justify-content: center;
        }

        .btn {
            padding: 16px 32px;
            border: none;
            border-radius: 50px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            min-width: 180px;
            position: relative;
            overflow: hidden;
        }

        .btn-back {
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            color: var(--white);
            box-shadow: 0 6px 20px rgba(46, 125, 50, 0.3);
        }

        .btn-back::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: 0.5s;
        }

        .btn-back:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(46, 125, 50, 0.4);
        }

        .btn-back:hover::before {
            left: 100%;
        }

        .btn-try-again {
            background: transparent;
            color: var(--error-red);
            border: 2px solid var(--error-red);
        }

        .btn-try-again:hover {
            background: rgba(244, 67, 54, 0.1);
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(244, 67, 54, 0.15);
        }

        .support-text {
            margin-top: 25px;
            font-size: 14px;
            color: #666;
            text-align: center;
        }

        .support-text a {
            color: var(--primary-green);
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            padding: 4px 8px;
            border-radius: 4px;
        }

        .support-text a:hover {
            background: rgba(46, 125, 50, 0.1);
            color: var(--dark-green);
        }

        /* Animation Keyframes */
        @keyframes errorShake {
            0%, 100% { transform: translateX(0); }
            10%, 30%, 50%, 70%, 90% { transform: translateX(-5px); }
            20%, 40%, 60%, 80% { transform: translateX(5px); }
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes sunGlow {
            0%, 100% {
                box-shadow: 0 0 60px rgba(255, 107, 107, 0.8);
            }
            50% {
                box-shadow: 0 0 80px rgba(255, 107, 107, 1);
            }
        }

        @keyframes cloudMove {
            0% {
                transform: translateX(-100px);
            }
            100% {
                transform: translateX(calc(100vw + 100px));
            }
        }

        @keyframes pulse {
            0%, 100% {
                transform: scale(1);
                box-shadow: 0 0 0 0 rgba(244, 67, 54, 0.4);
            }
            50% {
                transform: scale(1.05);
                box-shadow: 0 0 0 15px rgba(244, 67, 54, 0);
            }
        }

        @keyframes rotate {
            from {
                transform: rotate(0deg);
            }
            to {
                transform: rotate(360deg);
            }
        }

        @keyframes shimmer {
            100% {
                transform: translateX(100%);
            }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .error-container {
                padding: 15px;
            }

            .error-card {
                padding: 35px 25px;
            }

            h2 {
                font-size: 28px;
            }

            .error-icon {
                font-size: 60px;
                width: 80px;
                height: 80px;
                line-height: 80px;
            }

            .action-buttons {
                flex-direction: column;
                align-items: center;
            }

            .btn {
                min-width: 100%;
                max-width: 300px;
            }

            .error-sun {
                width: 60px;
                height: 60px;
                top: 5%;
                right: 5%;
            }
        }

        @media (max-width: 480px) {
            .error-card {
                padding: 30px 20px;
            }

            h2 {
                font-size: 24px;
            }

            .error-icon {
                font-size: 50px;
                width: 70px;
                height: 70px;
                line-height: 70px;
            }

            .error-message {
                padding: 15px;
                font-size: 15px;
            }
        }
    </style>
</head>
<body>

    <!-- Background Elements -->
    <div class="background-elements">
        <div class="error-sun"></div>
        <div class="cloud cloud-1"></div>
        <div class="cloud cloud-2"></div>
        <div class="cloud cloud-3"></div>
        <div class="field-row"></div>
        <div class="field-row"></div>
        <div class="field-row"></div>
    </div>

    <div class="error-container">
        <div class="error-card">
            <div class="warning-circle"></div>
            
            <div class="error-icon">
                <i class="fas fa-exclamation-triangle"></i>
            </div>
            
            <h2>Validation Failed</h2>
            
            <%
                String msg = request.getParameter("msg");
                if (msg == null || msg.trim().isEmpty()) {
                    msg = "Unknown validation error occurred. Please check your input and try again.";
                }
            %>
            
            <div class="error-message">
                <i class="fas fa-info-circle"></i>
                <%= msg %>
            </div>
            
            <div class="action-buttons">
                <form action="addherb.jsp" method="get" style="width: 100%;">
                    <button type="submit" class="btn btn-back">
                        <i class="fas fa-arrow-left"></i>
                        Back to Form
                    </button>
                </form>
                
                <button type="button" class="btn btn-try-again" onclick="location.reload()">
                    <i class="fas fa-redo"></i>
                    Try Again
                </button>
            </div>
            
            
        </div>
    </div>

    <script>
        
        const errorCard = document.querySelector('.error-card');
        
        errorCard.addEventListener('mouseenter', () => {
            errorCard.style.transform = 'translateY(-5px)';
            errorCard.style.transition = 'transform 0.3s ease';
        });
        
        errorCard.addEventListener('mouseleave', () => {
            errorCard.style.transform = 'translateY(0)';
        });

        
        setTimeout(() => {
            errorCard.style.animation = 'errorShake 0.5s ease-out';
            setTimeout(() => {
                errorCard.style.animation = '';
            }, 500);
        }, 1000);

      
        document.querySelectorAll('.btn').forEach(btn => {
            btn.addEventListener('click', function(e) {
                this.style.transform = 'scale(0.98)';
                setTimeout(() => {
                    this.style.transform = '';
                }, 200);
            });
        });

       
        document.addEventListener('keydown', function(e) {
            
            if (e.key === 'Enter') {
                document.querySelector('.btn-back').click();
            }
           
            if (e.key === 'Escape') {
                location.reload();
            }
        });
    </script>

</body>
</html>