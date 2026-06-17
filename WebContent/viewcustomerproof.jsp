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



<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Document</title>
</head>
<body>

 <%
String idd=request.getParameter("id");
Connection con;


con=dbconn.create();

Statement st = con.createStatement();
ResultSet rs= st.executeQuery("SELECT * FROM farmerqr.customer where id='"+idd+"'");

while(rs.next()){

	

	
	
%> 



 <embed  src="local/<%=rs.getString(7) %>" height="700px" width="1600px" >
 


	
<%} %>









</body>
</html>