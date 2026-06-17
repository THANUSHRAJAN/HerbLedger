<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="DBcon.dbconn" %>
<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Cart Processing</title>
</head>
<body>
    <% 
        HttpSession s = request.getSession();
        String contact = (String) s.getAttribute("contact");
        String productId = request.getParameter("productId");

        try {
            Connection con = dbconn.create();
            
            
            PreparedStatement ps = con.prepareStatement("SELECT * FROM `farmerqr`.`products` WHERE unique_id=?");
            ps.setString(1, productId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String productName = rs.getString(2);
                String quantity = rs.getString(32);

                
                PreparedStatement ps1 = con.prepareStatement("SELECT * FROM `farmerqr`.`customer` WHERE contact=?");
                ps1.setString(1, contact);
                ResultSet rs1 = ps1.executeQuery();

                if (rs1.next()) {
                    String name = rs1.getString(2);
                    String email = rs1.getString(3);
                    String location = rs1.getString(6);

                   
                    PreparedStatement ps2 = con.prepareStatement("INSERT INTO `farmerqr`.`cart` VALUES(id,?,?,?,?,?,?,?,?)");
                    ps2.setString(1, name);
                    ps2.setString(2, email);
                    ps2.setString(3, contact);
                    ps2.setString(4, location);
                    ps2.setString(5, productName);
                    ps2.setString(6, quantity);
                    ps2.setString(7, "request");
                    ps2.setString(8, productId);

                    ps2.executeUpdate(); 
                    ps2.close();

                   
                    PreparedStatement ps3 = con.prepareStatement("UPDATE `farmerqr`.`products` SET retailer_status='addtocart' WHERE unique_id=?");
                    ps3.setString(1, productId);
                    ps3.executeUpdate();
                    ps3.close();

                    
                    response.sendRedirect("customerhome.jsp?valid");
                }

                rs1.close();
                ps1.close();
            }

            
            rs.close();
            ps.close();
            con.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    %>
</body>
</html>
