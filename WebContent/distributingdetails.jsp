<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*,java.util.regex.*,java.net.URLDecoder" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Distribution Details | SCM</title>


<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style type="text/css">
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
        --light-color: #e8eaf6;
    }

    body {
        background: linear-gradient(135deg, #f5f7ff 0%, #e3e8ff 100%);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
    }

    .container {
        max-width: 1000px;
        width: 100%;
        background: white;
        border-radius: 20px;
        overflow: hidden;
        box-shadow: 0 15px 35px rgba(26, 35, 126, 0.2);
    }

    
    .header {
        background: linear-gradient(135deg, #3f51b5, #1a237e);
        color: white;
        padding: 30px;
        text-align: center;
        position: relative;
    }

    .back-btn {
        position: absolute;
        left: 30px;
        top: 50%;
        transform: translateY(-50%);
        background: rgba(255, 255, 255, 0.2);
        color: white;
        border: none;
        border-radius: 10px;
        padding: 10px 20px;
        font-size: 1rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        gap: 8px;
        text-decoration: none;
    }

    .back-btn:hover {
        background: rgba(255, 255, 255, 0.3);
    }

    .header h1 {
        font-size: 2.2rem;
        margin-bottom: 10px;
        font-weight: 700;
    }

    .header p {
        opacity: 0.9;
        font-size: 1.1rem;
    }

    
    .content-wrapper {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 30px;
        padding: 30px;
    }

    @media (max-width: 900px) {
        .content-wrapper {
            grid-template-columns: 1fr;
        }
    }

    
    .product-info {
        background: #f8f9ff;
        border-radius: 15px;
        padding: 25px;
        border-left: 5px solid var(--secondary-color);
    }

    .section-title {
        color: var(--primary-color);
        font-size: 1.5rem;
        margin-bottom: 20px;
        font-weight: 700;
        display: flex;
        align-items: center;
        gap: 10px;
        padding-bottom: 10px;
        border-bottom: 2px solid #e8eaf6;
    }

    
    .info-grid {
        display: grid;
        gap: 15px;
    }

    .info-item {
        background: white;
        padding: 15px;
        border-radius: 10px;
        border: 1px solid #e8eaf6;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .info-label {
        color: #666;
        font-size: 0.9rem;
        font-weight: 500;
    }

    .info-value {
        color: var(--primary-color);
        font-size: 1rem;
        font-weight: 600;
    }

   
    .details-section {
        background: #f8f9ff;
        border-radius: 15px;
        padding: 20px;
        margin-top: 20px;
        border-left: 5px solid var(--accent-color);
    }

    .details-title {
        color: var(--primary-color);
        font-size: 1.2rem;
        margin-bottom: 15px;
        font-weight: 600;
    }

   
    .form-section {
        background: white;
        border-radius: 15px;
        padding: 25px;
        border: 2px solid #e8eaf6;
    }

    
    form {
        display: flex;
        flex-direction: column;
        gap: 20px;
    }

    .input-group {
        display: flex;
        flex-direction: column;
        gap: 8px;
    }

    .input-group label {
        color: #555;
        font-size: 0.95rem;
        font-weight: 600;
    }

    .input-group input,
    .input-group textarea,
    .input-group select {
        padding: 12px;
        border: 2px solid #e0e6ed;
        border-radius: 8px;
        font-size: 1rem;
    }

    .input-row {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 15px;
    }

    @media (max-width: 768px) {
        .input-row {
            grid-template-columns: 1fr;
        }
    }

    
    .submit-btn {
        background: linear-gradient(135deg, #3f51b5, #1a237e);
        color: white;
        border: none;
        padding: 15px;
        border-radius: 10px;
        font-size: 1rem;
        font-weight: 600;
        cursor: pointer;
        margin-top: 10px;
    }

    
    .status-badge {
        display: inline-block;
        padding: 6px 12px;
        background: #e8f5e9;
        color: var(--accent-color);
        border-radius: 20px;
        font-size: 0.9rem;
        font-weight: 600;
    }

    
    .qr-section {
        background: linear-gradient(135deg, #3f51b5, #1a237e);
        color: white;
        padding: 20px;
        border-radius: 15px;
        text-align: center;
        margin-top: 20px;
    }

    .qr-container {
        width: 150px;
        height: 150px;
        background: white;
        border-radius: 10px;
        padding: 10px;
        margin: 0 auto;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .qr-container i {
        font-size: 4rem;
        color: var(--primary-color);
    }

    
    .loading {
        display: none;
        text-align: center;
        padding: 40px;
    }

    
    .success-message {
        display: none;
        background: #e8f5e9;
        color: #2e7d32;
        padding: 15px;
        border-radius: 10px;
        margin: 15px;
        text-align: center;
    }

    @media (max-width: 768px) {
        .container {
            margin: 10px;
        }
        
        .header {
            padding: 20px;
        }
        
        .back-btn {
            position: relative;
            left: 0;
            top: 0;
            transform: none;
            margin-bottom: 15px;
        }
        
        .header h1 {
            font-size: 1.8rem;
        }
        
        .content-wrapper {
            padding: 20px;
        }
    }
</style>
</head>
<body>

<%
String dataParam = request.getParameter("data");

Map<String, String> product = new HashMap<>();
Map<String, String> maker = new HashMap<>();
Map<String, String> processing = new HashMap<>();
Map<String, String> processor = new HashMap<>();

if (dataParam != null && !dataParam.isEmpty()) {

    String data = URLDecoder.decode(dataParam, "UTF-8");

    
    product.put("name", match(data, "Name:\\s*(.*?)ID:"));
    product.put("id", match(data, "ID:\\s*(\\d+)"));
    product.put("qty", match(data, "Qty:\\s*(\\d+)"));
    product.put("category", match(data, "Category:\\s*(.*?)Message:"));
    product.put("message", match(data, "Message:\\s*(.*?)(?=MAKER DETAILS)"));

   
    maker.put("email", match(data, "MAKER DETAILS[-]+(\\S+@\\S+)"));
    maker.put("phone", match(data, "(\\d{10})"));
    maker.put("location", match(data, "(T\\s*Nagar)"));

    
    processing.put("batch", match(data, "PROCESSING DETAILS[-]+(\\d+)"));
    processing.put("date", match(data, "(\\d{4}-\\d{2}-\\d{2})"));
    processing.put("status", match(data, "Well Packed"));

   
    processor.put("email", match(data, "PROCESSOR DETAILS[-]+(\\S+@\\S+)"));
    processor.put("phone", match(data, "(7878787878)"));
    processor.put("location", match(data, "(T\\s*Nagar)"));
    processor.put("time", match(data, "(\\d{4}-\\d{2}-\\d{2}\\s\\d{2}:\\d{2}:\\d{2})"));
}
%>

<%! 
String match(String text, String regex) {
    Pattern p = Pattern.compile(regex);
    Matcher m = p.matcher(text);
    return m.find() ? m.group(1).trim() : "";
}
%>


    <div class="container">
        
        <div class="header">
            <a href="distributingrequest.jsp" class="back-btn">
                <i class="fas fa-arrow-left"></i>
                Back to Products
            </a>
            <h1><i class="fas fa-truck"></i> Distribution Details</h1>
            <p>Add distribution information for the product</p>
        </div>

        
        <div class="success-message" id="successMessage">
            <i class="fas fa-check-circle"></i>
            <p>Distribution details submitted successfully!</p>
        </div>

        
        <div class="loading" id="loading">
            <i class="fas fa-spinner"></i>
            <p>Processing distribution details...</p>
        </div>

      
        <div class="content-wrapper">
            
            <div class="product-column">
                
                <div class="product-info">
                    <h2 class="section-title"><i class="fas fa-box"></i> Product Information</h2>
                    <div class="info-grid">
    <div class="info-item"><b>Product ID</b><br><%= product.get("id") %></div>
    <div class="info-item"><b>Name</b><br><%= product.get("name") %></div>
    <div class="info-item"><b>Category</b><br><%= product.get("category") %></div>
    <div class="info-item"><b>Quantity</b><br><%= product.get("qty") %></div>
    <div class="info-item" style="grid-column:1/-1">
        <b>Description</b><br><%= product.get("message") %>
    </div>
</div>

                </div>

                
               
            </div>

           
            <div class="form-column">
                <div class="form-section">
                    <h2><i class="fas fa-edit"></i> Distribution Information</h2><br><br>
                    
                    <form action="distribute" method="post" id="distributionForm">
                        
                        <input type="hidden" name="uid" id="hiddenData" value="<%= request.getParameter("data") %>" />
                        <input type="hidden" name="productId" id="productId" value="<%= product.get("id") %>" />
                        
                        <div class="input-row">
                            <div class="input-group">
                                <label for="vehicle"><i class="fas fa-truck"></i> Vehicle Name</label>
                                <input type="text" id="vehicle" name="vehicle" placeholder="e.g., Truck" required>
                            </div>
                            
                            <div class="input-group">
                                <label for="caquantity"><i class="fas fa-boxes"></i> Vehicle Number</label>
                                <input type="text" id="vehicle" name="vehiclenum" placeholder="e.g., ABC123" required>
                            </div>
                        </div>
                        <div class="input-row">
                           
                            
                            <div class="input-group">
                                <label for="caquantity"><i class="fas fa-boxes"></i> Carried Quantity</label>
                                <input type="number" id="caquantity" name="caquantity" placeholder="Enter quantity" min="1" required>
                            </div>
                        </div>

                        <div class="input-row">
                            <div class="input-group">
                                <label for="source"><i class="fas fa-map-marker-alt"></i> Source Location</label>
                                <input type="text" id="source" name="source" placeholder="Warehouse location" required>
                            </div>
                            
                            <div class="input-group">
                                <label for="destination"><i class="fas fa-map-marker-alt"></i> Destination</label>
                                <input type="text" id="destination" name="destination" placeholder="Retailer location" required>
                            </div>
                        </div>

                        <div class="input-group">
                            <label for="distance"><i class="fas fa-road"></i> Distance (km)</label>
                            <input type="number" id="distance" name="distance" placeholder="Distance in kilometers" min="0" step="0.1" required>
                        </div>

                      

                       
                        <div class="input-group">
                            <label for="deldet"><i class="fas fa-info-circle"></i> Delivery Details</label>
                            <textarea id="deldet" name="deldet" placeholder="Enter delivery instructions" required></textarea>
                        </div>

                       

                        <button type="submit" class="submit-btn">
                            <i class="fas fa-paper-plane"></i>
                            Submit Distribution Details
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script>
       
        function parseDataString(dataString) {
            if (!dataString) return {};
            
            const sections = dataString.split('----------------------');
            const result = {};
            
            sections.forEach(section => {
                if (section.trim()) {
                    const lines = section.trim().split('\n');
                    const sectionName = lines[0].replace(':', '').trim();
                    const sectionData = {};
                    
                    for (let i = 1; i < lines.length; i++) {
                        const line = lines[i].trim();
                        if (line.includes(':')) {
                            const [key, ...valueParts] = line.split(':');
                            const value = valueParts.join(':').trim();
                            if (key && value) {
                                sectionData[key.trim()] = value;
                            }
                        }
                    }
                    
                    result[sectionName] = sectionData;
                }
            });
            
            return result;
        }
        
       
        function displayProductInfo() {
            const dataString = '<%= request.getParameter("data") %>';
            const parsedData = parseDataString(dataString);
            
            
            const productInfoDiv = document.getElementById('productInfo');
            if (parsedData.PRODUCT) {
                const product = parsedData.PRODUCT;
                let productId = '';
                
                if (product.ID) {
                    productId = product.ID;
                    document.getElementById('productId').value = productId;
                }
                
                productInfoDiv.innerHTML = `
                    <div class="info-item">
                        <span class="info-label">Product Name</span>
                        <span class="info-value">${product.Name || 'N/A'}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Product ID</span>
                        <span class="info-value">${productId || 'N/A'}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Quantity</span>
                        <span class="info-value">${product.Qty || 'N/A'} units</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Current Status</span>
                        <span class="info-value"><span class="status-badge">Ready for Distribution</span></span>
                    </div>
                `;
            } else {
                productInfoDiv.innerHTML = '<p>No product information available</p>';
            }
            
           
        
       
        document.getElementById('distributionForm').addEventListener('submit', function(e) {
           
            document.getElementById('loading').style.display = 'block';
            
            
            const requiredFields = ['vehicle', 'caquantity', 'source', 'destination', 'distance', 'deldet', 'status'];
            let isValid = true;
            
            requiredFields.forEach(fieldId => {
                const field = document.getElementById(fieldId);
                if (!field.value.trim()) {
                    isValid = false;
                    field.style.borderColor = 'red';
                } else {
                    field.style.borderColor = '';
                }
            });
            
            if (!isValid) {
                e.preventDefault();
                alert('Please fill in all required fields');
                document.getElementById('loading').style.display = 'none';
                return;
            }
            
            
        });
        
        
        function setDefaultEstimatedTime() {
            const tomorrow = new Date();
            tomorrow.setDate(tomorrow.getDate() + 1);
            tomorrow.setHours(12, 0, 0, 0);
            
            const year = tomorrow.getFullYear();
            const month = String(tomorrow.getMonth() + 1).padStart(2, '0');
            const day = String(tomorrow.getDate()).padStart(2, '0');
            const hours = String(tomorrow.getHours()).padStart(2, '0');
            const minutes = String(tomorrow.getMinutes()).padStart(2, '0');
            
            document.getElementById('estimatedTime').value = `${year}-${month}-${day}T${hours}:${minutes}`;
        }
        
      
        document.addEventListener('DOMContentLoaded', function() {
            displayProductInfo();
            setDefaultEstimatedTime();
        });
    </script>
</body>
</html>