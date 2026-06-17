<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="DBcon.dbconn" %>

<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Farmer My Products</title>

    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&family=Open+Sans:wght@300;400&display=swap" rel="stylesheet">

   
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />

    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f4f6f9;
        }

        .container {
            padding: 30px;
        }

        h1 {
            font-size: 2.5rem;
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }

        .table-container {
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px;
            text-align: center;
            font-size: 1rem;
        }

        th {
            background-color: #00695c;
            color: #ffffff;
        }

        td {
            background-color: #f9f9f9;
            border-bottom: 1px solid #ddd;
        }

        tr:hover td {
            background-color: #e1f5fe;
        }

        .product-img {
            width: 50px;
            height: 50px;
            object-fit: cover;
            border-radius: 5px;
        }

        .btn-danger {
            background-color: #d32f2f;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-danger:hover {
            background-color: #b71c1c;
        }

        
        .buy-btn-container {
            display: flex;
            justify-content: center;
            margin-top: 20px;
        }

        .buy-btn {
            background-color: #007bff;
            color: white;
            font-size: 1.2rem;
            padding: 10px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }

        .buy-btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>

<body>

<div class="container">
    <h1>My Products</h1>

    
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>Product Name</th>
                    <th>Quantity</th>
                    <th>Category</th>
                    <th>Description</th>
                    <th>Product Image</th>
                    <th>Product QR</th>
                   
                </tr>
            </thead>
            <tbody>
                <% 
                    HttpSession s = request.getSession();
                    String contact = (String) s.getAttribute("contact");

                    try {
                        Connection con = dbconn.create();
                        PreparedStatement ps = con.prepareStatement("SELECT * FROM `farmerqr`.`cart` WHERE contact=? AND status='Buyed' ");
                        ps.setString(1, contact);
                        ResultSet rs = ps.executeQuery();
                        
                        while (rs.next()) {
                            String productId = rs.getString(9);
                            
                            PreparedStatement ps2 = con.prepareStatement("SELECT * FROM `farmerqr`.`products` WHERE unique_id=? AND retailer_status='Buyed'");
                            ps2.setString(1, productId);
                            ResultSet rs2 = ps2.executeQuery();
                            
                            while (rs2.next()) {
                                String productName = rs2.getString(2);
                                String quantity = rs2.getString(3);
                                String category = rs2.getString(4);
                                String description = rs2.getString(5);
                                String productImage = rs2.getString(6);

                               
                                PreparedStatement ps1 = con.prepareStatement("SELECT * FROM farmerqr.qr WHERE puid=?");
                                ps1.setString(1, productId);
                                ResultSet rs1 = ps1.executeQuery();

                                String qrImage = "";
                                if (rs1.next()) {
                                    qrImage = rs1.getString(5);
                                }
                %>
                    <tr>
                        <td><%= productName %></td>
                        <td><%= quantity %></td>
                        <td><%= category %></td>
                        <td><%= description %></td>
                        <td><img src="local/<%= productImage %>" class="product-img" alt="Product Image" /></td>
                        <td><img src="QRCode/<%= qrImage %>" class="product-img" alt="QR Code" /></td>
                       
                    </tr>
                <%
                                rs1.close();
                                ps1.close();
                            }
                            rs2.close();
                            ps2.close();
                        }
                        rs.close();
                        ps.close();
                        con.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                %>
            </tbody>
        </table>
    </div>

  	

</div>


<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>
</html>
