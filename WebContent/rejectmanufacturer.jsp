<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="DBcon.dbconn" %>

<%@page import="java.sql.PreparedStatement"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Accept Manufacturer</title>
</head>
<body>

<%


String id=request.getParameter("id");



String status="Rejected";
try{
	Connection con=dbconn.create();
	Statement st=con.createStatement();
	st.executeUpdate("UPDATE `herbtrace`.`manufacturer` set status='"+status+"' where id='"+id+"' ");
	response.sendRedirect("approvemanufacturers.jsp?valid");
}
catch(Exception e){
	response.sendRedirect("Errorpage.jsp?inval id");
System.out.println(e);
}
%>
</body>
</html>