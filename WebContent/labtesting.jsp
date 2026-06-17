<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.net.URLDecoder" %>

<%
    String herbId   = request.getParameter("herbId");
    String batchId  = request.getParameter("batchId");
    String herbName = request.getParameter("herbName");

    if (herbName != null) {
        herbName = URLDecoder.decode(herbName, "UTF-8");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Laboratory Testing - HerbTRACE</title>
    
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
            padding: 20px;
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%232d5a27' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
        }

        .container {
            max-width: 850px;
            margin: 30px auto;
            animation: fadeIn 0.8s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Header */
        .header {
            background: white;
            border-radius: 20px 20px 0 0;
            padding: 35px 40px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            position: relative;
            overflow: hidden;
            margin-bottom: 0;
            border-bottom: none;
        }

        .header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(to right, var(--lab-blue), var(--secondary-green));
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
            border: 2px solid var(--secondary-green);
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
            background: var(--secondary-green);
            color: white;
            transform: translateX(-3px);
            box-shadow: 0 5px 15px rgba(74, 124, 89, 0.2);
        }

        .header h1 {
            font-size: 2.2rem;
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
            font-size: 1rem;
            max-width: 600px;
            margin: 0 auto;
            text-align: center;
        }

        /* Herb Info Cards */
        .herb-info-section {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }

        .info-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 8px 25px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            transition: all 0.3s ease;
            text-align: center;
        }

        .info-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(45, 90, 39, 0.15);
            border-color: var(--lab-blue);
        }

        .info-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, var(--lab-blue), var(--secondary-green));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            color: white;
            font-size: 1.5rem;
        }

        .info-label {
            font-size: 0.9rem;
            color: var(--light-green);
            margin-bottom: 8px;
            font-weight: 500;
        }

        .info-value {
            font-size: 1.4rem;
            color: var(--primary-green);
            font-weight: 700;
            word-break: break-word;
        }

        /* Testing Form Container */
        .testing-container {
            background: white;
            border-radius: 0 0 20px 20px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(45, 90, 39, 0.08);
            border: 2px solid var(--leaf-light);
            border-top: none;
        }

        .testing-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid var(--leaf-light);
        }

        .testing-title {
            font-size: 1.8rem;
            color: var(--primary-green);
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .herb-indicator {
            display: inline-block;
            padding: 8px 20px;
            background: var(--leaf-light);
            color: var(--secondary-green);
            border-radius: 20px;
            font-weight: 600;
            margin-top: 10px;
            border: 2px solid var(--secondary-green);
        }

        /* Form Styles */
        .testing-form {
            max-width: 700px;
            margin: 0 auto;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
            margin-bottom: 40px;
        }

        .field {
            position: relative;
        }

        .field label {
            display: block;
            font-weight: 600;
            color: var(--primary-green);
            margin-bottom: 12px;
            font-size: 1rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .field label i {
            color: var(--secondary-green);
        }

        .field input, .field select {
            width: 100%;
            padding: 16px 20px;
            border: 2px solid var(--leaf-light);
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: white;
            color: var(--dark-green);
            font-family: 'Poppins', sans-serif;
        }

        .field input:focus, .field select:focus {
            outline: none;
            border-color: var(--lab-blue);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }

        .field input {
            background: linear-gradient(to right, var(--leaf-light) 100%, transparent 100%);
            background-size: 0% 100%;
            background-repeat: no-repeat;
            transition: background-size 0.3s ease;
        }

        .field input:focus {
            background-size: 100% 100%;
        }

        .unit {
            position: absolute;
            right: 15px;
            top: 50px;
            color: var(--light-green);
            font-size: 0.9rem;
            font-weight: 500;
        }

        /* Submit Button */
        .submit-section {
            text-align: center;
            margin-top: 30px;
        }

        .submit-btn {
            padding: 18px 45px;
            background: linear-gradient(135deg, var(--lab-blue), var(--secondary-green));
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 12px;
            box-shadow: 0 8px 25px rgba(52, 152, 219, 0.3);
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
            box-shadow: 0 12px 30px rgba(52, 152, 219, 0.4);
            background: linear-gradient(135deg, var(--secondary-green), var(--lab-blue));
        }

        .submit-btn:hover::before {
            left: 100%;
        }

        /* Herb-specific styling */
        .herb-badge {
            display: inline-block;
            padding: 8px 20px;
            border-radius: 20px;
            font-weight: 600;
            margin-top: 10px;
            background: var(--leaf-light);
            color: var(--primary-green);
            border: 2px solid var(--secondary-green);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .container {
                padding: 10px;
            }
            
            .header {
                padding: 25px;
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
            
            .herb-info-section {
                grid-template-columns: 1fr;
                gap: 15px;
            }
            
            .form-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            
            .testing-container {
                padding: 25px;
            }
        }

        @media (max-width: 480px) {
            .header h1 {
                font-size: 1.8rem;
            }
            
            .testing-title {
                font-size: 1.5rem;
            }
            
            .info-card {
                padding: 20px;
            }
            
            .submit-btn {
                width: 100%;
                justify-content: center;
            }
        }

        /* Herb specific colors */
        .ashwagandha-badge { background: linear-gradient(135deg, #ff9f43, #ff6b6b); color: white; }
        .yashtimadhu-badge { background: linear-gradient(135deg, #1dd1a1, #10ac84); color: white; }
        .shatavari-badge { background: linear-gradient(135deg, #54a0ff, #2e86de); color: white; }
        .amla-badge { background: linear-gradient(135deg, #f368e0, #ff9ff3); color: white; }
        .giloy-badge { background: linear-gradient(135deg, #5f27cd, #341f97); color: white; }
    </style>
</head>
<body>

    <div class="container">
        <!-- Header -->
        <div class="header">
            <div class="header-content">
                <a href="labrequest.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i>
                    Back 
                </a>
                <div>
                    <h1><i class="fas fa-vial-circle-check"></i> Laboratory Testing</h1>
                    <p>Enter test results for Ayurvedic herb quality assessment</p>
                </div>
                <div style="width: 120px;"></div>
            </div>
        </div>

        <!-- Herb Information -->
        <div class="herb-info-section">
            <div class="info-card">
                <div class="info-icon">
                    <i class="fas fa-leaf"></i>
                </div>
                <div class="info-label">Herb Name</div>
                <div class="info-value"><%= herbName %></div>
                <div class="herb-badge <%= herbName != null ? herbName.toLowerCase() + "-badge" : "" %>">
                    <%= herbName %>
                </div>
            </div>
            
            <div class="info-card">
                <div class="info-icon">
                    <i class="fas fa-hashtag"></i>
                </div>
                <div class="info-label">Batch ID</div>
                <div class="info-value"><%= batchId %></div>
            </div>
            
            <div class="info-card">
                <div class="info-icon">
                    <i class="fas fa-fingerprint"></i>
                </div>
                <div class="info-label">Herb ID (PUID)</div>
                <div class="info-value"><%= herbId %></div>
            </div>
        </div>

        <!-- Testing Form -->
        <div class="testing-container">
            <div class="testing-header">
                <div class="testing-title">
                    <i class="fas fa-flask"></i>
                    Quality Testing Parameters
                </div>
                <p style="color: var(--light-green); margin-top: 10px;">
                    Please enter the laboratory test results for <%= herbName %>
                </p>
            </div>

            <form action="packing" method="post" class="testing-form">
                <input type="hidden" name="herbId" value="<%= herbId %>">
                <input type="hidden" name="batchId" value="<%= batchId %>">
                <input type="hidden" name="herbName" value="<%= herbName %>">

                <div class="form-grid">
                    <!-- ================= ASHWAGANDHA ================= -->
                    <% if ("ashwagandha".equalsIgnoreCase(herbName)) { %>
                    
                    <div class="field">
                        <label><i class="fas fa-tint"></i> Moisture Content</label>
                        <input type="number" step="0.01" name="moisture" required placeholder="Enter moisture percentage">
                        <div class="unit">%</div>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-fire"></i> Total Ash Content</label>
                        <input type="number" step="0.01" name="total_ash" required placeholder="Enter ash percentage">
                        <div class="unit">%</div>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-bug"></i> Pesticide Residue</label>
                        <select name="pesticide" required>
                            <option value="">Select result</option>
                            <option value="ND">Not Detected (ND)</option>
                            <option value="DETECTED">Detected</option>
                        </select>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-dna"></i> DNA Authentication</label>
                        <select name="dna" required>
                            <option value="">Select result</option>
                            <option value="MATCH">Match Verified</option>
                            <option value="MISMATCH">Mismatch</option>
                        </select>
                    </div>

                    <% } %>

                    <!-- ================= YASHTIMADHU ================= -->
                    <% if ("yashtimadhu".equalsIgnoreCase(herbName)) { %>
                    
                    <div class="field">
                        <label><i class="fas fa-tint"></i> Moisture Content</label>
                        <input type="number" step="0.01" name="moisture" required placeholder="Enter moisture percentage">
                        <div class="unit">%</div>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-flask"></i> Glycyrrhizin Content</label>
                        <input type="number" step="0.01" name="glycyrrhizin" required placeholder="Enter glycyrrhizin percentage">
                        <div class="unit">%</div>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-weight"></i> Heavy Metals</label>
                        <select name="heavy_metals" required>
                            <option value="">Select result</option>
                            <option value="OK">Within Permissible Limits</option>
                            <option value="EXCEEDED">Exceeded Limits</option>
                        </select>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-filter"></i> Foreign Matter</label>
                        <input type="number" step="0.01" name="foreign_matter" required placeholder="Enter foreign matter percentage">
                        <div class="unit">%</div>
                    </div>

                    <% } %>

                    <!-- ================= SHATAVARI ================= -->
                    <% if ("shatavari".equalsIgnoreCase(herbName)) { %>
                    
                    <div class="field">
                        <label><i class="fas fa-tint"></i> Moisture Content</label>
                        <input type="number" step="0.01" name="moisture" required placeholder="Enter moisture percentage">
                        <div class="unit">%</div>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-fire"></i> Total Ash Content</label>
                        <input type="number" step="0.01" name="ash" required placeholder="Enter ash percentage">
                        <div class="unit">%</div>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-atom"></i> Saponin Content</label>
                        <input type="number" step="0.01" name="saponin" required placeholder="Enter saponin percentage">
                        <div class="unit">%</div>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-weight"></i> Heavy Metals</label>
                        <select name="heavy_metals" required>
                            <option value="">Select result</option>
                            <option value="OK">Within Permissible Limits</option>
                            <option value="EXCEEDED">Exceeded Limits</option>
                        </select>
                    </div>

                    <% } %>

                    <!-- ================= AMLA ================= -->
                    <% if ("amla".equalsIgnoreCase(herbName)) { %>
                    
                    <div class="field">
                        <label><i class="fas fa-tint"></i> Moisture Content</label>
                        <input type="number" step="0.01" name="moisture" required placeholder="Enter moisture percentage">
                        <div class="unit">%</div>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-capsules"></i> Vitamin C Content</label>
                        <input type="number" step="0.01" name="vitamin_c" required placeholder="Enter Vitamin C content">
                        <div class="unit">mg/100g</div>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-bacteria"></i> Fungal Test</label>
                        <select name="fungal" required>
                            <option value="">Select result</option>
                            <option value="ABSENT">Fungal Growth Absent</option>
                            <option value="PRESENT">Fungal Growth Present</option>
                        </select>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-fire"></i> Total Ash Content</label>
                        <input type="number" step="0.01" name="ash" required placeholder="Enter ash percentage">
                        <div class="unit">%</div>
                    </div>

                    <% } %>

                    <!-- ================= GILOY ================= -->
                    <% if ("giloy".equalsIgnoreCase(herbName)) { %>
                    
                    <div class="field">
                        <label><i class="fas fa-tint"></i> Moisture Content</label>
                        <input type="number" step="0.01" name="moisture" required placeholder="Enter moisture percentage">
                        <div class="unit">%</div>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-vial"></i> Alkaloid Test</label>
                        <select name="alkaloid" required>
                            <option value="">Select result</option>
                            <option value="POSITIVE">Positive (Alkaloids Present)</option>
                            <option value="NEGATIVE">Negative (No Alkaloids)</option>
                        </select>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-weight"></i> Heavy Metals</label>
                        <select name="heavy_metals" required>
                            <option value="">Select result</option>
                            <option value="OK">Within Permissible Limits</option>
                            <option value="EXCEEDED">Exceeded Limits</option>
                        </select>
                    </div>

                    <div class="field">
                        <label><i class="fas fa-filter"></i> Foreign Matter</label>
                        <input type="number" step="0.01" name="foreign_matter" required placeholder="Enter foreign matter percentage">
                        <div class="unit">%</div>
                    </div>

                    <% } %>
                </div>

                <div class="submit-section">
                    <button type="submit" class="submit-btn">
                        <i class="fas fa-paper-plane"></i>
                        Submit Laboratory Test Results
                    </button>
                    <p style="color: var(--light-green); margin-top: 15px; font-size: 0.9rem;">
                        <i class="fas fa-info-circle"></i> All fields are required for quality assessment
                    </p>
                </div>
            </form>
        </div>
    </div>

    <script>
        // Add animation to form fields on focus
        document.addEventListener('DOMContentLoaded', function() {
            const inputs = document.querySelectorAll('input, select');
            
            inputs.forEach(input => {
                input.addEventListener('focus', function() {
                    this.parentElement.style.transform = 'translateY(-2px)';
                });
                
                input.addEventListener('blur', function() {
                    this.parentElement.style.transform = 'translateY(0)';
                });
            });
            
            // Form validation
            const form = document.querySelector('.testing-form');
            form.addEventListener('submit', function(e) {
                const inputs = this.querySelectorAll('input[required], select[required]');
                let valid = true;
                
                inputs.forEach(input => {
                    if (!input.value.trim()) {
                        valid = false;
                        input.style.borderColor = 'var(--warning-orange)';
                    } else {
                        input.style.borderColor = 'var(--leaf-light)';
                    }
                });
                
                if (!valid) {
                    e.preventDefault();
                    alert('Please fill in all required fields before submitting.');
                }
            });
        });
    </script>
</body>
</html>