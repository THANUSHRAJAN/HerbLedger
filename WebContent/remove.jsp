<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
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
                
                PreparedStatement ps1 = con.prepareStatement("UPDATE `farmerqr`.`products` SET retailer_status='Sell' WHERE unique_id=?");
                ps1.setString(1, productId);
                ps1.executeUpdate(); 
                ps1.close();

               
                PreparedStatement ps2 = con.prepareStatement("DELETE FROM `farmerqr`.`cart` WHERE puid=? AND contact=?");
                ps2.setString(1, productId);
                ps2.setString(2, contact);
                ps2.executeUpdate();
                ps2.close();

               
                response.sendRedirect("customerhome.jsp?valid");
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
