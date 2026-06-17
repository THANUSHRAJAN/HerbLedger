<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
    
<%@ page import="DBcon.dbconn" %>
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


String id=request.getParameter("id");
String name=request.getParameter("name");
System.out.println(name);
System.out.println(id);
String ProductId= request.getParameter("ProductId");
System.out.println(ProductId);


String status="Forwarded";
try{
	Connection con=dbconn.create();
	Statement st=con.createStatement();
	st.executeUpdate("UPDATE `farmerqr`.`products` SET retailer_name='"+name+"',retailer_status='"+status+"' WHERE unique_id='"+ProductId+"' ");
	response.sendRedirect("distributorhome.jsp?valid");
}
catch(Exception e){
	response.sendRedirect("Errorpage.jsp?inval id");
System.out.println(e);
}
%>
</body>
</html>