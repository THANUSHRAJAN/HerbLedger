<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="DBcon.dbconn" %>
<%@ page import="java.sql.ResultSet" %>

<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("email") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
    
    String productId = request.getParameter("PUID");
    if (productId == null || productId.trim().isEmpty()) {
        response.sendRedirect("distributedproducts.jsp");
        return;
    }
    
    
    String productName = "";
    String quantity = "";
    String category = "";
    String vehicleName = "";
    String vehicleNumber = "";
    String carriedQuantity = "";
    String source = "";
    String destination = "";
    String imageBase64 = "";
    
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    
    try {
        con = dbconn.create();
        String query = "SELECT * FROM `tracechain`.`products` WHERE product_uniqueid = ?";
        ps = con.prepareStatement(query);
        ps.setString(1, productId);
        rs = ps.executeQuery();
        
        if (rs.next()) {
            productName = rs.getString(2);
            quantity = rs.getString(3);
            category = rs.getString(4);
            vehicleName = rs.getString("vehicle_name");
            vehicleNumber = rs.getString("vehicle_number");
            carriedQuantity = rs.getString("carried_quantity");
            source = rs.getString("source");
            destination = rs.getString("destination");
            
            
            Blob blob = rs.getBlob("file");
            if (blob != null) {
                byte[] imageBytes = blob.getBytes(1, (int) blob.length());
                imageBase64 = Base64.getEncoder().encodeToString(imageBytes);
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (con != null) con.close(); } catch (Exception e) {}
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Add Retailer Information | SCM Distributor</title>
    
  
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        :root {
            --primary-color: #1a237e;
            --secondary-color: #3f51b5;
            --accent-color: #4caf50;
            --warning-color: #ff9800;
            --danger-color: #f44336;
            --light-color: #e8eaf6;
            --dark-color: #0d1b3e;
            --gradient-bg: linear-gradient(135deg, #3f51b5, #1a237e);
            --gradient-secondary: linear-gradient(135deg, #4caf50, #2e7d32);
            --gradient-warning: linear-gradient(135deg, #ff9800, #ff5722);
            --gradient-danger: linear-gradient(135deg, #f44336, #d32f2f);
            --card-shadow: 0 6px 20px rgba(26, 35, 126, 0.1);
            --hover-shadow: 0 15px 30px rgba(26, 35, 126, 0.15);
        }

        body {
            background: linear-gradient(135deg, #f5f7ff 0%, #e3e8ff 100%);
            color: #333;
            min-height: 100vh;
        }

       
        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 2rem;
        }

       
        .page-header {
            background: var(--gradient-bg);
            border-radius: 20px;
            padding: 2rem 2.5rem;
            color: white;
            margin-bottom: 2rem;
            position: relative;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(26, 35, 126, 0.2);
        }

        .page-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: var(--gradient-secondary);
        }

        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: relative;
            z-index: 1;
        }

        .header-text h1 {
            font-size: 2.2rem;
            margin-bottom: 0.8rem;
            font-weight: 700;
        }

        .header-text p {
            opacity: 0.9;
            font-size: 1.1rem;
        }

        .back-btn {
            padding: 0.8rem 1.5rem;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
            backdrop-filter: blur(10px);
        }

        .back-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            border-color: rgba(255, 255, 255, 0.5);
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(255, 255, 255, 0.1);
        }

       
        .content-wrapper {
            display: grid;
            grid-template-columns: 1fr 1.5fr;
            gap: 30px;
            margin-bottom: 2rem;
        }

        @media (max-width: 1200px) {
            .content-wrapper {
                grid-template-columns: 1fr;
            }
        }

       
        .product-info-card {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: var(--card-shadow);
            border-top: 5px solid var(--secondary-color);
            height: fit-content;
        }

        .product-image-container {
            text-align: center;
            margin-bottom: 2rem;
        }

        .product-image {
            width: 200px;
            height: 200px;
            object-fit: cover;
            border-radius: 15px;
            border: 3px solid var(--secondary-color);
            box-shadow: 0 5px 15px rgba(63, 81, 181, 0.2);
        }

        .info-section {
            margin-bottom: 1.5rem;
        }

        .info-section h3 {
            color: var(--primary-color);
            font-size: 1.3rem;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 10px;
            padding-bottom: 10px;
            border-bottom: 2px solid var(--light-color);
        }

        .info-grid {
            display: grid;
            gap: 1rem;
        }

        .info-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid var(--light-color);
        }

        .info-label {
            color: #666;
            font-size: 0.95rem;
            font-weight: 500;
        }

        .info-value {
            color: var(--primary-color);
            font-size: 1rem;
            font-weight: 500;
        }

        .status-badge {
            display: inline-block;
            padding: 6px 12px;
            background: rgba(76, 175, 80, 0.1);
            color: var(--accent-color);
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
            border: 1px solid rgba(76, 175, 80, 0.3);
        }

       
        .qr-section {
            background: var(--gradient-bg);
            color: white;
            border-radius: 15px;
            padding: 1.5rem;
            text-align: center;
            margin-top: 2rem;
        }

        .qr-container {
            width: 120px;
            height: 120px;
            background: white;
            border-radius: 10px;
            padding: 10px;
            margin: 0 auto 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .qr-container i {
            font-size: 3rem;
            color: var(--primary-color);
        }

        
        .form-section {
            background: white;
            border-radius: 20px;
            padding: 2.5rem;
            box-shadow: var(--card-shadow);
            border-top: 5px solid var(--accent-color);
        }

        .form-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .form-header h2 {
            color: var(--primary-color);
            font-size: 1.8rem;
            margin-bottom: 0.5rem;
        }

        .form-header p {
            color: #666;
        }

        
        form {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
        }

        .input-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .input-group label {
            color: #555;
            font-size: 0.95rem;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .input-group input,
        .input-group select,
        .input-group textarea {
            padding: 14px;
            background: #f8fafc;
            border: 2px solid #e0e6ed;
            border-radius: 10px;
            font-size: 1rem;
            color: #333;
            transition: all 0.3s ease;
        }

        .input-group input:focus,
        .input-group select:focus,
        .input-group textarea:focus {
            outline: none;
            border-color: var(--secondary-color);
            background: white;
            box-shadow: 0 0 0 3px rgba(63, 81, 181, 0.1);
        }

        .input-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.5rem;
        }

        @media (max-width: 768px) {
            .input-row {
                grid-template-columns: 1fr;
            }
        }

       
        .submit-btn {
            background: var(--gradient-secondary);
            color: white;
            border: none;
            padding: 16px;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            margin-top: 1rem;
            box-shadow: 0 4px 15px rgba(76, 175, 80, 0.2);
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(76, 175, 80, 0.3);
            background: linear-gradient(135deg, #43a047, #2e7d32);
        }

        .submit-btn:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

       
        .success-message {
            background: #e8f5e9;
            color: #2e7d32;
            padding: 1rem;
            border-radius: 10px;
            margin-bottom: 1.5rem;
            border: 1px solid #c8e6c9;
            text-align: center;
            display: none;
        }

        .error-message {
            background: #ffebee;
            color: #c62828;
            padding: 1rem;
            border-radius: 10px;
            margin-bottom: 1.5rem;
            border: 1px solid #ffcdd2;
            display: none;
        }

     
        .footer {
            background: var(--primary-color);
            color: white;
            padding: 1.5rem;
            text-align: center;
            border-radius: 15px;
            margin-top: 2rem;
            position: relative;
            overflow: hidden;
        }

        .footer::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: var(--gradient-secondary);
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

      
        @media (max-width: 992px) {
            .main-container {
                padding: 1.5rem;
            }
            
            .page-header {
                padding: 1.5rem;
            }
            
            .header-content {
                flex-direction: column;
                gap: 1.5rem;
                align-items: flex-start;
            }
            
            .back-btn {
                width: 100%;
                justify-content: center;
            }
        }

        @media (max-width: 768px) {
            .form-section {
                padding: 1.5rem;
            }
            
            .product-info-card {
                padding: 1.5rem;
            }
            
            .header-text h1 {
                font-size: 1.8rem;
            }
        }

        @media (max-width: 480px) {
            .main-container {
                padding: 1rem;
            }
            
            .product-image {
                width: 150px;
                height: 150px;
            }
        }

      
        .loading-spinner {
            display: inline-block;
            width: 20px;
            height: 20px;
            border: 3px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            border-top-color: white;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

      
        .error-input {
            border-color: var(--danger-color) !important;
            background: #ffebee !important;
        }

        .success-input {
            border-color: var(--accent-color) !important;
            background: #f1f8e9 !important;
        }
    </style>
</head>
<body>
    <div class="main-container fade-in">
      
        <div class="page-header">
            <div class="header-content">
                <div class="header-text">
                    <h1><i class="fas fa-store"></i> Add Retailer Information</h1>
                    <p>Enter retailer details for product: <strong><%= productName %></strong></p>
                </div>
                <a href="forwardtoretailer.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i>
                    Back to Products
                </a>
            </div>
        </div>

       
        <div class="success-message" id="successMessage">
            <i class="fas fa-check-circle"></i>
            <p>Retailer information submitted successfully!</p>
        </div>

       
        <div class="error-message" id="errorMessage">
            <i class="fas fa-exclamation-triangle"></i>
            <p id="errorText"></p>
        </div>

       
        <div class="content-wrapper">
           
            <div class="left-column">
                <div class="product-info-card">
                    <div class="product-image-container">
                        <% if (!imageBase64.isEmpty()) { %>
                            <img src="data:image/jpeg;base64,<%= imageBase64 %>" 
                                 class="product-image" 
                                 alt="<%= productName %>"
                                 onerror="this.src='https://images.unsplash.com/photo-1505740420928-5e560c06d30e?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'">
                        <% } else { %>
                            <img src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
                                 class="product-image" 
                                 alt="No image">
                        <% } %>
                    </div>

                    <div class="info-section">
                        <h3><i class="fas fa-info-circle"></i> Product Details</h3>
                        <div class="info-grid">
                           
                            <div class="info-item">
                                <span class="info-label">Product ID:</span>
                                <span class="info-value"><%= productId %></span>
                            </div>
                            
                            <div class="info-item">
                                <span class="info-label">Status:</span>
                                <span class="info-value"><span class="status-badge">Ready for Retailer</span></span>
                            </div>
                        </div>
                    </div>

                   

                   
                </div>
            </div>

            
            <div class="right-column">
                <div class="form-section">
                    <div class="form-header">
                        <h2><i class="fas fa-user-plus"></i> Retailer Information</h2>
                        <p>Fill in the retailer details to complete the distribution process</p>
                    </div>

                    <form action="retailing" method="post" id="retailerForm">
                        <input type="hidden" name="productId" value="<%= productId %>">

                        <div class="input-row">
                            <div class="input-group">
                                <label for="retailerName"><i class="fas fa-user"></i> Retailer Name *</label>
                                <input type="text" id="retailerName" name="retailerName" placeholder="Enter retailer's full name" required>
                            </div>
                            
                            <div class="input-group">
                                <label for="retailerShopName"><i class="fas fa-store"></i> Shop Name *</label>
                                <input type="text" id="retailerShopName" name="retailerShopName" placeholder="Enter shop/store name" required>
                            </div>
                        </div>

                        <div class="input-row">
                            <div class="input-group">
                                <label for="retailerEmail"><i class="fas fa-envelope"></i> Email Address</label>
                                <input type="email" id="retailerEmail" name="retailerEmail" placeholder="retailer@example.com">
                            </div>
                            
                            <div class="input-group">
                                <label for="retailerPhone"><i class="fas fa-phone"></i> Phone Number *</label>
                                <input type="tel" id="retailerPhone" name="retailerPhone" placeholder="+91 9876543210" required>
                            </div>
                        </div>


                        <div class="input-group">
                            <label for="additionalNotes"><i class="fas fa-sticky-note"></i> Additional Notes</label>
                            <textarea id="additionalNotes" name="additionalNotes" rows="3" placeholder="Any special instructions, quality notes, or remarks..."></textarea>
                        </div>

                        <button type="submit" class="submit-btn" id="submitBtn">
                            <i class="fas fa-paper-plane"></i>
                            Submit Retailer Information
                        </button>
                    </form>
                </div>
            </div>
        </div>

        
        <div class="footer">
            <p>Distributor Module | Retailer Information Management</p>
            <p>Supply Chain Management System</p>
        </div>
    </div>

    <script>
        
       
       

       
        function validateForm() {
            const requiredFields = [
                'retailerName',
                'retailerShopName',
                'retailerPhone',
                
            ];

            let isValid = true;
            const errorMessages = [];

            
            requiredFields.forEach(fieldId => {
                const field = document.getElementById(fieldId);
                if (!validateField(field)) {
                    isValid = false;
                    const label = field.parentElement.querySelector('label').textContent.replace('*', '').trim();
                    errorMessages.push(`${label} is invalid or incomplete`);
                }
            });

            if (!isValid) {
                showError(errorMessages.join('<br>'));
                return false;
            }

            return true;
        }

       
       
    </script>
</body>
</html>