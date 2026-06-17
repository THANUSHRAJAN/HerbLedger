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
<title>View Processor</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.1.3/css/bootstrap.min.css">
<style>
  body {
    
    background-image: url("https://smallbizclub.com/wp-content/uploads/2019/11/Important-Things-Your-Product-Packaging-Can-Say.jpg");
    background-repeat: no-repeat;
    background-size: cover;
    color: #D2D1D5;
    font-family: 'Arial', sans-serif;
    animation: fadeIn 2s ease-in-out;
  }

  @keyframes fadeIn {
    from { opacity: 0; }
    to { opacity: 1; }
  }

  .table-responsive {
    margin-top: 50px;
    animation: slideIn 1.5s ease-in-out;
  }

  @keyframes slideIn {
    from { transform: translateY(50px); opacity: 0; }
    to { transform: translateY(0); opacity: 1; }
  }

  .table {
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.3);
  }

  tr:nth-child(even) {
    background-color: #2e2649;
  }

  tr:nth-child(odd) {
    background-color: #423b5b;
  }

  th {
    background-color: #342F44;
    color: white;
    text-align: center;
  }

  td, th {
    padding: 15px;
    text-align: center;
  }

  td {
    transition: background-color 0.3s ease, transform 0.3s ease;
  }

  td:hover {
    background-color: #514d6b;
    transform: scale(1.05);
  }

  .noBorder {
    border: none !important;
  }

  
  .container {
    max-width: 800px;
    margin: auto;
    padding: 20px;
  }

  .table {
    background: #1E1930;
  }

</style>
</head>
<body>
<div class="container">
  <div class="table-responsive">
    <table class="table table-hover">
      <thead>
        <tr>
          <th scope="col">Name</th>
          <th scope="col">E-Mail</th>
          <th scope="col">Contact</th>
          <th scope="col">Location</th>
          <th scope="col">Process</th>
        </tr>
      </thead>
      <tbody>
        <%
          try {
        	  String ProductId= request.getParameter("PUID");
        	  System.out.println(ProductId);
              HttpSession s = request.getSession();
              String name = (String) s.getAttribute("name");
              String contact = (String) s.getAttribute("contact");

              Connection con = dbconn.create();
              PreparedStatement ps = con.prepareStatement("SELECT * FROM `farmerqr`.`retailer`");
              ResultSet rs = ps.executeQuery();
              while (rs.next()) {
        %>
        <tr>
          <td class="noBorder"><%= rs.getString(2) %></td>
          <td class="noBorder"><%= rs.getString(3) %></td>
          <td class="noBorder"><%= rs.getString(5) %></td>
          <td class="noBorder"><%= rs.getString(9) %></td>
          <td>
            <a href="distributortoretailer.jsp?id=<%= rs.getString(1) %>&&name=<%= rs.getString(2) %>&&ProductId=<%= ProductId %>">
              <button style="background-color: white; color: blue;">Forward My Product</button>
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
  </div>
</div>

</body>
</html>
