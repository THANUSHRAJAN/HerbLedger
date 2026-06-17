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


String manufac_location=request.getParameter("manufac_location");
String manufac_contact=request.getParameter("manufac_contact");
String manufac_name=request.getParameter("manufac_name");
String manufac_email = request.getParameter("manufac_email");
System.out.println(manufac_name);
System.out.println(manufac_location);
System.out.println(manufac_email);
String ProductId= request.getParameter("ProductId");
System.out.println(ProductId);


String status="Forwarded";
try{
	Connection con=dbconn.create();
	Statement st=con.createStatement();
	st.executeUpdate("UPDATE `herbtrace`.`herbs` SET manufac_name='"+manufac_name+"',manufac_email='"+manufac_email+"',manufac_contact='"+manufac_contact+"',manufac_location='"+manufac_location+"',manufac_status='"+status+"' WHERE uniqueId='"+ProductId+"' ");
	response.sendRedirect("forwardtoprocess.jsp?valid");
}
catch(Exception e){
	response.sendRedirect("Errorpage.jsp?inval id");
System.out.println(e);
}
%>
</body>
</html>