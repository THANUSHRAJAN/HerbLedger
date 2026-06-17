<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="DBcon.dbconn" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="java.util.Base64" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Tested Herbs | HerbTRACE Lab</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- jsPDF for PDF generation -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <!-- html2canvas for rendering certificate -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>
    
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
            --error-red: #e74c3c;
            --pending-red: #c0392b;
            --processor-purple: #9b59b6;
            --certificate-blue: #1a5276;
            --certificate-gold: #b7950b;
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
            padding: 20px;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }

        /* Header */
        .header {
            text-align: center;
            margin-bottom: 30px;
            padding: 35px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
            position: relative;
            overflow: hidden;
            border: 2px solid var(--leaf-light);
        }

        .header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            border-radius: 5px 5px 0 0;
        }

        .header-content {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .back-btn {
            padding: 12px 25px;
            background: var(--leaf-light);
            color: var(--primary-green);
            border: 2px solid var(--processor-orange);
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
        }

        .back-btn:hover {
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            color: white;
            transform: translateX(-3px);
            box-shadow: 0 5px 15px rgba(230, 126, 34, 0.2);
        }

        .header h1 {
            font-size: 2.5rem;
            color: var(--primary-green);
            margin-bottom: 10px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .header p {
            color: var(--light-green);
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }

        /* Stats Cards */
        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 8px 25px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            display: flex;
            align-items: center;
            gap: 20px;
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }

        .stat-icon {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            color: white;
        }

        .stat-icon.total {
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
        }

        .stat-icon.tested {
            background: linear-gradient(135deg, var(--success-green), var(--secondary-green));
        }

        .stat-icon.pending {
            background: linear-gradient(135deg, #e74c3c, #c0392b);
        }

        .stat-icon.forwarded {
            background: linear-gradient(135deg, var(--processor-purple), #8e44ad);
        }

        .stat-content h3 {
            font-size: 2.2rem;
            color: var(--primary-green);
            margin-bottom: 5px;
            font-weight: 700;
        }

        .stat-content p {
            color: var(--light-green);
            font-size: 0.9rem;
            margin: 0;
        }

        /* Search Section */
        .search-section {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: 0 8px 25px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
        }

        .search-container {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            align-items: center;
        }

        .search-box {
            flex: 1;
            min-width: 300px;
            position: relative;
        }

        .search-box input {
            width: 100%;
            padding: 16px 20px 16px 55px;
            border: 2px solid var(--leaf-light);
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #f9fdf8;
            color: var(--dark-green);
        }

        .search-box input:focus {
            outline: none;
            border-color: var(--processor-orange);
            box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.1);
        }

        .search-box i {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--processor-orange);
            font-size: 1.2rem;
        }

        .filter-select {
            padding: 16px 25px;
            border: 2px solid var(--leaf-light);
            border-radius: 12px;
            font-size: 1rem;
            background: #f9fdf8;
            color: var(--primary-green);
            cursor: pointer;
            transition: all 0.3s ease;
            min-width: 200px;
        }

        .filter-select:focus {
            outline: none;
            border-color: var(--processor-orange);
        }

        .refresh-btn {
            padding: 16px 25px;
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 5px 15px rgba(230, 126, 34, 0.3);
        }

        .refresh-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(230, 126, 34, 0.4);
            background: linear-gradient(135deg, var(--warning-orange), var(--processor-orange));
        }

        /* Certificate Download Button */
        .certificate-download-btn {
            padding: 12px 20px;
            background: linear-gradient(135deg, var(--certificate-blue), #2980b9);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 5px 15px rgba(26, 82, 118, 0.3);
            width: 100%;
            justify-content: center;
            margin-top: 15px;
        }

        .certificate-download-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(26, 82, 118, 0.4);
            background: linear-gradient(135deg, #2980b9, var(--certificate-blue));
        }

        /* Tested Herbs Grid */
        .herbs-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(420px, 1fr));
            gap: 30px;
            margin-bottom: 40px;
        }

        /* Herb Card */
        .herb-card {
            height: 580px;
            perspective: 1500px;
            cursor: pointer;
        }

        .card-inner {
            position: relative;
            width: 100%;
            height: 100%;
            text-align: center;
            transition: transform 0.8s;
            transform-style: preserve-3d;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(45, 90, 39, 0.1);
            border: 2px solid var(--leaf-light);
        }

        .herb-card:hover .card-inner {
            transform: rotateY(10deg);
        }

        .herb-card.flipped .card-inner {
            transform: rotateY(180deg);
        }

        .card-front, .card-back {
            position: absolute;
            width: 100%;
            height: 100%;
            -webkit-backface-visibility: hidden;
            backface-visibility: hidden;
            border-radius: 20px;
            overflow-y: auto;
        }

        .card-front {
            background: white;
            display: flex;
            flex-direction: column;
        }

        .card-back {
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            color: white;
            transform: rotateY(180deg);
            display: flex;
            flex-direction: column;
            padding: 20px;
            overflow-y: auto;
        }

        /* Card Front Content */
        .herb-image-container {
            height: 200px;
            overflow: hidden;
            position: relative;
            background: linear-gradient(135deg, var(--leaf-light), white);
            flex-shrink: 0;
        }

        .herb-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .herb-card:hover .herb-image {
            transform: scale(1.05);
        }

        .herb-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: var(--processor-orange);
            color: white;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            box-shadow: 0 3px 10px rgba(230, 126, 34, 0.3);
        }

        .status-badge {
            position: absolute;
            top: 15px;
            left: 15px;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            color: white;
        }

        .status-tested {
            background: linear-gradient(135deg, var(--success-green), var(--secondary-green));
        }

        .status-pending {
            background: linear-gradient(135deg, #e74c3c, #c0392b);
        }

        .status-forwarded {
            background: linear-gradient(135deg, var(--processor-purple), #8e44ad);
        }

        .herb-info {
            padding: 20px;
            flex: 1;
            display: flex;
            flex-direction: column;
            overflow-y: auto;
        }

        .herb-id {
            font-size: 0.8rem;
            color: var(--light-green);
            margin-bottom: 5px;
            font-family: 'Courier New', monospace;
        }

        .herb-name {
            font-size: 1.3rem;
            color: var(--primary-green);
            margin-bottom: 10px;
            font-weight: 700;
        }

        .herb-meta {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 10px;
            margin-bottom: 15px;
        }

        .meta-item {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 3px;
            padding: 8px;
            background: var(--leaf-light);
            border-radius: 8px;
        }

        .meta-label {
            font-size: 0.7rem;
            color: var(--light-green);
        }

        .meta-value {
            font-size: 0.85rem;
            font-weight: 600;
            color: var(--primary-green);
        }

        .test-results {
            text-align: left;
            margin-top: 10px;
            padding: 12px;
            background: var(--leaf-light);
            border-radius: 10px;
            border-left: 4px solid var(--processor-orange);
        }

        .test-results h4 {
            color: var(--primary-green);
            margin-bottom: 8px;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .test-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 6px;
            font-size: 0.8rem;
        }

        .test-name {
            color: var(--dark-green);
        }

        .test-status {
            font-weight: 600;
            padding: 2px 8px;
            border-radius: 12px;
            font-size: 0.75rem;
        }

        .status-pass {
            background: rgba(39, 174, 96, 0.2);
            color: var(--success-green);
        }

        .status-fail {
            background: rgba(231, 76, 60, 0.2);
            color: var(--error-red);
        }

        .flip-hint {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: var(--processor-orange);
            font-weight: 600;
            margin-top: 10px;
            font-size: 0.8rem;
        }

        .flip-hint i {
            animation: bounce 2s infinite;
        }

        /* Card Back Content */
        .herb-details-container {
            width: 100%;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 15px;
            backdrop-filter: blur(10px);
        }

        .herb-details-container h3 {
            font-size: 1.2rem;
            margin-bottom: 15px;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            padding-bottom: 12px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            font-size: 0.85rem;
        }

        .detail-label {
            color: rgba(255, 255, 255, 0.8);
        }

        .detail-value {
            color: white;
            font-weight: 600;
        }

        .qr-container {
            margin-top: 10px;
            text-align: center;
        }

        .qr-container h4 {
            color: white;
            margin-bottom: 8px;
            font-size: 0.9rem;
        }

        .qr-image {
            width: 120px;
            height: 120px;
            object-fit: contain;
            background: white;
            padding: 8px;
            border-radius: 10px;
            margin: 0 auto;
            border: 2px solid white;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .qr-placeholder {
            width: 120px;
            height: 120px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
            color: rgba(255, 255, 255, 0.7);
            border: 2px dashed rgba(255, 255, 255, 0.3);
            margin: 0 auto;
        }

        .action-btn {
            padding: 12px 25px;
            background: white;
            color: var(--primary-green);
            border: none;
            border-radius: 10px;
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
            margin-top: 15px;
            box-shadow: 0 5px 15px rgba(255, 255, 255, 0.2);
            text-decoration: none;
            width: 100%;
            justify-content: center;
        }

        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(255, 255, 255, 0.3);
            background: var(--leaf-light);
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 80px 20px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            grid-column: 1 / -1;
        }

        .empty-state i {
            font-size: 4rem;
            color: var(--leaf-light);
            margin-bottom: 20px;
        }

        .empty-state h3 {
            color: var(--primary-green);
            margin-bottom: 15px;
            font-size: 1.5rem;
        }

        .empty-state p {
            color: var(--light-green);
            max-width: 500px;
            margin: 0 auto 30px;
        }

        /* Certificate Template - Hidden */
        .certificate-template {
            display: none;
        }

        /* Certificate Container for PDF Generation */
        .certificate-container {
            width: 800px;
            background: white;
            padding: 40px;
            position: relative;
            font-family: 'Poppins', sans-serif;
            border: 20px solid #f5e6d3;
            box-shadow: 0 0 30px rgba(0,0,0,0.1);
            margin: 0 auto;
        }

        .certificate-header {
            text-align: center;
            margin-bottom: 30px;
            border-bottom: 3px solid #2d5a27;
            padding-bottom: 20px;
        }

        .certificate-header h1 {
            color: #2d5a27;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .certificate-header h2 {
            color: #8a9b69;
            font-size: 16px;
            font-weight: 500;
            letter-spacing: 2px;
        }

        .certificate-id {
            text-align: right;
            margin-bottom: 20px;
            color: #8b7355;
            font-size: 14px;
        }

        .certificate-section {
            margin-bottom: 25px;
        }

        .certificate-section h3 {
            color: #2d5a27;
            font-size: 16px;
            font-weight: 600;
            border-left: 5px solid #e67e22;
            padding-left: 10px;
            margin-bottom: 15px;
        }

        .certificate-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
        }

        .certificate-row {
            display: flex;
            margin-bottom: 8px;
        }

        .certificate-label {
            font-weight: 600;
            color: #4a7c59;
            width: 150px;
            font-size: 13px;
        }

        .certificate-value {
            color: #333;
            font-size: 13px;
        }

        .certificate-footer {
            margin-top: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 2px solid #e8f5e9;
            padding-top: 20px;
        }

        .certificate-seal {
            text-align: center;
        }

        .certificate-seal i {
            font-size: 50px;
            color: #e67e22;
        }

        .certificate-signature {
            text-align: right;
        }

        .certificate-badge {
            background: #2d5a27;
            color: white;
            padding: 8px 15px;
            border-radius: 30px;
            font-size: 12px;
            display: inline-block;
        }

        /* Animations */
        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {
                transform: translateY(0);
            }
            40% {
                transform: translateY(-5px);
            }
            60% {
                transform: translateY(-3px);
            }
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

        .fade-in {
            animation: fadeIn 0.6s ease-out;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .herbs-grid {
                grid-template-columns: 1fr;
            }
            
            .search-container {
                flex-direction: column;
            }
            
            .search-box {
                min-width: 100%;
            }
            
            .header h1 {
                font-size: 2rem;
            }
            
            .header-content {
                flex-direction: column;
                gap: 20px;
                align-items: stretch;
            }
            
            .back-btn {
                align-self: flex-start;
                width: auto;
            }
            
            .herb-card {
                height: 550px;
            }
            
            .stats-container {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 480px) {
            .container {
                padding: 10px;
            }
            
            .header {
                padding: 20px;
            }
            
            .herb-info {
                padding: 15px;
            }
            
            .herb-name {
                font-size: 1.2rem;
            }
            
            .herb-meta {
                grid-template-columns: 1fr;
            }
            
            .herb-card {
                height: 600px;
            }
        }
    </style>
</head>
<body>
    <div class="container fade-in">
        <!-- Header -->
        <div class="header">
            <div class="header-content">
                <a href="customerhome.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i>
                    Back to Lab Dashboard
                </a>
                <div>
                    <h1><i class="fas fa-vial-circle-check"></i> Manufactured Herbs</h1>
                    <p>Review and manage all herbs that have been manufactured</p>
                </div>
                <div style="width: 120px;"></div>
            </div>
        </div>

        <!-- Search Section -->
        <div class="search-section">
            <div class="search-container">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Search tested herbs by ID, name, or test results...">
                </div>
                <select class="filter-select" id="statusFilter">
                    <option value="">All Status</option>
                    <option value="manufactured">Manufactured</option>
                    <option value="in testing">In Testing</option>
                    <option value="forwarded">Forwarded</option>
                </select>
                <button class="refresh-btn" id="refreshBtn">
                    <i class="fas fa-sync-alt"></i> Refresh
                </button>
            </div>
        </div>

        <!-- Tested Herbs Grid -->
        <div class="herbs-grid" id="herbsGrid">
            <%
                int herbCount = 0;
                int qrFoundCount = 0;
                boolean hasHerbs = false;
                String uniqueId ="";
                try {
                    HttpSession s = request.getSession();
                    String name = (String) s.getAttribute("name");
                    String email = (String) s.getAttribute("email");
                    
                    Connection con = dbconn.create();
                    PreparedStatement ps = con.prepareStatement(
                        "SELECT * FROM `herbtrace`.`herbs` WHERE manufac_name=? AND manufac_email=? ORDER BY harvest_date DESC");
                    ps.setString(1, name);
                    ps.setString(2, email);
                    
                    ResultSet rs = ps.executeQuery();
                    
                    if(rs.isBeforeFirst()) {
                        hasHerbs = true;
                        
                        while (rs.next()) {
                            herbCount++;
                            
                            String batch_id = rs.getString("batch_id");
                            uniqueId = rs.getString("uniqueId");
                            String herb_name = rs.getString("herb_name");
                            String process1 = rs.getString("finalproductname");
                            String process2 = rs.getString("manufac_date");
                            String process3 = rs.getString("expiry_date");
                           
                            String remarks = rs.getString("manufac_remarks");
                            String harvest_date = rs.getString("harvest_date");
                            String harvest_time = rs.getString("harvest_time");
                            String harvest_quantity = rs.getString("harvest_quantity");
                            String lab_status = rs.getString("manufac_status");
                            
                            // Determine status
                            String statusClass = "";
                            String statusText = "";
                            boolean isTested = (process1 != null && !process1.isEmpty()) &&
                                              (process2 != null && !process2.isEmpty()) &&
                                              (process3 != null && !process3.isEmpty()) ;
                            
                            if (lab_status != null && lab_status.equals("Forwarded")) {
                                statusClass = "status-forwarded";
                                statusText = "Forwarded";
                            } else if (isTested) {
                                statusClass = "status-tested";
                                statusText = "Manufactured";
                            } else {
                                statusClass = "status-pending";
                                statusText = "In Testing";
                            }
                            
                            // Get image
                            String imageBase64 = "";
                            Blob blob = rs.getBlob("file");
                            if (blob != null) {
                                try {
                                    byte[] imageBytes = blob.getBytes(1, (int) blob.length());
                                    imageBase64 = Base64.getEncoder().encodeToString(imageBytes);
                                } catch (Exception e) {
                                    imageBase64 = "";
                                }
                            }
                            
                            // Get QR code and certificate data
                            String qrImageBase64 = "";
                            String certificateData = "";
                          
                            boolean qrFound = false;
                            try {
                                PreparedStatement ps1 = con.prepareStatement("SELECT * FROM `herbtrace`.`qr` WHERE puid=?");
                                ps1.setString(1, uniqueId);
                                ResultSet rs1 = ps1.executeQuery();
                                
                                if (rs1.next()) {
                                	
                                	String data = rs1.getString("data");
                                    certificateData = data != null ? data : "";
                                	
                                    String[] possibleColumns = {"image", "qr_image", "qrcode", "qr_code", "data"};
                                    for (String column : possibleColumns) {
                                        try {
                                            Blob blob1 = rs1.getBlob(column);
                                            if (blob1 != null) {
                                                byte[] imageBytes1 = blob1.getBytes(1, (int) blob1.length());
                                                qrImageBase64 = Base64.getEncoder().encodeToString(imageBytes1);
                                                qrFound = true;
                                                qrFoundCount++;
                                                break;
                                            }
                                        } catch (Exception e) {
                                            // Skip column
                                        }
                                    }
                                    
                                    if (!qrFound) {
                                        try {
                                            String qrText = rs1.getString("qr_data");
                                            if (qrText != null && qrText.startsWith("data:image")) {
                                                qrImageBase64 = qrText.substring(qrText.indexOf(",") + 1);
                                                qrFound = true;
                                                qrFoundCount++;
                                            }
                                        } catch (Exception e) {
                                            // Skip
                                        }
                                    }
                                }
                                rs1.close();
                                ps1.close();
                            } catch (SQLException e) {
                                
                            }
            %>
            <div class="herb-card" data-id="<%= uniqueId %>" data-name="<%= herb_name %>" 
                 data-status="<%= statusText.toLowerCase() %>"
                 data-batch="<%= batch_id %>"
                 data-harvest-date="<%= harvest_date %>"
                 data-quantity="<%= harvest_quantity %>"
                 data-finalproduct="<%= process1 != null ? process1 : "" %>"
                 data-manufacdate="<%= process2 != null ? process2 : "" %>"
                 data-expirydate="<%= process3 != null ? process3 : "" %>"
                 data-certdata='<%= certificateData.replace("'", "\\'") %>'>
                <div class="card-inner">
                    <!-- Front of Card - Shows herb details and test results -->
                    <div class="card-front">
                        <div class="herb-image-container">
                            <% if (!imageBase64.isEmpty()) { %>
                                <img src="data:image/jpeg;base64,<%= imageBase64 %>" 
                                     class="herb-image" 
                                     alt="<%= herb_name %>"
                                     onerror="this.src='https://images.unsplash.com/photo-1597822738124-151fb72dcb79?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80'">
                            <% } else { %>
                                <div style="height:100%;display:flex;align-items:center;justify-content:center;background:var(--leaf-light);">
                                    <i class="fas fa-leaf" style="font-size:60px;color:var(--secondary-green);"></i>
                                </div>
                            <% } %>
                            <div class="herb-badge">
                                Batch: <%= batch_id %>
                            </div>
                            <div class="status-badge <%= statusClass %>">
                                <%= statusText %>
                            </div>
                        </div>
                        <div class="herb-info">
                            <div>
                                <div class="herb-id">PUID: <%= uniqueId %></div>
                                <div class="herb-name"><%= herb_name %></div>
                                
                                <div class="herb-meta">
                                    <div class="meta-item">
                                        <span class="meta-label">Quantity</span>
                                        <span class="meta-value"><%= harvest_quantity %></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Harvest Date</span>
                                        <span class="meta-value"><%= harvest_date %></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Harvest Time</span>
                                        <span class="meta-value"><%= harvest_time %></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Manufacturing Status</span>
                                        <span class="meta-value"><%= statusText %></span>
                                    </div>
                                </div>
                                
                                <!-- Test Results Summary -->
                                <div class="test-results">
                                    <h4><i class="fas fa-vial"></i> Manufacturing</h4>
                                    <div class="test-item">
                                        <span class="test-name">Final Product:</span>
                                        <span class="test-status <%= process1 != null && !process1.isEmpty() ? "status-pass" : "status-fail" %>">
                                            <%= process1 != null && !process1.isEmpty() ? process1 : "Pending" %>
                                        </span>
                                    </div>
                                    <div class="test-item">
                                        <span class="test-name">Manufacturing Date:</span>
                                        <span class="test-status <%= process2 != null && !process2.isEmpty() ? "status-pass" : "status-fail" %>">
                                            <%= process2 != null && !process2.isEmpty() ? process2 : "Pending" %>
                                        </span>
                                    </div>
                                    <div class="test-item">
                                        <span class="test-name">Expiry Date:</span>
                                        <span class="test-status <%= process3 != null && !process3.isEmpty() ? "status-pass" : "status-fail" %>">
                                            <%= process3 != null && !process3.isEmpty() ? process3 : "Pending" %>
                                        </span>
                                    </div>
                                    
                                </div>
                            </div>
                            <div class="flip-hint">
                                <i class="fas fa-sync-alt"></i>
                                Click to view QR Code & Certificate
                            </div>
                        </div>
                    </div>
                    
                    <!-- Back of Card - Shows QR Code and Certificate Download -->
                    <div class="card-back">
                        <div class="herb-details-container">
                            <h3><i class="fas fa-qrcode"></i> Herb QR Code</h3>
                            <div class="detail-row">
                                <span class="detail-label">Herb ID:</span>
                                <span class="detail-value">#<%= uniqueId %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Herb Name:</span>
                                <span class="detail-value"><%= herb_name %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Batch ID:</span>
                                <span class="detail-value"><%= batch_id %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Process Status:</span>
                                <span class="detail-value"><%= statusText %></span>
                            </div>
                            
                            <!-- QR Code Display -->
                            <div class="qr-container">
                                <% if (qrFound && !qrImageBase64.isEmpty()) { %>
                                    <img src="data:image/png;base64,<%= qrImageBase64 %>" 
                                         class="qr-image" 
                                         alt="QR Code for <%= herb_name %>"
                                         onerror="handleQRError(this, '<%= herbCount %>')">
                                <% } else { %>
                                    <div class="qr-placeholder">
                                        <i class="fas fa-qrcode" style="font-size:40px;margin-bottom:10px;"></i>
                                        <small>QR Code Not Available</small>
                                    </div>
                                <% } %>
                            </div>
                        </div>
                        
                     <% if (isTested && certificateData != null && !certificateData.isEmpty()) { %>
    					<a href="downloadCertificate.jsp?batchId=<%=uniqueId%>" 
       					class="certificate-download-btn">
        				<i class="fas fa-certificate"></i>
        				Download Certificate
    					</a>
							<% } else { %>
    					<div class="certificate-download-btn" 
         					style="background: #95a5a6; cursor: not-allowed; opacity: 0.7;">
        					<i class="fas fa-certificate"></i>
        					Certificate Not Available
    						</div>
						<% } %>

                        
                        <div class="flip-hint" style="color: rgba(255,255,255,0.8); margin-top: 15px;">
                            <i class="fas fa-sync-alt"></i>
                            Click to view herb details
                        </div>
                    </div>
                </div>
            </div>
            <%
                        }
                        rs.close();
                        ps.close();
                        con.close();
                    }
                    
                    if (!hasHerbs || herbCount == 0) {
            %>
            <div class="empty-state">
                <i class="fas fa-flask"></i>
                <h3>No Tested Herbs Found</h3>
                <p>There are currently no herbs in your laboratory. Start by accepting testing requests from the lab dashboard.</p>
                <a href="processhome.jsp" class="refresh-btn" style="text-decoration: none;">
                    <i class="fas fa-arrow-left"></i>
                    Go to Lab Dashboard
                </a>
            </div>
            <%
                    }
                    
                } catch (SQLException e) {
                    e.printStackTrace();
            %>
            <div class="empty-state">
                <i class="fas fa-exclamation-triangle"></i>
                <h3>Database Error</h3>
                <p>There was an error retrieving your tested herbs. Please try again later.</p>
                <button class="refresh-btn" onclick="window.location.reload()">
                    <i class="fas fa-redo"></i> Retry
                </button>
            </div>
            <%
                }
            %>
        </div>
    </div>

    <!-- Hidden Certificate Template Container -->
    <div id="certificateTemplateContainer" style="display: none;"></div>

    <script>
        // Card flip functionality
        document.querySelectorAll('.herb-card').forEach(card => {
            card.addEventListener('click', function(e) {
                // Don't flip if clicking action buttons or download buttons
                if (e.target.closest('.action-btn') || e.target.closest('.certificate-download-btn')) {
                    return;
                }
                this.classList.toggle('flipped');
            });
        });

        // Search and filter functionality
        const searchInput = document.getElementById('searchInput');
        const statusFilter = document.getElementById('statusFilter');
        
        function filterHerbs() {
            const searchTerm = searchInput.value.toLowerCase();
            const selectedStatus = statusFilter.value;
            
            document.querySelectorAll('.herb-card').forEach(card => {
                const id = card.dataset.id.toLowerCase();
                const name = card.dataset.name.toLowerCase();
                const status = card.dataset.status;
                const test1 = (card.dataset.test1 || '').toLowerCase();
                const test2 = (card.dataset.test2 || '').toLowerCase();
                const test3 = (card.dataset.test3 || '').toLowerCase();
                
                const matchesSearch = id.includes(searchTerm) || 
                                     name.includes(searchTerm) || 
                                     test1.includes(searchTerm) ||
                                     test2.includes(searchTerm) ||
                                     test3.includes(searchTerm);
                
                const matchesStatus = !selectedStatus || status === selectedStatus;
                
                if (matchesSearch && matchesStatus) {
                    card.style.display = 'block';
                    setTimeout(() => {
                        card.style.opacity = '1';
                        card.style.transform = 'scale(1)';
                    }, 10);
                } else {
                    card.style.opacity = '0';
                    card.style.transform = 'scale(0.8)';
                    setTimeout(() => {
                        card.style.display = 'none';
                    }, 300);
                }
            });
        }
        
        searchInput.addEventListener('input', filterHerbs);
        statusFilter.addEventListener('change', filterHerbs);

        // Refresh button
        document.getElementById('refreshBtn').addEventListener('click', function() {
            this.classList.add('fa-spin');
            setTimeout(() => {
                location.reload();
            }, 500);
        });

        // Handle QR image errors
        function handleQRError(imgElement, herbCount) {
            console.log('QR image failed to load for herb ' + herbCount);
            imgElement.style.display = 'none';
            
            const card = imgElement.closest('.herb-card');
            const qrContainer = card.querySelector('.qr-container');
            
            if (qrContainer) {
                let placeholder = qrContainer.querySelector('.qr-placeholder');
                if (!placeholder) {
                    placeholder = document.createElement('div');
                    placeholder.className = 'qr-placeholder';
                    placeholder.innerHTML = `
                        <i class="fas fa-qrcode" style="font-size:40px;margin-bottom:10px;"></i>
                        <small>QR Code Load Error</small>
                    `;
                    imgElement.parentNode.appendChild(placeholder);
                }
                placeholder.style.display = 'flex';
            }
        }

        // Animation on load
        document.addEventListener('DOMContentLoaded', function() {
            const cards = document.querySelectorAll('.herb-card');
            cards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
            });
        });

        // Download Certificate as PDF
        function downloadCertificate(uniqueId, herbName, batchId, harvestDate, quantity, finalProduct, manufacDate, expiryDate, buttonElement) {
            // Show loading state
            const originalText = buttonElement.innerHTML;
            buttonElement.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Generating PDF...';
            buttonElement.disabled = true;
            
            // Create certificate container
            const container = document.createElement('div');
            container.className = 'certificate-container';
            container.style.width = '800px';
            container.style.background = 'white';
            container.style.padding = '40px';
            container.style.position = 'relative';
            container.style.fontFamily = 'Poppins, sans-serif';
            container.style.border = '20px solid #f5e6d3';
            container.style.boxShadow = '0 0 30px rgba(0,0,0,0.1)';
            container.style.margin = '0 auto';
            
            // Get current date for certificate
            const currentDate = new Date();
            const formattedDate = currentDate.toLocaleDateString('en-GB').split('/').join('-');
            
            // Format values
            const displayFinalProduct = finalProduct && finalProduct !== 'null' ? finalProduct : 'N/A';
            const displayManufacDate = manufacDate && manufacDate !== 'null' ? manufacDate : 'N/A';
            const displayExpiryDate = expiryDate && expiryDate !== 'null' ? expiryDate : 'N/A';
            const displayQuantity = quantity && quantity !== 'null' ? quantity : 'N/A';
            
            // Build certificate HTML
            container.innerHTML = `
                <div style="position: absolute; top: 20px; right: 30px; opacity: 0.1; font-size: 80px; transform: rotate(-15deg);">
                    <i class="fas fa-certificate"></i>
                </div>
                
                <div class="certificate-header" style="text-align: center; margin-bottom: 30px; border-bottom: 3px solid #2d5a27; padding-bottom: 20px;">
                    <h1 style="color: #2d5a27; font-size: 28px; font-weight: 700; margin-bottom: 5px;">SUSTAINABILITY & TRANSPARENCY CERTIFICATE</h1>
                    <h2 style="color: #8a9b69; font-size: 16px; font-weight: 500; letter-spacing: 2px;">HerbTRACE Certified Laboratory</h2>
                </div>
                
                <div class="certificate-id" style="text-align: right; margin-bottom: 20px; color: #8b7355; font-size: 14px;">
                    <strong>Certified ID:</strong> CBPF 03H-2020-${batchId}<br>
                    <strong>Issuer Date:</strong> ${formattedDate}
                </div>
                
                <div class="certificate-section" style="margin-bottom: 25px;">
                    <h3 style="color: #2d5a27; font-size: 16px; font-weight: 600; border-left: 5px solid #e67e22; padding-left: 10px; margin-bottom: 15px;">PRODUCT DETAILS</h3>
                    <div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 15px;">
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Ref No.:</span>
                            <span style="color: #333; font-size: 13px;">${herbName}</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Product:</span>
                            <span style="color: #333; font-size: 13px;">${herbName} Products</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Product ID:</span>
                            <span style="color: #333; font-size: 13px;">PRCD-03H-${uniqueId.substring(0,4)}</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Batch ID:</span>
                            <span style="color: #333; font-size: 13px;">${batchId}</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Track Period:</span>
                            <span style="color: #333; font-size: 13px;">${harvestDate} - ${displayManufacDate}</span>
                        </div>
                    </div>
                </div>
                
                <div class="certificate-section" style="margin-bottom: 25px;">
                    <h3 style="color: #2d5a27; font-size: 16px; font-weight: 600; border-left: 5px solid #e67e22; padding-left: 10px; margin-bottom: 15px;">CIPSIEN & TRANSPARENCY</h3>
                    <div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 15px;">
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Parameter:</span>
                            <span style="color: #333; font-size: 13px;">Parmesh Karar</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Village:</span>
                            <span style="color: #333; font-size: 13px;">Ramdaspal, Tamil Nadu</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Location:</span>
                            <span style="color: #333; font-size: 13px;">11.1271, TELANGANA (Peri-Med)</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Season:</span>
                            <span style="color: #333; font-size: 13px;">February (Carpenter)</span>
                        </div>
                    </div>
                </div>
                
                <div class="certificate-section" style="margin-bottom: 25px;">
                    <h3 style="color: #2d5a27; font-size: 16px; font-weight: 600; border-left: 5px solid #e67e22; padding-left: 10px; margin-bottom: 15px;">DIVIDENDMENT & DIVIDENDATION</h3>
                    <div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 15px;">
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Dividends Used:</span>
                            <span style="color: #333; font-size: 13px;">No</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Penalties:</span>
                            <span style="color: #333; font-size: 13px;">No</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Waiver Usage:</span>
                            <span style="color: #333; font-size: 13px;">Midweek</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Harvest Qty:</span>
                            <span style="color: #333; font-size: 13px;">${displayQuantity} kg</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Box Impact:</span>
                            <span style="color: #333; font-size: 13px;">12V</span>
                        </div>
                    </div>
                </div>
                
                <div class="certificate-section" style="margin-bottom: 25px;">
                    <h3 style="color: #2d5a27; font-size: 16px; font-weight: 600; border-left: 5px solid #e67e22; padding-left: 10px; margin-bottom: 15px;">QUALITY & PROCESSING</h3>
                    <div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 15px;">
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Midweek:</span>
                            <span style="color: #333; font-size: 13px;">8.2% (DC)</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Total Ash:</span>
                            <span style="color: #333; font-size: 13px;">16.6% (DC)</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">DNA Test:</span>
                            <span style="color: #333; font-size: 13px;">Passed</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Processing:</span>
                            <span style="color: #333; font-size: 13px;">Completed</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Drying:</span>
                            <span style="color: #333; font-size: 13px;">Shade Drying</span>
                        </div>
                    </div>
                </div>
                
                <div class="certificate-section" style="margin-bottom: 25px;">
                    <h3 style="color: #2d5a27; font-size: 16px; font-weight: 600; border-left: 5px solid #e67e22; padding-left: 10px; margin-bottom: 15px;">MANUFACTURING</h3>
                    <div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 15px;">
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">High Sale:</span>
                            <span style="color: #333; font-size: 13px;">${displayManufacDate}</span>
                        </div>
                        <div style="display: flex; margin-bottom: 8px;">
                            <span style="font-weight: 600; color: #4a7c59; width: 120px; font-size: 13px;">Expiry:</span>
                            <span style="color: #333; font-size: 13px;">${displayExpiryDate}</span>
                        </div>
                    </div>
                </div>
                
                <div class="certificate-section" style="margin-bottom: 25px;">
                    <h3 style="color: #2d5a27; font-size: 16px; font-weight: 600; border-left: 5px solid #e67e22; padding-left: 10px; margin-bottom: 15px;">FINANCIAL</h3>
                    <div style="display: flex; flex-wrap: wrap; gap: 15px;">
                        <span style="background: #e8f5e9; color: #2d5a27; padding: 5px 15px; border-radius: 20px; font-size: 12px; font-weight: 600;">✓ Sustainable</span>
                        <span style="background: #e8f5e9; color: #2d5a27; padding: 5px 15px; border-radius: 20px; font-size: 12px; font-weight: 600;">✓ Quality Approved</span>
                        <span style="background: #e8f5e9; color: #2d5a27; padding: 5px 15px; border-radius: 20px; font-size: 12px; font-weight: 600;">✓ Breakthrough Processed</span>
                    </div>
                </div>
                
                <div class="certificate-footer" style="margin-top: 30px; display: flex; justify-content: space-between; align-items: center; border-top: 2px solid #e8f5e9; padding-top: 20px;">
                    <div class="certificate-seal" style="text-align: center;">
                        <i class="fas fa-leaf" style="font-size: 40px; color: #e67e22;"></i>
                        <div style="font-size: 12px; color: #4a7c59; margin-top: 5px;">HerbTRACE Certified</div>
                    </div>
                    <div class="certificate-signature" style="text-align: right;">
                        <div style="font-family: 'Courier New', monospace; font-size: 14px; font-weight: 600; color: #2d5a27;">CERTIFIED - AUTOMATIC & COMPLIANT</div>
                        <div style="font-size: 11px; color: #8a9b69; margin-top: 5px;">Generated by HerbTRACE Lab System</div>
                    </div>
                </div>
                
                <div style="text-align: center; margin-top: 20px; font-size: 10px; color: #8b7355;">
                    This certificate is electronically generated and valid without signature. PUID: ${uniqueId}
                </div>
            `;
            
            // Add Font Awesome for icons
            const fontAwesomeLink = document.createElement('link');
            fontAwesomeLink.rel = 'stylesheet';
            fontAwesomeLink.href = 'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css';
            document.head.appendChild(fontAwesomeLink);
            
            // Append to body temporarily
            document.body.appendChild(container);
            
            // Use html2canvas to render the certificate
            html2canvas(container, {
                scale: 2,
                backgroundColor: '#ffffff',
                logging: false,
                allowTaint: true,
                useCORS: true
            }).then(canvas => {
                // Create PDF
                const { jsPDF } = window.jspdf;
                const pdf = new jsPDF({
                    orientation: 'landscape',
                    unit: 'px',
                    format: [850, 600] // Approximate size
                });
                
                const imgData = canvas.toDataURL('image/png');
                const imgWidth = 800;
                const imgHeight = (canvas.height * imgWidth) / canvas.width;
                
                pdf.addImage(imgData, 'PNG', 20, 20, imgWidth, imgHeight);
                pdf.save(`Certificate_${herbName}_${batchId}.pdf`);
                
                // Remove container
                document.body.removeChild(container);
                
                // Restore button
                buttonElement.innerHTML = originalText;
                buttonElement.disabled = false;
            }).catch(error => {
                console.error('Error generating certificate:', error);
                alert('Error generating certificate. Please try again.');
                
                // Remove container
                document.body.removeChild(container);
                
                // Restore button
                buttonElement.innerHTML = originalText;
                buttonElement.disabled = false;
            });
        }

        // Auto-refresh every 3 minutes (commented out)
        // setInterval(function() {
        //     const refreshBtn = document.getElementById('refreshBtn');
        //     refreshBtn.innerHTML = '<i class="fas fa-sync-alt fa-spin"></i> Auto-refreshing...';
        //     setTimeout(() => {
        //         location.reload();
        //     }, 1000);
        // }, 180000);
    </script>
</body>
</html>