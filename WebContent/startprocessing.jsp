<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Get parameters FIRST, before any HTML output
    String herbId = request.getParameter("herbId");
    String batchId = request.getParameter("batchId");
    String herbName = request.getParameter("herbName");
    
    // Set herb-specific icon
    String herbIcon = "fa-leaf"; // default
    if (herbName != null) {
        switch(herbName.toLowerCase()) {
            case "ashwagandha":
                herbIcon = "fa-root";
                break;
            case "yashtimadhu":
                herbIcon = "fa-seedling";
                break;
            case "shatavari":
                herbIcon = "fa-vine";
                break;
            case "amla":
                herbIcon = "fa-apple-whole";
                break;
            case "giloy":
                herbIcon = "fa-cannabis";
                break;
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Start Processing | HerbTRACE Processor</title>
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts -->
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
            --card-shadow: 0 15px 35px rgba(45, 90, 39, 0.15);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }
        
        body {
            background-color: var(--light-bg);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
        }
        
        .container {
            width: 100%;
            max-width: 900px;
            animation: fadeIn 0.6s ease-out;
        }
        
        .header-card {
            background: white;
            border-radius: 20px;
            box-shadow: var(--card-shadow);
            padding: 35px;
            margin-bottom: 30px;
            position: relative;
            overflow: hidden;
            border: 2px solid var(--leaf-light);
        }
        
        .header-card::before {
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
            gap: 25px;
            margin-bottom: 20px;
        }
        
        .herb-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 36px;
            box-shadow: 0 8px 20px rgba(230, 126, 34, 0.3);
            position: relative;
            overflow: hidden;
        }
        
        .herb-icon::before {
            content: '';
            position: absolute;
            width: 100px;
            height: 100px;
            background: rgba(255, 255, 255, 0.15);
            border-radius: 50%;
            animation: pulse 3s infinite;
        }
        
        .herb-info h1 {
            color: var(--primary-green);
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 8px;
        }
        
        .herb-details {
            display: flex;
            gap: 25px;
            flex-wrap: wrap;
        }
        
        .detail-chip {
            background: var(--leaf-light);
            padding: 10px 20px;
            border-radius: 50px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 0.95rem;
            color: var(--primary-green);
            font-weight: 500;
            border: 1px solid rgba(45, 90, 39, 0.1);
        }
        
        .detail-chip i {
            color: var(--processor-orange);
            font-size: 1.1rem;
        }
        
        .batch-id {
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            color: white;
            padding: 8px 20px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.9rem;
            letter-spacing: 1px;
            margin-top: 10px;
            display: inline-block;
        }
        
        /* Processing Form Card */
        .form-card {
            background: white;
            border-radius: 20px;
            box-shadow: var(--card-shadow);
            padding: 40px;
            position: relative;
            overflow: hidden;
            border: 2px solid var(--leaf-light);
        }
        
        .form-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(135deg, var(--secondary-green), var(--primary-green));
            border-radius: 5px 5px 0 0;
        }
        
        .form-header {
            text-align: center;
            margin-bottom: 40px;
            position: relative;
        }
        
        .form-header h2 {
            color: var(--primary-green);
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }
        
        .form-header p {
            color: var(--light-green);
            font-size: 1.05rem;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }
        
        /* Form Grid Styling */
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }
        
        .field {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        
        .field label {
            font-weight: 600;
            color: var(--primary-green);
            font-size: 1rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .field label i {
            color: var(--secondary-green);
            font-size: 1.1rem;
            width: 24px;
        }
        
        .field input, 
        .field select {
            padding: 16px 20px;
            border: 2px solid rgba(45, 90, 39, 0.15);
            border-radius: 12px;
            font-size: 1rem;
            color: var(--dark-green);
            background: var(--light-bg);
            transition: all 0.3s ease;
            cursor: pointer;
            appearance: none;
            position: relative;
        }
        
        .field select {
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='%234a7c59'%3E%3Cpath d='M7 10l5 5 5-5z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 20px center;
            background-size: 24px;
            padding-right: 60px;
        }
        
        .field input:focus,
        .field select:focus {
            outline: none;
            border-color: var(--processor-orange);
            box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.1);
            background: white;
        }
        
        /* Herb-specific styling */
        .herb-process-info {
            background: linear-gradient(135deg, rgba(45, 90, 39, 0.05), rgba(74, 124, 89, 0.05));
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
            border-left: 4px solid var(--processor-orange);
        }
        
        .process-steps {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            justify-content: center;
        }
        
        .process-step {
            background: white;
            padding: 15px 25px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            gap: 12px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--leaf-light);
            transition: transform 0.3s ease;
        }
        
        .process-step:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(45, 90, 39, 0.1);
        }
        
        .step-number {
            width: 32px;
            height: 32px;
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 0.9rem;
        }
        
        .step-text {
            color: var(--primary-green);
            font-weight: 500;
            font-size: 0.95rem;
        }
        
        /* Submit Button */
        .submit-container {
            text-align: center;
            margin-top: 40px;
        }
        
        .submit-btn {
            background: linear-gradient(135deg, var(--processor-orange), var(--warning-orange));
            color: white;
            border: none;
            padding: 18px 45px;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 15px;
            box-shadow: 0 10px 25px rgba(230, 126, 34, 0.3);
            position: relative;
            overflow: hidden;
        }
        
        .submit-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: 0.5s;
        }
        
        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(230, 126, 34, 0.4);
        }
        
        .submit-btn:hover::before {
            left: 100%;
        }
        
        .submit-btn:active {
            transform: translateY(-1px);
        }
        
        /* Back Button */
        .back-btn-container {
            margin-top: 30px;
            text-align: center;
        }
        
        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            color: var(--light-green);
            text-decoration: none;
            font-weight: 600;
            padding: 12px 25px;
            border-radius: 10px;
            transition: all 0.3s ease;
            background: var(--leaf-light);
        }
        
        .back-btn:hover {
            color: var(--primary-green);
            background: rgba(45, 90, 39, 0.1);
            transform: translateX(-3px);
        }
        
        /* Herb-specific color accents */
        .ashwagandha .herb-icon {
            background: linear-gradient(135deg, #8b4513, #d2691e);
        }
        
        .yashtimadhu .herb-icon {
            background: linear-gradient(135deg, #d4a017, #ffd700);
        }
        
        .shatavari .herb-icon {
            background: linear-gradient(135deg, #9370db, #8a2be2);
        }
        
        .amla .herb-icon {
            background: linear-gradient(135deg, #32cd32, #228b22);
        }
        
        .giloy .herb-icon {
            background: linear-gradient(135deg, #2e8b57, #3cb371);
        }
        
        /* Animations */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes pulse {
            0% {
                transform: scale(0.8);
                opacity: 0.8;
            }
            50% {
                transform: scale(1.2);
                opacity: 0.3;
            }
            100% {
                transform: scale(0.8);
                opacity: 0.8;
            }
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .container {
                padding: 10px;
            }
            
            .header-card,
            .form-card {
                padding: 25px;
            }
            
            .header-content {
                flex-direction: column;
                text-align: center;
                gap: 20px;
            }
            
            .herb-info h1 {
                font-size: 1.8rem;
            }
            
            .form-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            
            .herb-details {
                justify-content: center;
            }
            
            .process-steps {
                flex-direction: column;
            }
        }
        
        @media (max-width: 480px) {
            .herb-details {
                flex-direction: column;
                align-items: center;
            }
            
            .detail-chip {
                width: 100%;
                justify-content: center;
            }
            
            .submit-btn {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body class="<%= (herbName != null) ? herbName.toLowerCase() : "" %>">

<div class="container">
    <!-- Header Card -->
    <div class="header-card">
        <div class="header-content">
           
            <div class="herb-info">
                <h1><%= herbName %></h1>
                <div class="herb-details">
                    <div class="detail-chip">
                        <i class="fas fa-hashtag"></i>
                        <span>Herb ID: <%= herbId %></span>
                    </div>
                    
                </div>
                <div class="batch-id">
                    <i class="fas fa-tag"></i> Batch: <%= batchId %>
                </div>
            </div>
        </div>
        <div style="text-align: center; margin-top: 15px;">
            <p style="color: var(--secondary-green); font-weight: 500;">
                <i class="fas fa-info-circle"></i> Please complete all processing steps to proceed to packaging
            </p>
        </div>
    </div>
    
   
    <div class="form-card">
        <div class="form-header">
            <h2><i class="fas fa-gears"></i> Processing Parameters</h2>
            <p>Configure the processing methods for <%= herbName %> based on Ayurvedic standards</p>
        </div>
        
       
        <div class="herb-process-info">
            <h3 style="color: var(--primary-green); margin-bottom: 15px; display: flex; align-items: center; gap: 10px;">
                <i class="fas fa-list-check"></i> Standard Processing Steps
            </h3>
            <div class="process-steps">
                <% if ("ashwagandha".equalsIgnoreCase(herbName)) { %>
                    <div class="process-step">
                        <div class="step-number">1</div>
                        <div class="step-text">Shade Drying</div>
                    </div>
                    <div class="process-step">
                        <div class="step-number">2</div>
                        <div class="step-text">Fine Grinding</div>
                    </div>
                    <div class="process-step">
                        <div class="step-number">3</div>
                        <div class="step-text">Airtight Storage</div>
                    </div>
                <% } else if ("yashtimadhu".equalsIgnoreCase(herbName)) { %>
                    <div class="process-step">
                        <div class="step-number">1</div>
                        <div class="step-text">Root Cleaning</div>
                    </div>
                    <div class="process-step">
                        <div class="step-number">2</div>
                        <div class="step-text">Low-Temp Drying</div>
                    </div>
                    <div class="process-step">
                        <div class="step-number">3</div>
                        <div class="step-text">Powder Form</div>
                    </div>
                <% } else if ("shatavari".equalsIgnoreCase(herbName)) { %>
                    <div class="process-step">
                        <div class="step-number">1</div>
                        <div class="step-text">Root Washing</div>
                    </div>
                    <div class="process-step">
                        <div class="step-number">2</div>
                        <div class="step-text">Shade Drying</div>
                    </div>
                    <div class="process-step">
                        <div class="step-number">3</div>
                        <div class="step-text">Fine Powdering</div>
                    </div>
                <% } else if ("amla".equalsIgnoreCase(herbName)) { %>
                    <div class="process-step">
                        <div class="step-number">1</div>
                        <div class="step-text">Fruit Washing</div>
                    </div>
                    <div class="process-step">
                        <div class="step-number">2</div>
                        <div class="step-text">Slicing</div>
                    </div>
                    <div class="process-step">
                        <div class="step-number">3</div>
                        <div class="step-text">Mechanical Drying</div>
                    </div>
                <% } else if ("giloy".equalsIgnoreCase(herbName)) { %>
                    <div class="process-step">
                        <div class="step-number">1</div>
                        <div class="step-text">Stem Cutting</div>
                    </div>
                    <div class="process-step">
                        <div class="step-number">2</div>
                        <div class="step-text">Shade Drying</div>
                    </div>
                    <div class="process-step">
                        <div class="step-number">3</div>
                        <div class="step-text">Jute Bag Storage</div>
                    </div>
                <% } %>
            </div>
        </div>
        
        <form action="distribute" method="post">
            <input type="hidden" name="herbId" value="<%= herbId %>">
            <input type="hidden" name="batchId" value="<%= batchId %>">
            <input type="hidden" name="herbName" value="<%= herbName %>">
            
            <div class="form-grid">
                
                <!-- ================= ASHWAGANDHA ================= -->
                <% if ("ashwagandha".equalsIgnoreCase(herbName)) { %>
                
                <div class="field">
                    <label><i class="fas fa-sun"></i> Drying Method</label>
                    <select name="drying_method" required>
                        <option value="" selected disabled>Select drying method</option>
                        <option value="Shade Drying">Shade Drying (≤ 40°C)</option>
                        <option value="Mechanical Drying">Mechanical Drying</option>
                        <option value="Solar Drying">Solar Drying</option>
                        <option value="Air Drying">Air Drying</option>
                    </select>
                </div>
                
                <div class="field">
                    <label><i class="fas fa-mortar-pestle"></i> Grinding Method</label>
                    <select name="grinding_method" required>
                        <option value="" selected disabled>Select grinding method</option>
                        <option value="Fine Powder">Fine Powder</option>
                        <option value="Coarse Powder">Coarse Powder</option>
                        <option value="Ultra Fine">Ultra Fine</option>
                    </select>
                </div>
                
                <div class="field">
                    <label><i class="fas fa-box"></i> Storage Condition</label>
                    <select name="storage_condition" required>
                        <option value="" selected disabled>Select storage method</option>
                        <option value="Airtight Container">Airtight Container</option>
                        <option value="Vacuum Packed">Vacuum Packed</option>
                        <option value="Food Grade Bags">Food Grade Bags</option>
                    </select>
                </div>
                
                <% } %>
                
                <!-- ================= YASHTIMADHU ================= -->
                <% if ("yashtimadhu".equalsIgnoreCase(herbName)) { %>
                
                <div class="field">
                    <label><i class="fas fa-broom"></i> Cleaning</label>
                    <select name="root_cleaning" required>
                        <option value="" selected disabled>Select cleaning method</option>
                        <option value="Manual Cleaning">Manual Cleaning</option>
                        <option value="Root Cleaning">Root Cleaning</option>
                        <option value="Brush Cleaning">Brush Cleaning</option>
                        <option value="Completed">Completed</option>
                    </select>
                </div>
                
                <div class="field">
                    <label><i class="fas fa-temperature-low"></i> Drying Method</label>
                    <select name="drying_method" required>
                        <option value="" selected disabled>Select drying method</option>
                        <option value="Low-Temperature Drying">Low-Temperature Drying</option>
                        <option value="Room Temperature Drying">Room Temperature Drying</option>
                        <option value="Controlled Drying">Controlled Drying</option>
                    </select>
                </div>
                
                <div class="field">
                    <label><i class="fas fa-grinder"></i> Grinding</label>
                    <select name="grinding" required>
                        <option value="" selected disabled>Select grinding type</option>
                        <option value="Powder Form">Powder Form</option>
                        <option value="Coarse Grind">Coarse Grind</option>
                        <option value="Fine Grind">Fine Grind</option>
                    </select>
                </div>
                
                <% } %>
                
                <!-- ================= SHATAVARI ================= -->
                <% if ("shatavari".equalsIgnoreCase(herbName)) { %>
                
                <div class="field">
                    <label><i class="fas fa-shower"></i> Washing</label>
                    <select name="root_washing" required>
                        <option value="" selected disabled>Select washing method</option>
                        <option value="Root Washing">Root Washing</option>
                        <option value="Herbal Wash">Herbal Wash</option>
                        <option value="Completed">Completed</option>
                    </select>
                </div>
                
                <div class="field">
                    <label><i class="fas fa-cloud-sun"></i> Drying</label>
                    <select name="drying" required>
                        <option value="" selected disabled>Select drying method</option>
                        <option value="Shade Drying">Shade Drying</option>
                        <option value="Controlled Drying">Controlled Drying</option>
                        <option value="Natural Drying">Natural Drying</option>
                    </select>
                </div>
                
                <div class="field">
                    <label><i class="fas fa-wind"></i> Powdering</label>
                    <select name="powdering" required>
                        <option value="" selected disabled>Select powdering type</option>
                        <option value="Fine Powder">Fine Powder</option>
                        <option value="Micro Powder">Micro Powder</option>
                        <option value="Standard Powder">Standard Powder</option>
                    </select>
                </div>
                
                <% } %>
                
                <!-- ================= AMLA ================= -->
                <% if ("amla".equalsIgnoreCase(herbName)) { %>
                
                <div class="field">
                    <label><i class="fas fa-hand-sparkles"></i> Washing</label>
                    <select name="washing" required>
                        <option value="" selected disabled>Select washing method</option>
                        <option value="Clean Water">Clean Water</option>
                        <option value="Sterilized Water">Sterilized Water</option>
                        <option value="Done">Done</option>
                    </select>
                </div>
                
                <div class="field">
                    <label><i class="fas fa-cut"></i> Slicing</label>
                    <select name="slicing" required>
                        <option value="" selected disabled>Select slicing method</option>
                        <option value="Manual Slicing">Manual Slicing</option>
                        <option value="Machine Slicing">Machine Slicing</option>
                        <option value="Done">Done</option>
                    </select>
                </div>
                
                <div class="field">
                    <label><i class="fas fa-fan"></i> Drying</label>
                    <select name="drying" required>
                        <option value="" selected disabled>Select drying method</option>
                        <option value="Mechanical Dryer">Mechanical Dryer</option>
                        <option value="Solar Dryer">Solar Dryer</option>
                        <option value="Dehydrator">Dehydrator</option>
                    </select>
                </div>
                
                <% } %>
                
                <!-- ================= GILOY ================= -->
                <% if ("giloy".equalsIgnoreCase(herbName)) { %>
                
                <div class="field">
                    <label><i class="fas fa-scissors"></i> Stem Cutting</label>
                    <select name="stem_cutting" required>
                        <option value="" selected disabled>Select cutting method</option>
                        <option value="Manual Cutting">Manual Cutting</option>
                        <option value="Machine Cutting">Machine Cutting</option>
                        <option value="Completed">Completed</option>
                    </select>
                </div>
                
                <div class="field">
                    <label><i class="fas fa-cloud"></i> Drying</label>
                    <select name="drying" required>
                        <option value="" selected disabled>Select drying method</option>
                        <option value="Shade Drying">Shade Drying</option>
                        <option value="Natural Drying">Natural Drying</option>
                        <option value="Air Drying">Air Drying</option>
                    </select>
                </div>
                
                <div class="field">
                    <label><i class="fas fa-archive"></i> Storage</label>
                    <select name="storage" required>
                        <option value="" selected disabled>Select storage method</option>
                        <option value="Jute Bags">Jute Bags</option>
                        <option value="Paper Bags">Paper Bags</option>
                        <option value="Breathable Containers">Breathable Containers</option>
                    </select>
                </div>
                
                <% } %>
                
            </div>
            
            <div class="submit-container">
                <button type="submit" class="submit-btn">
                    <i class="fas fa-check-circle"></i>
                    Submit Processing Details
                </button>
            </div>
        </form>
        
        <div class="back-btn-container">
            <a href="processhome.jsp" class="back-btn">
                <i class="fas fa-arrow-left"></i>
                Back to Processing Dashboard
            </a>
        </div>
    </div>
</div>



</body>
</html>