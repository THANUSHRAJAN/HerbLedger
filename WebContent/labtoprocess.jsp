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


String process_location=request.getParameter("process_location");
String process_contact=request.getParameter("process_contact");
String process_name=request.getParameter("process_name");
String process_email = request.getParameter("process_email");
System.out.println(process_name);
System.out.println(process_location);
System.out.println(process_email);
String ProductId= request.getParameter("ProductId");
System.out.println(ProductId);


String status="Forwarded";
try{
	Connection con=dbconn.create();
	Statement st=con.createStatement();
	st.executeUpdate("UPDATE `herbtrace`.`herbs` SET process_name='"+process_name+"',process_email='"+process_email+"',process_contact='"+process_contact+"',process_location='"+process_location+"',process_status='"+status+"' WHERE uniqueId='"+ProductId+"' ");
	response.sendRedirect("labtoforward.jsp?valid");
}
catch(Exception e){
	response.sendRedirect("Errorpage.jsp?inval id");
System.out.println(e);
}
%>
</body>
</html>