<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); 
    response.setHeader("Pragma", "no-cache"); 
    response.setDateHeader("Expires", 0); 

  
    HttpSession session1 = request.getSession(false);
    if (session1 != null) {
        session1.invalidate();
    }

    
    response.sendRedirect("index.jsp");
%>
