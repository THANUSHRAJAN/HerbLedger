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

@WebServlet("/customerlog")
public class customerlog extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int z=0;
		HttpSession session = request.getSession();
		String email = request.getParameter("email");
		
		String password = request.getParameter("pass");
		
		try {
		
		Connection con= dbconn.create();
		Statement st = con.createStatement();
		ResultSet rs= st.executeQuery("SELECT * FROM herbtrace.manufacturer where email='"+email+"' and pass='"+password+"' and status='Approved'");
		

		while(rs.next())
		{	
		z=1;
		session.setAttribute("name", rs.getString(4));
		session.setAttribute("contact", rs.getString(7));
		session.setAttribute("location", rs.getString(8));
		session.setAttribute("email", rs.getString(5));
		
		}
		if(z==0) {
		response.sendRedirect("Errorpage.jsp");
		
		}else{
		
			response.sendRedirect("customerhome.jsp");
			
		}
		
		
			
		}catch (SQLException e) {
			
			e.printStackTrace();
		}

	}

}
