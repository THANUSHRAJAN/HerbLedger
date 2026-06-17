<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>HerbTRACE - Harvest Entry</title>

<!-- Bootstrap CDN -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<!-- Poppins Font -->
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
    }
    
    * {
        font-family: 'Poppins', sans-serif;
    }
    
    body {
        background: linear-gradient(rgba(232, 245, 233, 0.9), rgba(232, 245, 233, 0.7)), 
                    url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
        min-height: 100vh;
        padding-top: 20px;
        padding-bottom: 40px;
    }
    
    .page-header {
        text-align: center;
        margin-bottom: 40px;
        position: relative;
    }
    
    .page-header h1 {
        color: var(--dark-green);
        font-weight: 700;
        font-size: 2.8rem;
        margin-bottom: 10px;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
    }
    
    .page-header p {
        color: var(--secondary-green);
        font-size: 1.1rem;
        max-width: 700px;
        margin: 0 auto;
        line-height: 1.6;
    }
    
    .header-icon {
        background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
        width: 80px;
        height: 80px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 25px;
        color: white;
        font-size: 32px;
        box-shadow: 0 8px 20px rgba(45, 90, 39, 0.3);
        border: 4px solid rgba(255, 255, 255, 0.3);
    }
    
    .card {
        margin-top: 20px;
        border-radius: 20px;
        box-shadow: 0 15px 35px rgba(45, 90, 39, 0.15);
        border: none;
        overflow: hidden;
    }
    
    .card-header {
        background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
        color: white;
        padding: 25px;
        text-align: center;
        position: relative;
        overflow: hidden;
    }
    
    .card-header::before {
        content: '';
        position: absolute;
        top: -50%;
        left: -50%;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle, rgba(255,255,255,0.1) 1%, transparent 1%);
        background-size: 20px 20px;
        opacity: 0.3;
        pointer-events: none;
    }
    
    .card-header h3 {
        font-weight: 700;
        font-size: 1.8rem;
        margin: 0;
        position: relative;
        z-index: 1;
    }
    
    .card-header .subtitle {
        opacity: 0.9;
        font-size: 1rem;
        margin-top: 8px;
        position: relative;
        z-index: 1;
    }
    
    .card-body {
        padding: 35px;
        background-color: white;
    }
    
    .form-label {
        font-weight: 600;
        color: var(--dark-green);
        margin-bottom: 10px;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    
    .form-label i {
        color: var(--secondary-green);
        font-size: 16px;
    }
    
    .form-control, .form-select {
        padding: 14px 18px;
        border: 2px solid rgba(45, 90, 39, 0.15);
        border-radius: 12px;
        font-size: 15px;
        transition: all 0.3s;
        background-color: #f9fdf8;
    }
    
    .form-control:focus, .form-select:focus {
        border-color: var(--secondary-green);
        box-shadow: 0 0 0 0.25rem rgba(74, 124, 89, 0.25);
        background-color: white;
    }
    
    .form-control[readonly] {
        background-color: #f0f7ed;
        color: #666;
    }
    
    textarea.form-control {
        min-height: 120px;
    }
    
    .btn-location {
        background: linear-gradient(135deg, var(--light-green), var(--secondary-green));
        color: white;
        border: none;
        padding: 12px 25px;
        border-radius: 10px;
        font-weight: 600;
        transition: all 0.3s;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        width: 100%;
        margin-top: 10px;
    }
    
    .btn-location:hover {
        background: linear-gradient(135deg, var(--secondary-green), var(--primary-green));
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(74, 124, 89, 0.3);
    }
    
    .btn-submit {
        background: linear-gradient(135deg, var(--primary-green), var(--dark-green));
        color: white;
        border: none;
        padding: 16px 45px;
        border-radius: 12px;
        font-weight: 700;
        font-size: 1.1rem;
        transition: all 0.3s;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 12px;
        margin-top: 10px;
        width: 100%;
        letter-spacing: 1px;
    }
    
    .btn-submit:hover {
        background: linear-gradient(135deg, var(--dark-green), #153012);
        transform: translateY(-5px);
        box-shadow: 0 12px 25px rgba(45, 90, 39, 0.4);
    }
    
    .section-title {
        color: var(--primary-green);
        font-weight: 600;
        margin: 25px 0 15px;
        padding-bottom: 10px;
        border-bottom: 2px solid var(--leaf-light);
        font-size: 1.2rem;
        display: flex;
        align-items: center;
        gap: 10px;
    }
    
    .location-status {
        background: var(--leaf-light);
        border-radius: 10px;
        padding: 15px;
        margin-bottom: 20px;
        text-align: center;
        border-left: 4px solid var(--secondary-green);
    }
    
    .location-status i {
        color: var(--secondary-green);
        font-size: 20px;
        margin-right: 10px;
    }
    
    .file-upload-container {
        border: 2px dashed rgba(74, 124, 89, 0.4);
        border-radius: 12px;
        padding: 30px;
        text-align: center;
        background-color: #f9fdf8;
        cursor: pointer;
        transition: all 0.3s;
        margin-top: 10px;
    }
    
    .file-upload-container:hover {
        border-color: var(--secondary-green);
        background-color: rgba(74, 124, 89, 0.05);
    }
    
    .file-upload-container i {
        font-size: 48px;
        color: var(--light-green);
        margin-bottom: 15px;
    }
    
    .file-upload-container .file-text {
        color: var(--secondary-green);
        font-weight: 600;
        margin-bottom: 8px;
    }
    
    .file-upload-container .file-subtext {
        color: #666;
        font-size: 0.9rem;
    }
    
    input[type="file"] {
        display: none;
    }
    
    .row {
        margin-bottom: 15px;
    }
    
    .leaf-decoration {
        position: fixed;
        opacity: 0.05;
        z-index: 0;
        pointer-events: none;
    }
    
    .leaf-1 {
        top: 10%;
        right: 5%;
        width: 200px;
        height: 200px;
        transform: rotate(45deg);
        background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
        background-size: contain;
    }
    
    .leaf-2 {
        bottom: 10%;
        left: 5%;
        width: 150px;
        height: 150px;
        transform: rotate(-20deg);
        background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpath d='M50,10 C70,10 85,30 85,50 C85,70 70,90 50,90 C30,90 15,70 15,50 C15,30 30,10 50,10 Z' fill='%232d5a27'/%3E%3Cpath d='M50,20 C40,30 35,45 40,60 C45,75 60,80 70,70 C80,60 75,40 60,30 C55,25 50,20 50,20 Z' fill='%234a7c59'/%3E%3C/svg%3E");
        background-size: contain;
    }
    
    .back-button {
        position: absolute;
        top: 30px;
        left: 30px;
        background: rgba(45, 90, 39, 0.1);
        color: var(--primary-green);
        border: none;
        border-radius: 10px;
        padding: 10px 20px;
        font-weight: 600;
        transition: all 0.3s;
        text-decoration: none;
        display: inline-flex;
        align-items: center;
        gap: 8px;
    }
    
    .back-button:hover {
        background: rgba(45, 90, 39, 0.2);
        color: var(--dark-green);
        transform: translateY(-2px);
    }
    
    @media (max-width: 768px) {
        .page-header h1 {
            font-size: 2.2rem;
        }
        
        .card-body {
            padding: 25px 20px;
        }
        
        .header-icon {
            width: 70px;
            height: 70px;
            font-size: 28px;
        }
        
        .back-button {
            position: relative;
            top: 0;
            left: 0;
            margin-bottom: 20px;
            width: 100%;
            justify-content: center;
        }
    }
    
    .blockchain-badge {
        background: linear-gradient(45deg, var(--primary-green), var(--light-green));
        color: white;
        padding: 5px 15px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
        display: inline-block;
        margin-top: 10px;
    }
</style>

<script>
function getLocation() {
    if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(showPosition, showError, {
            enableHighAccuracy: true,
            timeout: 10000,
            maximumAge: 0
        });
    } else {
        alert("Geolocation is not supported by this browser.");
    }
}

function showPosition(position) {
    const lat = position.coords.latitude;
    const lng = position.coords.longitude;
    
    document.getElementById("latitude").value = lat.toFixed(6);
    document.getElementById("longitude").value = lng.toFixed(6);
    
    // Show success message
    document.getElementById("locationStatus").innerHTML = 
        `<i class="fas fa-check-circle"></i> Location captured successfully! Latitude: ${lat.toFixed(6)}, Longitude: ${lng.toFixed(6)}`;
    document.getElementById("locationStatus").style.borderLeftColor = "var(--secondary-green)";
    document.getElementById("locationStatus").style.backgroundColor = "#e8f5e9";
}

function showError(error) {
    let message = "Unable to fetch location. ";
    switch(error.code) {
        case error.PERMISSION_DENIED:
            message += "User denied the request for Geolocation.";
            break;
        case error.POSITION_UNAVAILABLE:
            message += "Location information is unavailable.";
            break;
        case error.TIMEOUT:
            message += "The request to get user location timed out.";
            break;
        case error.UNKNOWN_ERROR:
            message += "An unknown error occurred.";
            break;
    }
    alert(message);
}

function previewFileName() {
    const fileInput = document.getElementById('cropImage');
    const fileName = document.getElementById('fileName');
    
    if (fileInput.files.length > 0) {
        fileName.textContent = fileInput.files[0].name;
        fileName.style.color = "var(--secondary-green)";
    } else {
        fileName.textContent = "No file chosen";
        fileName.style.color = "#666";
    }
}

document.addEventListener('DOMContentLoaded', function() {
    // Set today's date as default harvest date
    const today = new Date().toISOString().split('T')[0];
    document.querySelector('input[name="harvest_date"]').value = today;
    
    // Set current time as default harvest time
    const now = new Date();
    const hours = now.getHours().toString().padStart(2, '0');
    const minutes = now.getMinutes().toString().padStart(2, '0');
    document.querySelector('input[name="harvest_time"]').value = `${hours}:${minutes}`;
});
</script>

</head>
<body>
    <!-- Leaf Decorations -->
    <div class="leaf-decoration leaf-1"></div>
    <div class="leaf-decoration leaf-2"></div>
    
    <!-- Back Button -->
    <a href="farmerhome.jsp" class="back-button">
        <i class="fas fa-arrow-left"></i> Back to Farmer Dashboard
    </a>

    <div class="container">
        <div class="page-header">
            <div class="header-icon">
                <i class="fas fa-seedling"></i>
            </div>
            <h1>Record Herb Collection</h1>
            <p>Document your sustainable herb harvest with GPS coordinates, collection details, and images. This data starts the blockchain traceability journey.</p>
            <span class="blockchain-badge">GPS-tagged Collection | Blockchain Entry</span>
        </div>

        <div class="row justify-content-center">
            <div class="col-md-10">
                <div class="card">
                    <div class="card-header">
                        <h3>Harvest Batch Entry</h3>
                        <div class="subtitle">Complete all fields to create a traceable herb batch</div>
                    </div>
                    
                    <div class="card-body">
                        <form action="addproduct" method="post" enctype="multipart/form-data">

                            
                            <div class="section-title">
                                <i class="fas fa-info-circle"></i> Basic Information
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">
                                        <i class="fas fa-barcode"></i> Batch ID
                                    </label>
                                    <input type="text" name="batch_id" class="form-control" required placeholder="Enter unique batch identifier">
                                </div>

                                <div class="col-md-6 mb-3">
    <label class="form-label">
        <i class="fas fa-leaf"></i> Herb Name
    </label>
    <select name="herb_name" class="form-select" required style="padding-right: 40px;">
        <option value="" selected disabled>Select an herb...</option>
        <option value="Ashwagandha">Ashwagandha</option>
        <option value="Yashtimadhu">Yashtimadhu</option>
        <option value="Shatavari">Shatavari</option>
        <option value="Amla">Amla</option>
        <option value="Giloy">Giloy</option>
    </select>
    <div style="position: absolute; right: 25px; top: 50%; transform: translateY(-50%); pointer-events: none; color: var(--secondary-green);">
        <i class="fas fa-chevron-down"></i>
    </div>
</div>
                            </div>

                            <!-- Farmer Information Section -->
                            <div class="section-title">
                                <i class="fas fa-user-farmer"></i> Farmer Information
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">
                                        <i class="fas fa-user"></i> Farmer Name
                                    </label>
                                    <input type="text" name="farmer_name" class="form-control" required placeholder="Enter full name">
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label class="form-label">
                                        <i class="fas fa-home"></i> Village Address
                                    </label>
                                    <textarea name="farmer_address" class="form-control" rows="2" required placeholder="Village, District, State"></textarea>
                                </div>
                            </div>

                            <!-- Location Information Section -->
                            <div class="section-title">
                                <i class="fas fa-map-marker-alt"></i> Collection Location
                            </div>
                            
                            <div class="location-status" id="locationStatus">
                                <i class="fas fa-map-pin"></i> Click "Get Live Location" to capture GPS coordinates
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">
                                        <i class="fas fa-globe-asia"></i> Latitude
                                    </label>
                                    <input type="text" id="latitude" name="latitude" class="form-control" readonly required placeholder="Waiting for location...">
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label class="form-label">
                                        <i class="fas fa-globe-asia"></i> Longitude
                                    </label>
                                    <input type="text" id="longitude" name="longitude" class="form-control" readonly required placeholder="Waiting for location...">
                                </div>
                            </div>

                            <div class="row mb-4">
                                <div class="col-md-12">
                                    <button type="button" onclick="getLocation()" class="btn-location">
                                        <i class="fas fa-crosshairs"></i> Get Live GPS Location
                                    </button>
                                </div>
                            </div>

                            <!-- Harvest Details Section -->
                            <div class="section-title">
                                <i class="fas fa-calendar-alt"></i> Harvest Details
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">
                                        <i class="fas fa-calendar"></i> Harvest Date
                                    </label>
                                    <input type="date" name="harvest_date" class="form-control" required>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label class="form-label">
                                        <i class="fas fa-clock"></i> Harvest Time
                                    </label>
                                    <input type="time" name="harvest_time" class="form-control" required>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">
                                        <i class="fas fa-weight-scale"></i> Harvest Quantity (Kg)
                                    </label>
                                    <input type="number" name="harvest_quantity" class="form-control" required placeholder="e.g., 10.5" step="0.1" min="0.1">
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label class="form-label">
                                        <i class="fas fa-clipboard-list"></i> Harvest Details
                                    </label>
                                    <textarea name="harvest_details" class="form-control" rows="2" placeholder="Collection method, plant part used, sustainability notes..."></textarea>
                                </div>
                            </div>

                            <!-- Image Upload Section -->
                            <div class="section-title">
                                <i class="fas fa-camera"></i> Herb Image
                            </div>
                            
                            <label class="form-label">Crop Image</label>
                            <div class="file-upload-container" onclick="document.getElementById('cropImage').click()">
                                <i class="fas fa-cloud-upload-alt"></i>
                                <div class="file-text" id="fileName">Click to upload herb image</div>
                                <div class="file-subtext">JPG, PNG, GIF formats. Max size: 5MB</div>
                                <input type="file" name="file" id="cropImage" class="form-control" accept="image/*" required onchange="previewFileName()">
                            </div>

                            <!-- Submit Button -->
                            <div class="text-center mt-5">
                                <button type="submit" class="btn-submit">
                                    <i class="fas fa-check-circle"></i> Submit Harvest to Blockchain
                                </button>
                                <p class="text-muted mt-3" style="font-size: 0.9rem;">
                                    <i class="fas fa-shield-alt"></i> This data will be immutably recorded on the blockchain for complete traceability
                                </p>
                            </div>

                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

</body>
</html>