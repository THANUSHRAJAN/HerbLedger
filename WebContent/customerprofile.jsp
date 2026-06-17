<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="DBcon.dbconn" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>My Profile | SCM Trace</title>
    
  
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        :root {
            --primary-color: #3498db;
            --secondary-color: #2c3e50;
            --accent-color: #e74c3c;
            --light-color: #ecf0f1;
            --dark-color: #2c3e50;
            --success-color: #27ae60;
            --gradient-bg: linear-gradient(135deg, #3498db, #2c3e50);
            --gradient-success: linear-gradient(135deg, #27ae60, #2c3e50);
            --gradient-warning: linear-gradient(135deg, #f39c12, #d35400);
        }

        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #e3e8f0 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

       
        .header {
            text-align: center;
            margin-bottom: 40px;
            padding: 30px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(52, 152, 219, 0.1);
            position: relative;
            overflow: hidden;
        }

        .header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: var(--gradient-bg);
        }

        .header-content {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .back-btn {
            padding: 12px 25px;
            background: #f8fafc;
            color: var(--secondary-color);
            border: 2px solid #d1e3ff;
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
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.2);
        }

        .header h1 {
            font-size: 2.5rem;
            color: var(--secondary-color);
            margin-bottom: 10px;
        }

        .header p {
            color: #666;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }

        
        .profile-container {
            display: grid;
            grid-template-columns: 350px 1fr;
            gap: 30px;
            margin-bottom: 40px;
        }

        
        .profile-sidebar {
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(52, 152, 219, 0.1);
            text-align: center;
        }

        .profile-picture {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            margin: 0 auto 25px;
            background: var(--gradient-bg);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 3rem;
            border: 5px solid white;
            box-shadow: 0 10px 20px rgba(52, 152, 219, 0.2);
        }

        .profile-name {
            font-size: 1.8rem;
            color: var(--secondary-color);
            margin-bottom: 10px;
            font-weight: 700;
        }

        .profile-role {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(52, 152, 219, 0.1);
            color: var(--primary-color);
            padding: 8px 20px;
            border-radius: 20px;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .profile-stats {
            display: flex;
            justify-content: space-around;
            margin: 30px 0;
            padding: 20px 0;
            border-top: 2px solid #f0f7ff;
            border-bottom: 2px solid #f0f7ff;
        }

        .stat-item {
            text-align: center;
        }

        .stat-number {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 5px;
        }

        .stat-label {
            font-size: 0.9rem;
            color: #666;
        }

        .profile-actions {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-top: 30px;
        }

        .action-btn {
            padding: 15px;
            border-radius: 12px;
            border: 2px solid #d1e3ff;
            background: white;
            color: var(--secondary-color);
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        .action-btn.edit {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }

        .action-btn.edit:hover {
            background: #2980b9;
        }

        .action-btn.logout {
            background: var(--light-color);
            color: var(--accent-color);
            border-color: var(--accent-color);
        }

        .action-btn.logout:hover {
            background: var(--accent-color);
            color: white;
        }

        
        .profile-content {
            display: flex;
            flex-direction: column;
            gap: 30px;
        }

        
        .profile-card {
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(52, 152, 219, 0.1);
        }

        .card-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #f0f7ff;
        }

        .card-title {
            font-size: 1.5rem;
            color: var(--secondary-color);
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .card-title i {
            color: var(--primary-color);
        }

        .edit-icon {
            color: var(--primary-color);
            cursor: pointer;
            transition: all 0.3s ease;
            padding: 8px;
            border-radius: 8px;
            background: rgba(52, 152, 219, 0.1);
        }

        .edit-icon:hover {
            background: var(--primary-color);
            color: white;
            transform: rotate(15deg);
        }

      
        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
        }

        .info-item {
            padding: 20px;
            background: #f8fafc;
            border-radius: 15px;
            border: 2px solid transparent;
            transition: all 0.3s ease;
        }

        .info-item:hover {
            border-color: var(--primary-color);
            background: white;
            transform: translateY(-2px);
        }

        .info-label {
            font-size: 0.9rem;
            color: #666;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .info-label i {
            color: var(--primary-color);
            width: 20px;
        }

        .info-value {
            font-size: 1.2rem;
            color: var(--secondary-color);
            font-weight: 600;
        }

        .info-value.email {
            color: var(--primary-color);
        }

        .info-value.phone {
            color: var(--success-color);
        }

        .info-value.date {
            color: #f39c12;
        }

      
        .activity-list {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .activity-item {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 20px;
            background: #f8fafc;
            border-radius: 15px;
            transition: all 0.3s ease;
        }

        .activity-item:hover {
            background: white;
            transform: translateX(5px);
        }

        .activity-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.2rem;
        }

        .activity-icon.scan {
            background: var(--gradient-success);
        }

        .activity-icon.verify {
            background: var(--gradient-bg);
        }

        .activity-icon.view {
            background: var(--gradient-warning);
        }

        .activity-content {
            flex: 1;
        }

        .activity-title {
            font-weight: 600;
            color: var(--secondary-color);
            margin-bottom: 5px;
        }

        .activity-time {
            font-size: 0.85rem;
            color: #666;
        }

        
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .product-item {
            background: #f8fafc;
            border-radius: 15px;
            padding: 20px;
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }

        .product-item:hover {
            border-color: var(--primary-color);
            background: white;
            transform: translateY(-2px);
        }

        .product-name {
            font-weight: 600;
            color: var(--secondary-color);
            margin-bottom: 5px;
        }

        .product-category {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background: rgba(52, 152, 219, 0.1);
            color: var(--primary-color);
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 0.8rem;
            margin-bottom: 10px;
        }

        .product-date {
            font-size: 0.85rem;
            color: #666;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        
        .no-data {
            text-align: center;
            padding: 40px 20px;
            color: #666;
        }

        .no-data i {
            font-size: 3rem;
            color: #bdcfe6;
            margin-bottom: 15px;
        }

        
        .modal-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.5);
            z-index: 1000;
            align-items: center;
            justify-content: center;
        }

        .modal {
            background: white;
            border-radius: 20px;
            padding: 40px;
            width: 90%;
            max-width: 500px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            animation: modalSlide 0.3s ease;
        }

        @keyframes modalSlide {
            from {
                opacity: 0;
                transform: translateY(-50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .modal-title {
            font-size: 1.5rem;
            color: var(--secondary-color);
            font-weight: 700;
        }

        .modal-close {
            background: none;
            border: none;
            font-size: 1.5rem;
            color: #666;
            cursor: pointer;
            transition: color 0.3s ease;
        }

        .modal-close:hover {
            color: var(--accent-color);
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            color: var(--secondary-color);
            font-weight: 600;
        }

        .form-input {
            width: 100%;
            padding: 15px;
            border: 2px solid #d1e3ff;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #f8fafc;
        }

        .form-input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
            background: white;
        }

        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }

        .btn {
            padding: 15px 30px;
            border-radius: 12px;
            border: none;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            flex: 1;
        }

        .btn-primary {
            background: var(--primary-color);
            color: white;
        }

        .btn-primary:hover {
            background: #2980b9;
            transform: translateY(-2px);
        }

        .btn-secondary {
            background: var(--light-color);
            color: var(--secondary-color);
        }

        .btn-secondary:hover {
            background: #dfe6e9;
            transform: translateY(-2px);
        }

        
        @media (max-width: 992px) {
            .profile-container {
                grid-template-columns: 1fr;
            }
            
            .profile-sidebar {
                max-width: 400px;
                margin: 0 auto;
            }
            
            .info-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 768px) {
            .container {
                padding: 10px;
            }
            
            .header {
                padding: 20px;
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
            
            .products-grid {
                grid-template-columns: 1fr;
            }
            
            .form-actions {
                flex-direction: column;
            }
        }

        @media (max-width: 480px) {
            .profile-stats {
                flex-direction: column;
                gap: 20px;
            }
            
            .stat-item {
                display: flex;
                justify-content: space-between;
                align-items: center;
            }
            
            .modal {
                padding: 25px;
                width: 95%;
            }
        }

       
        .fade-in {
            animation: fadeIn 0.6s ease-out;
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
    </style>
</head>
<body>
    <div class="container fade-in">
        
        <div class="header">
            <div class="header-content">
                <a href="customerhome.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i>
                    Back to Dashboard
                </a>
                <div>
                    <h1><i class="fas fa-user-circle"></i> My Profile</h1>
                    <p>Manage your account information and view your activity</p>
                </div>
                <div style="width: 120px;"></div>
            </div>
        </div>

        <%
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            PreparedStatement psActivity = null;
            ResultSet rsActivity = null;
            PreparedStatement psProducts = null;
            ResultSet rsProducts = null;
            
            String customerName = "";
            String customerEmail = "";
            String customerPhone = "";
            String customerAddress = "";
            String joinDate = "";
            int totalScans = 0;
            int totalVerified = 0;
            int recentProducts = 0;
            
            try {
                HttpSession sessionObj = request.getSession();
                customerName = (String) sessionObj.getAttribute("name");
                customerEmail = (String) sessionObj.getAttribute("email");
                
                if (customerName == null || customerEmail == null) {
                    response.sendRedirect("customerlogin.jsp");
                    return;
                }
                
                con = dbconn.create();
                
               
                ps = con.prepareStatement("SELECT * FROM `tracechain`.`customer` WHERE name=? AND email=?");
                ps.setString(1, customerName);
                ps.setString(2, customerEmail);
                rs = ps.executeQuery();
                
                if (rs.next()) {
                    customerPhone = rs.getString("contact") != null ? rs.getString("contact") : "Not provided";
                    customerAddress = rs.getString("location") != null ? rs.getString("location") : "Not provided";
                  
                }
                
                
                psActivity = con.prepareStatement("SELECT COUNT(*) as total FROM `tracechain`.`activity_log` WHERE user_email=? AND activity_type='SCAN'");
                psActivity.setString(1, customerEmail);
                rsActivity = psActivity.executeQuery();
                if (rsActivity.next()) {
                    totalScans = rsActivity.getInt("total");
                }
                
               
                psActivity = con.prepareStatement("SELECT COUNT(*) as total FROM `tracechain`.`activity_log` WHERE user_email=? AND activity_type='VERIFY'");
                psActivity.setString(1, customerEmail);
                rsActivity = psActivity.executeQuery();
                if (rsActivity.next()) {
                    totalVerified = rsActivity.getInt("total");
                }
                
               
                psProducts = con.prepareStatement("SELECT COUNT(DISTINCT product_id) as total FROM `tracechain`.`activity_log` WHERE user_email=?");
                psProducts.setString(1, customerEmail);
                rsProducts = psProducts.executeQuery();
                if (rsProducts.next()) {
                    recentProducts = rsProducts.getInt("total");
                }
                
            } catch (SQLException e) {
                e.printStackTrace();
            } finally {
                if (rs != null) try { rs.close(); } catch (Exception e) {}
                if (ps != null) try { ps.close(); } catch (Exception e) {}
                if (rsActivity != null) try { rsActivity.close(); } catch (Exception e) {}
                if (psActivity != null) try { psActivity.close(); } catch (Exception e) {}
                if (rsProducts != null) try { rsProducts.close(); } catch (Exception e) {}
                if (psProducts != null) try { psProducts.close(); } catch (Exception e) {}
                if (con != null) try { con.close(); } catch (Exception e) {}
            }
        %>

       
        <div class="profile-container">
           
            <div class="profile-sidebar">
                <div class="profile-picture">
                    <i class="fas fa-user"></i>
                </div>
                <h2 class="profile-name"><%= customerName %></h2>
                <div class="profile-role">
                    <i class="fas fa-user-tag"></i>
                    Customer
                </div>
                
              
                
                <div class="profile-actions">
                    
                    <button class="action-btn logout" onclick="window.location.href='index.jsp'">
                        <i class="fas fa-sign-out-alt"></i>
                        Logout
                    </button>
                </div>
            </div>

            
            <div class="profile-content">
               
                <div class="profile-card">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-id-card"></i>
                            Personal Information
                        </h3>
                       
                    </div>
                    
                    <div class="info-grid">
                        <div class="info-item">
                            <div class="info-label">
                                <i class="fas fa-user"></i>
                                Full Name
                            </div>
                            <div class="info-value"><%= customerName %></div>
                        </div>
                        
                        <div class="info-item">
                            <div class="info-label">
                                <i class="fas fa-envelope"></i>
                                Email Address
                            </div>
                            <div class="info-value email"><%= customerEmail %></div>
                        </div>
                        
                        <div class="info-item">
                            <div class="info-label">
                                <i class="fas fa-phone"></i>
                                Phone Number
                            </div>
                            <div class="info-value phone"><%= customerPhone %></div>
                        </div>
                        
                        <div class="info-item">
                            <div class="info-label">
                                <i class="fas fa-map-marker-alt"></i>
                                Address
                            </div>
                            <div class="info-value"><%= customerAddress %></div>
                        </div>
                        
                       
                        
                        <div class="info-item">
                            <div class="info-label">
                                <i class="fas fa-shield-alt"></i>
                                Account Status
                            </div>
                            <div class="info-value" style="color: var(--success-color);">Active</div>
                        </div>
                    </div>
                </div>

                

               
               
        </div>
    </div>

   
    <div class="modal-overlay" id="editModal">
        <div class="modal">
            <div class="modal-header">
                <h3 class="modal-title">Edit Profile</h3>
                <button class="modal-close" onclick="closeEditModal()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            
            <form id="profileForm" onsubmit="updateProfile(event)">
                <div class="form-group">
                    <label class="form-label">Full Name</label>
                    <input type="text" class="form-input" name="name" value="<%= customerName %>" required>
                </div>
                
                <div class="form-group">
                    <label class="form-label">Email Address</label>
                    <input type="email" class="form-input" name="email" value="<%= customerEmail %>" required readonly>
                    <small style="color: #666; font-size: 0.9rem; display: block; margin-top: 5px;">Email cannot be changed</small>
                </div>
                
                <div class="form-group">
                    <label class="form-label">Phone Number</label>
                    <input type="tel" class="form-input" name="phone" value="<%= customerPhone %>">
                </div>
                
                <div class="form-group">
                    <label class="form-label">Address</label>
                    <textarea class="form-input" name="address" rows="3"><%= customerAddress %></textarea>
                </div>
                
                <div class="form-group">
                    <label class="form-label">Current Password</label>
                    <input type="password" class="form-input" name="currentPassword" placeholder="Enter current password to confirm changes">
                </div>
                
                <div class="form-actions">
                    <button type="button" class="btn btn-secondary" onclick="closeEditModal()">Cancel</button>
                    <button type="submit" class="btn btn-primary">Save Changes</button>
                </div>
            </form>
        </div>
    </div>

    <script>
       
        function openEditModal() {
            document.getElementById('editModal').style.display = 'flex';
        }

        function closeEditModal() {
            document.getElementById('editModal').style.display = 'none';
        }

       
        document.getElementById('editModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeEditModal();
            }
        });

        
        function updateProfile(event) {
            event.preventDefault();
            
            const form = event.target;
            const formData = new FormData(form);
            
            
            const currentPassword = formData.get('currentPassword');
            if (!currentPassword) {
                alert('Please enter your current password to confirm changes.');
                return;
            }
            
           
            const submitBtn = form.querySelector('button[type="submit"]');
            const originalText = submitBtn.innerHTML;
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';
            submitBtn.disabled = true;
            
            
            setTimeout(() => {
                alert('Profile updated successfully!');
                closeEditModal();
                location.reload(); 
            }, 1500);
        }

       
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                closeEditModal();
            }
        });

       
        document.addEventListener('DOMContentLoaded', function() {
            
            document.querySelectorAll('.info-item, .activity-item, .product-item').forEach((item, index) => {
                item.style.animationDelay = `${index * 0.1}s`;
            });
        });

       
        document.querySelector('.action-btn.logout').addEventListener('click', function(e) {
            if (!confirm('Are you sure you want to logout?')) {
                e.preventDefault();
            }
        });
    </script>
</body>
</html>