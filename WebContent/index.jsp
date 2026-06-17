<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="description" content="Ayurvedic Herb Supply Chain System with Blockchain Traceability">
    <meta name="author" content="">
    <link href="https://fonts.googleapis.com/css?family=Poppins:100,200,300,400,500,600,700,800,900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <title>HerbTrace - Ayurvedic Supply Chain</title>

    <link href="vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/fontawesome.css">
    <link rel="stylesheet" href="assets/css/templatemo-sixteen.css">
    <link rel="stylesheet" href="assets/css/owl.css">
    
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
            font-family: 'Poppins', sans-serif;
            color: #333;
            background-color: #f9fdf8;
        }
        
       
        .leaf-pattern {
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.05' fill-rule='evenodd'/%3E%3C/svg%3E");
        }
        
        .hero-bg {
            background: linear-gradient(rgba(45, 90, 39, 0.85), rgba(74, 124, 89, 0.9)), 
                        url('https://plus.unsplash.com/premium_photo-1674999950942-3c4581efc338?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8YXl1cnZlZGljJTIwaGVyYnN8ZW58MHx8MHx8fDA%3D');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 100px 0;
            position: relative;
            overflow: hidden;
        }
        
        .hero-bg::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url("data:image/svg+xml,%3Csvg width='200' height='200' viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M66.2,-23.4C76.4,-2.5,68.5,27.7,49.5,43.9C30.5,60.1,0.5,62.4,-21.9,51.4C-44.2,40.5,-58,16.4,-56.4,-6.9C-54.9,-30.2,-38.1,-52.6,-15.2,-60.2C7.8,-67.9,36,-60.8,66.2,-23.4Z' transform='translate(100 100) scale(1.2)' fill='%238a9b69' fill-opacity='0.1'/%3E%3C/svg%3E");
            background-size: 400px;
            opacity: 0.3;
        }
        
        .module-card {
            border-radius: 15px;
            overflow: hidden;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.1);
            transition: transform 0.4s, box-shadow 0.4s;
            height: 100%;
            border: none;
            background: white;
        }
        
        .module-card:hover {
            transform: translateY(-15px);
            box-shadow: 0 20px 40px rgba(45, 90, 39, 0.15);
        }
        
        .module-header {
            padding: 25px;
            color: white;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .module-header::before {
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
        
        .module-body {
            padding: 25px;
            background: white;
        }
        
        .farmer-bg { 
            background: linear-gradient(135deg, #2d5a27, #4a7c59);
        }
        
        .lab-bg { 
            background: linear-gradient(135deg, #4a7c59, #8a9b69);
        }
        
        .processing-bg { 
            background: linear-gradient(135deg, #8a9b69, #a8b897);
        }
        
        .manufacturer-bg { 
            background: linear-gradient(135deg, #8b7355, #b8a287);
        }
        
        .admin-bg { 
            background: linear-gradient(135deg, #1a3c16, #2d5a27);
        }
        
        .herb-icon {
            font-size: 45px;
            margin-bottom: 15px;
            display: inline-block;
            position: relative;
            z-index: 1;
        }
        
        .herb-icon::after {
            content: '';
            position: absolute;
            width: 60px;
            height: 60px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            z-index: -1;
        }
        
        .feature-icon {
            font-size: 20px;
            color: #2d5a27;
            margin-right: 10px;
            background: #e8f5e9;
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }
        
        .timeline {
            position: relative;
            padding: 20px 0;
        }
        
        .timeline:before {
            content: '';
            position: absolute;
            left: 50%;
            top: 0;
            bottom: 0;
            width: 4px;
            background: linear-gradient(to bottom, #2d5a27, #8a9b69);
            transform: translateX(-50%);
            border-radius: 2px;
        }
        
        .timeline-item {
            margin-bottom: 50px;
            position: relative;
        }
        
        .timeline-content {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(45, 90, 39, 0.1);
            border-left: 4px solid #2d5a27;
        }
        
        .timeline-number {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: #2d5a27;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 18px;
            margin: 0 auto;
            position: relative;
            z-index: 2;
            border: 4px solid #f9fdf8;
        }
        
        .leaf-decoration {
            position: absolute;
            width: 100px;
            height: 100px;
            opacity: 0.1;
            z-index: 0;
        }
        
        .leaf-1 {
            top: 10%;
            left: 5%;
            transform: rotate(45deg);
        }
        
        .leaf-2 {
            bottom: 15%;
            right: 8%;
            transform: rotate(-20deg);
        }
        
        .btn-primary {
            background-color: #2d5a27;
            border-color: #2d5a27;
            padding: 12px 30px;
            border-radius: 30px;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .btn-primary:hover {
            background-color: #1a3c16;
            border-color: #1a3c16;
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(45, 90, 39, 0.2);
        }
        
        .btn-outline-light {
            border-radius: 30px;
            padding: 12px 30px;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .btn-outline-light:hover {
            background-color: rgba(255, 255, 255, 0.2);
            transform: translateY(-3px);
        }
        
        .navbar {
            background-color: white;
            box-shadow: 0 5px 20px rgba(45, 90, 39, 0.1);
            padding: 15px 0;
        }
        
        .navbar-brand h2 {
           color: #1a3c16;
            font-weight: 700;
        }
        .brand-herb {
    color: #2d5a27 !important; /* GREEN */
    font-weight: 700;
}

.brand-trace {
    color: #ff3b3b !important;
}

        
        .navbar-brand h2 em {
            color: #8a9b69;
            font-style: normal;
        }
        
        .navbar-brand small {
            color: #4a7c59;
            font-size: 12px;
            display: block;
            margin-top: -5px;
        }
        
        .nav-link {
            color: #2d5a27 !important;
            font-weight: 500;
            margin: 0 5px;
            border-radius: 20px;
            padding: 8px 20px !important;
            transition: all 0.3s;
        }
        
        .nav-link:hover, .nav-link.active {
            background-color: #e8f5e9;
            color: #1a3c16 !important;
        }
        
        .section-heading h2 {
            color: #2d5a27;
            position: relative;
            display: inline-block;
            padding-bottom: 15px;
        }
        
        .section-heading h2::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: linear-gradient(to right, #2d5a27, #8a9b69);
            border-radius: 2px;
        }
        
        .benefit-card {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.1);
            height: 100%;
            transition: transform 0.3s;
            border-top: 4px solid #2d5a27;
        }
        
        .benefit-card:hover {
            transform: translateY(-10px);
        }
        
        .benefit-icon {
            font-size: 40px;
            color: #2d5a27;
            margin-bottom: 20px;
            display: inline-block;
        }
        
        .blockchain-badge {
            background: linear-gradient(45deg, #2d5a27, #8a9b69);
            color: white;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
            margin-bottom: 10px;
        }
        
        footer {
            background-color: #2d5a27;
            color: white;
            padding: 40px 0;
        }
        
        @media (max-width: 768px) {
            .timeline:before {
                left: 20px;
            }
            .timeline-content {
                margin-left: 40px;
            }
            .hero-bg {
                padding: 60px 0;
            }
        }
        
        .leaf-design {
            position: absolute;
            opacity: 0.05;
            z-index: 0;
            pointer-events: none;
        }
        
        .leaf-design-1 {
            top: 10%;
            right: 5%;
            width: 150px;
            height: 150px;
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
            background-size: contain;
        }
        
        .leaf-design-2 {
            bottom: 20%;
            left: 3%;
            width: 100px;
            height: 100px;
            transform: rotate(120deg);
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
            background-size: contain;
        }
    </style>
</head>

<body class="leaf-pattern">
    <!-- Leaf Decorations -->
    <div class="leaf-design leaf-design-1"></div>
    <div class="leaf-design leaf-design-2"></div>
    
    <!-- Header -->
    <header class="">
      <nav class="navbar navbar-expand-lg">
        <div class="container">
	          <a class="navbar-brand" href="index.jsp">
	              <h2>
	  					<span class="brand-herb">AyurTraceQR</span>
	  					
				</h2>
	
	              <small>Ayurvedic Herb Supply Chain with Blockchain</small>
	          </a>
          <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarResponsive" aria-controls="navbarResponsive" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
          </button>
          <div class="collapse navbar-collapse" id="navbarResponsive">
            <ul class="navbar-nav ml-auto">
              <li class="nav-item active">
                <a class="nav-link" href="index.jsp">Home
                  <span class="sr-only">(current)</span>
                </a>
              </li> 
              <li class="nav-item">
                <a class="nav-link" href="farmerreg.jsp">Farmer</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="labreg.jsp">Laboratory</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="processreg.jsp">Processing</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="customerreg.jsp">Manufacturer</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="adminlogin.jsp">Admin</a>
              </li>
            </ul>
          </div>
        </div>
      </nav>
    </header>

    <!-- Hero Section -->
    <div class="hero-bg">
        <div class="container">
            <div class="row">
                <div class="col-md-10 mx-auto text-center">
                    <h1 class="display-4 mb-4">Immutable Traceability for Ayurvedic Herbs</h1>
                    <p class="lead mb-4">A blockchain-based system ensuring authenticity, sustainability, and quality from farm to formulation. Track every herb's journey with geo-tagging and QR code verification.</p>
                    <a href="#modules" class="btn btn-primary btn-lg mr-3">Explore Modules</a>
                    <a href="customerreg.jsp" class="btn btn-outline-light btn-lg">Scan Herb QR</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Modules Section -->
    <div class="latest-products" id="modules">
      <div class="container">
        <div class="row">
          <div class="col-md-12">
            <div class="section-heading text-center">
              <h2>Ayurvedic Supply Chain Modules</h2>
              <p>Five integrated modules for complete herb traceability and sustainability</p>
            </div>
          </div>
          
          <!-- Farmer Module -->
          <div class="col-md-4">
            <div class="module-card">
                <div class="module-header farmer-bg">
                    <div class="herb-icon">
                        <i class="fas fa-seedling"></i>
                    </div>
                    <h4>Farmer / Collector</h4>
                    <p>Origin & Sustainable Harvesting</p>
                    <span class="blockchain-badge">Geo-tagged Collection</span>
                </div>
                <div class="module-body">
                    <p>Register herbs with GPS-tagged collection events, harvest dates, and sustainability data. Generate unique QR codes for each batch to begin the traceability journey.</p>
                    <ul class="list-unstyled">
                        <li><i class="fas fa-check feature-icon"></i> GPS-tagged Harvest Records</li>
                        <li><i class="fas fa-check feature-icon"></i> Sustainable Collection Proof</li>
                        <li><i class="fas fa-check feature-icon"></i> QR Code Generation</li>
                        <li><i class="fas fa-check feature-icon"></i> Wild Collection Documentation</li>
                    </ul>
                    <a href="farmerhome.jsp" class="btn btn-outline-primary btn-block">Access Module</a>
                </div>
            </div>
          </div>
          
          <!-- Lab Module -->
          <div class="col-md-4">
            <div class="module-card">
                <div class="module-header lab-bg">
                    <div class="herb-icon">
                        <i class="fas fa-flask"></i>
                    </div>
                    <h4>Laboratory</h4>
                    <p>Quality Testing & Authentication</p>
                    <span class="blockchain-badge">Smart Contract Validation</span>
                </div>
                <div class="module-body">
                    <p>Receive herb samples, conduct quality tests, authenticate species, and update blockchain with lab certificates. Smart contracts validate against Ayurvedic standards.</p>
                    <ul class="list-unstyled">
                        <li><i class="fas fa-check feature-icon"></i> Adulteration Detection</li>
                        <li><i class="fas fa-check feature-icon"></i> Species Authentication</li>
                        <li><i class="fas fa-check feature-icon"></i> Quality Certification</li>
                        <li><i class="fas fa-check feature-icon"></i> Blockchain Lab Records</li>
                    </ul>
                    <a href="lablog.jsp" class="btn btn-outline-success btn-block">Access Module</a>
                </div>
            </div>
          </div>
          
          <!-- Processing Module -->
          <div class="col-md-4">
            <div class="module-card">
                <div class="module-header processing-bg">
                    <div class="herb-icon">
                        <i class="fas fa-mortar-pestle"></i>
                    </div>
                    <h4>Processing Unit</h4>
                    <p>Cleaning, Drying & Preparation</p>
                    <span class="blockchain-badge">Immutable Process Records</span>
                </div>
                <div class="module-body">
                    <p>Process raw herbs with proper Ayurvedic methods. Update blockchain with processing parameters, drying conditions, and preparation details.</p>
                    <ul class="list-unstyled">
                        <li><i class="fas fa-check feature-icon"></i> Traditional Processing Logs</li>
                        <li><i class="fas fa-check feature-icon"></i> Quality Preservation Records</li>
                        <li><i class="fas fa-check feature-icon"></i> Batch Processing Details</li>
                        <li><i class="fas fa-check feature-icon"></i> Storage Condition Tracking</li>
                    </ul>
                    <a href="processinglog.jsp" class="btn btn-outline-warning btn-block">Access Module</a>
                </div>
            </div>
          </div>
          
          <!-- Manufacturer Module -->
          <div class="col-md-6">
            <div class="module-card">
                <div class="module-header manufacturer-bg">
                    <div class="herb-icon">
                        <i class="fas fa-industry"></i>
                    </div>
                    <h4>Manufacturer</h4>
                    <p>Formulation & Packaging</p>
                    <span class="blockchain-badge">QR Code Serialization</span>
                </div>
                <div class="module-body">
                    <p>Formulate herbs into finished products with proper ratios. Generate serialized QR codes for each package with complete provenance data.</p>
                    <ul class="list-unstyled">
                        <li><i class="fas fa-check feature-icon"></i> Formulation Records</li>
                        <li><i class="fas fa-check feature-icon"></i> Batch Combination Tracking</li>
                        <li><i class="fas fa-check feature-icon"></i> Packaging & Serialization</li>
                        <li><i class="fas fa-check feature-icon"></i> Finished Product QR Codes</li>
                    </ul>
                    <a href="manufacturerlog.jsp" class="btn btn-outline-info btn-block">Access Module</a>
                </div>
            </div>
          </div>
          
          <!-- Admin Module -->
          <div class="col-md-6">
            <div class="module-card">
                <div class="module-header admin-bg">
                    <div class="herb-icon">
                        <i class="fas fa-user-shield"></i>
                    </div>
                    <h4>Admin</h4>
                    <p>System & Sustainability Oversight</p>
                    <span class="blockchain-badge">Permissioned Network</span>
                </div>
                <div class="module-body">
                    <p>Monitor all supply chain transactions, validate sustainability claims, manage certifications, and ensure compliance with Ayurvedic standards.</p>
                    <ul class="list-unstyled">
                        <li><i class="fas fa-check feature-icon"></i> Supply Chain Analytics</li>
                        <li><i class="fas fa-check feature-icon"></i> Sustainability Verification</li>
                        <li><i class="fas fa-check feature-icon"></i> Regulatory Compliance</li>
                        <li><i class="fas fa-check feature-icon"></i> Blockchain Network Management</li>
                    </ul>
                    <a href="adminlogin.jsp" class="btn btn-outline-danger btn-block">Access Module</a>
                </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- How It Works Section -->
    <div class="best-features">
      <div class="container">
        <div class="row">
          <div class="col-md-12">
            <div class="section-heading text-center">
              <h2>Blockchain Traceability Journey</h2>
              <p>From Sustainable Harvest to Authentic Ayurvedic Product</p>
            </div>
          </div>
          
          <div class="col-md-12">
            <div class="timeline">
              <!-- Step 1 -->
              <div class="timeline-item">
                <div class="row align-items-center">
                  <div class="col-md-5">
                    <div class="timeline-content">
                      <h4><i class="fas fa-map-marker-alt text-primary mr-2"></i> Geo-tagged Harvesting</h4>
                      <p>Farmers and wild collectors record herb collection with GPS coordinates, harvest time, and sustainable practices. IoT devices capture environmental data even in remote areas via SMS-over-blockchain gateways.</p>
                      <span class="badge badge-success">FHIR: CollectionEvent Bundle</span>
                    </div>
                  </div>
                  <div class="col-md-2 text-center">
                    <div class="timeline-number">1</div>
                  </div>
                  <div class="col-md-5"></div>
                </div>
              </div>
              
              <!-- Step 2 -->
              <div class="timeline-item">
                <div class="row align-items-center">
                  <div class="col-md-5"></div>
                  <div class="col-md-2 text-center">
                    <div class="timeline-number">2</div>
                  </div>
                  <div class="col-md-5">
                    <div class="timeline-content">
                      <h4><i class="fas fa-clipboard-check text-success mr-2"></i> Laboratory Authentication</h4>
                      <p>Labs conduct species verification, adulteration detection, and quality testing. Smart contracts validate against Ayurvedic pharmacopoeia standards. Results are immutably recorded on the blockchain.</p>
                      <span class="badge badge-success">FHIR: QualityTest Bundle</span>
                    </div>
                  </div>
                </div>
              </div>
              
              <!-- Step 3 -->
              <div class="timeline-item">
                <div class="row align-items-center">
                  <div class="col-md-5">
                    <div class="timeline-content">
                      <h4><i class="fas fa-mortar-pestle text-warning mr-2"></i> Traditional Processing</h4>
                      <p>Herbs undergo proper Ayurvedic processing methods (cleaning, drying, powdering). Processing parameters, time, and conditions are recorded on blockchain to ensure traditional integrity.</p>
                      <span class="badge badge-success">FHIR: ProcessingStep Bundle</span>
                    </div>
                  </div>
                  <div class="col-md-2 text-center">
                    <div class="timeline-number">3</div>
                  </div>
                  <div class="col-md-5"></div>
                </div>
              </div>
              
              <!-- Step 4 -->
              <div class="timeline-item">
                <div class="row align-items-center">
                  <div class="col-md-5"></div>
                  <div class="col-md-2 text-center">
                    <div class="timeline-number">4</div>
                  </div>
                  <div class="col-md-5">
                    <div class="timeline-content">
                      <h4><i class="fas fa-prescription-bottle-alt text-info mr-2"></i> Formulation & Packaging</h4>
                      <p>Manufacturers combine herb batches into formulations. Each product package receives a unique, serialized QR code linked to the blockchain provenance data.</p>
                      <span class="badge badge-success">Serialized QR Generation</span>
                    </div>
                  </div>
                </div>
              </div>
              
              <!-- Step 5 -->
              <div class="timeline-item">
                <div class="row align-items-center">
                  <div class="col-md-5">
                    <div class="timeline-content">
                      <h4><i class="fas fa-mobile-alt text-primary mr-2"></i> Consumer Verification</h4>
                      <p>Customers scan QR codes to view complete herb journey: farm origin, lab certificates, processing details, and formulation parameters. Builds trust and supports ethical consumption.</p>
                      <span class="badge badge-success">Provenance Transparency</span>
                    </div>
                  </div>
                  <div class="col-md-2 text-center">
                    <div class="timeline-number">5</div>
                  </div>
                  <div class="col-md-5"></div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Benefits Section -->
    <div class="call-to-action">
      <div class="container">
        <div class="row">
          <div class="col-md-12">
            <div class="inner-content">
              <div class="section-heading text-center mb-5">
                <h2>System Benefits for Ayurvedic Supply Chain</h2>
                <p>Addressing critical challenges in herb authenticity and sustainability</p>
              </div>
              
              <div class="row">
                <div class="col-md-4 mb-4">
                  <div class="benefit-card">
                    <div class="benefit-icon">
                      <i class="fas fa-shield-alt"></i>
                    </div>
                    <h4>Authenticity Assurance</h4>
                    <p>Prevents mislabeling and adulteration through immutable blockchain records and species verification at laboratory stage.</p>
                  </div>
                </div>
                
                <div class="col-md-4 mb-4">
                  <div class="benefit-card">
                    <div class="benefit-icon">
                      <i class="fas fa-leaf"></i>
                    </div>
                    <h4>Sustainability Tracking</h4>
                    <p>Monitors wild collection practices and ensures compliance with sustainable harvesting guidelines through geo-tagged collection events.</p>
                  </div>
                </div>
                
                <div class="col-md-4 mb-4">
                  <div class="benefit-card">
                    <div class="benefit-icon">
                      <i class="fas fa-eye"></i>
                    </div>
                    <h4>End-to-End Transparency</h4>
                    <p>Provides complete visibility from farm to formulation, addressing geographic provenance opacity in traditional supply chains.</p>
                  </div>
                </div>
                
                <div class="col-md-4 mb-4">
                  <div class="benefit-card">
                    <div class="benefit-icon">
                      <i class="fas fa-bolt"></i>
                    </div>
                    <h4>Operational Efficiency</h4>
                    <p>Streamlines certification for export, simplifies audit trails, and enables rapid recall management through digital tracking.</p>
                  </div>
                </div>
                
                <div class="col-md-4 mb-4">
                  <div class="benefit-card">
                    <div class="benefit-icon">
                      <i class="fas fa-users"></i>
                    </div>
                    <h4>Consumer Trust</h4>
                    <p>Builds confidence through verifiable provenance, enabling premium pricing for sustainably-sourced authentic herbs.</p>
                  </div>
                </div>
                
                <div class="col-md-4 mb-4">
                  <div class="benefit-card">
                    <div class="benefit-icon">
                      <i class="fas fa-database"></i>
                    </div>
                    <h4>Data-Driven Insights</h4>
                    <p>Analytics on consumer scans feed into demand forecasting, connecting consumer assurance with supply-chain optimization.</p>
                  </div>
                </div>
              </div>
              
              <div class="row mt-5">
                <div class="col-md-8">
                  <h4>Ready to Transform Your Ayurvedic Supply Chain?</h4>
                  <p class="mt-3">Join our blockchain-based traceability system to ensure herb authenticity, support sustainable practices, and build consumer trust with complete transparency.</p>
                </div>
                <div class="col-md-4 text-right">
                  <a href="farmerreg.jsp" class="btn btn-primary btn-lg">Get Started Today</a>
                  <a href="adminlogin.jsp" class="btn btn-outline-primary btn-lg mt-2">Admin Login</a>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Footer -->
    <footer>
      <div class="container">
        <div class="row">
          <div class="col-md-12">
            <div class="inner-content text-center">
              <h4>HerbTRACE - Ayurvedic Supply Chain Management</h4>
              <p>Blockchain-based traceability system for authentic, sustainable Ayurvedic herbs</p>
              <p class="mt-3">
                <i class="fas fa-map-marker-alt mr-2"></i> Geo-tagged Collection | 
                <i class="fas fa-qrcode mx-2"></i> QR Code Verification | 
                <i class="fas fa-link mx-2"></i> Hyperledger Fabric | 
                <i class="fas fa-certificate mx-2"></i> Sustainability Certified
              </p>
            </div>
          </div>
        </div>
      </div>
    </footer>

    <!-- Scripts -->
    <script src="vendor/jquery/jquery.min.js"></script>
    <script src="vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
    <script src="assets/js/custom.js"></script>
    <script src="assets/js/owl.js"></script>
    <script src="assets/js/slick.js"></script>
    <script src="assets/js/isotope.js"></script>
    <script src="assets/js/accordions.js"></script>

    <script>
      // Smooth scrolling for anchor links
      document.querySelectorAll('a[href^="#"]').forEach(anchor => {
          anchor.addEventListener('click', function (e) {
              e.preventDefault();
              const target = document.querySelector(this.getAttribute('href'));
              if(target) {
                  target.scrollIntoView({
                      behavior: 'smooth'
                  });
              }
          });
      });
      
      // Add animation to module cards on scroll
      window.addEventListener('scroll', function() {
          const cards = document.querySelectorAll('.module-card');
          cards.forEach(card => {
              const cardPosition = card.getBoundingClientRect().top;
              const screenPosition = window.innerHeight / 1.2;
              
              if(cardPosition < screenPosition) {
                  card.style.opacity = '1';
                  card.style.transform = 'translateY(0)';
              }
          });
      });
      
      // Initialize cards with hidden state
      document.querySelectorAll('.module-card').forEach(card => {
          card.style.opacity = '0';
          card.style.transform = 'translateY(20px)';
          card.style.transition = 'opacity 0.5s, transform 0.5s';
      });
    </script>

  </body>
</html>