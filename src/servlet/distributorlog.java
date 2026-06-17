package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import DBcon.dbconn;


@WebServlet("/distributorlog")
public class distributorlog extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		int z=0;
		HttpSession session = request.getSession();
		String email = request.getParameter("email");
		
		String password = request.getParameter("password");
		
		try {
		
		Connection con= dbconn.create();
		Statement st = con.createStatement();
		ResultSet rs= st.executeQuery("SELECT * FROM herbtrace.processor where email='"+email+"' and password='"+password+"' and status='Approved'");
		

		while(rs.next())
		{	
		z=1;
		session.setAttribute("name", rs.getString(2));
		session.setAttribute("email", rs.getString(3));
		session.setAttribute("contact", rs.getString(5));
		session.setAttribute("location", rs.getString(9));
		session.setAttribute("role", "PROCESS");
		
		}
		if(z==0) {
		response.sendRedirect("Errorpage.jsp");
		
		}else{
		
			response.sendRedirect("processhome.jsp");
			
		}
		
		
			
		}catch (SQLException e) {
			
			e.printStackTrace();
		}
	}
}
