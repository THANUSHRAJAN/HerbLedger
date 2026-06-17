<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="DBcon.dbconn" %>

<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>My Products List</title>
<style type="text/css">


body {
  margin: 0;
  padding: 0;
  font-family: Arial, sans-serif;
  background-image: url("https://images.shiksha.com/mediadata/images/articles/1702642662phpINCPpH.jpeg");
  background-repeat: no-repeat;
  background-size: cover;
  color: #333;
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
}

table {
  border-collapse: collapse;
  width: 80%;
  background: rgba(255, 255, 255, 0.8); 
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1); 
  margin-top: 50px; 
  animation: fadeIn 1.5s ease-in-out;
}

td, th {
  border: 1px solid #dddddd;
  text-align: center;
  padding: 10px;
}

tr th {
  background-color: #ad1e23;
  color: #fff;
}

tr:hover {
  background-color: #f1f1f1;
  cursor: pointer;
  transition: background-color 0.3s ease;
}


@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(-20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

</style>
</head>
<body>
<table>
<thead>
<tr>
<th><strong>Product Name</strong></th>
<th><strong>Quantity</strong></th>
<th><strong>Category</strong></th>
<th><strong>Description</strong></th>
<th><strong>View Processors</strong></th>
</tr>
</thead>
<tbody>
<%
    try {
        HttpSession s = request.getSession();
        String name = (String) s.getAttribute("name");
        String contact = (String) s.getAttribute("contact");
        
        Connection con;
        con = dbconn.create();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM `farmerqr`.`products` WHERE process_name='"+name+"' and process_status='Processed' ");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
%>
<tr>
<td><%= rs.getString(2) %></td>
<td><%= rs.getString(3) %></td>
<td><%= rs.getString(4) %></td>
<td><%= rs.getString(5) %></td>
<td>
            <a href="processordet.jsp?PUID=<%= rs.getString(36)%>">
              <button style="background-color: blue; color: white;">View Processors</button>
            </a>    
           </td>
</tr>
<%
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
</body>
</html>
