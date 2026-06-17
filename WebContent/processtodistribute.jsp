<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
    
<%@page import="DBcon.dbconn"%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.*" %>
<%@page import="java.util.*" %>
<%@page import="java.io.FileInputStream" %>
<%@page import="java.io.IOException" %>
<%@page import="java.io.PrintWriter" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%



String distribute_location=request.getParameter("distribute_location");
String distribute_contact=request.getParameter("distribute_contact");
String distribute_name=request.getParameter("distribute_name");
String distribute_email = request.getParameter("distribute_email");
System.out.println(distribute_name);
System.out.println(distribute_location);
System.out.println(distribute_email);
String ProductId= request.getParameter("ProductId");
System.out.println(ProductId);

String status="Forwarded";

try{
	Connection con=dbconn.create();
	Statement st=con.createStatement();
	
	st.executeUpdate("UPDATE `tracechain`.`products` SET distribute_name='"+distribute_name+"',distribute_email='"+distribute_email+"',distribute_contact='"+distribute_contact+"',distribute_location='"+distribute_location+"',distribute_status='"+status+"' WHERE product_uniqueid='"+ProductId+"' ");

	response.sendRedirect("Processing.jsp?valid");
}
catch(Exception e){
	response.sendRedirect("Errorpage.jsp?inval id");
System.out.println(e);
}
%>
</body>
</html>