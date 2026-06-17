package servlet;


import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.sql.Connection;
import java.sql.PreparedStatement;


import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import DBcon.dbconn;


@WebServlet("/customerreg")
@MultipartConfig(maxFileSize = 10 * 1024 * 1024)
public class customerreg extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		

			    String company = request.getParameter("company");
		        String license = request.getParameter("license");
		        String name = request.getParameter("name");
		        String email = request.getParameter("email");
		        String pass = request.getParameter("pass");
		        String contact = request.getParameter("contact");
		        String location = request.getParameter("location");
		        
		        
		        Part filePart = request.getPart("file");
		        String fileName = null;
		        InputStream fileContent = null;
		        long fileSize = 0;
		        
		        if (filePart != null) {
		            fileName = getFileName(filePart);
		            fileContent = filePart.getInputStream();
		            fileSize = filePart.getSize();
		        }

		        String encryptedContent = null;
		        InputStream fileInputStream = null;

         
		        try {
		            if (filePart != null && filePart.getSize() > 0) {
		                fileInputStream = filePart.getInputStream();
		                fileSize = filePart.getSize();

		                
		                BufferedReader reader = new BufferedReader(new InputStreamReader(fileInputStream));
		                StringBuilder fileText = new StringBuilder();
		                String line;

		                while ((line = reader.readLine()) != null) {
		                    fileText.append(line).append("\n");
		                }

		                reader.close();

		               
		                encryptedContent = AES.encrypt99(fileText.toString());
		            }

		            Connection con = dbconn.create();
		            PreparedStatement ps = con.prepareStatement(
		                "INSERT INTO herbtrace.manufacturer VALUES (id,?,?,?,?,?,?,?,?,?,?,?)"
		            );

		            ps.setString(1, company);
		            ps.setString(2, license);
		            ps.setString(3, name);
		            ps.setString(4, email);
		            ps.setString(5, pass);
		            ps.setString(6, contact);
		            ps.setString(7, location);

		            
		        	if (fileContent != null && fileSize > 0) {
		                ps.setBinaryStream(8, fileContent, (int) fileSize);
		            } else {
		                ps.setNull(8, java.sql.Types.BLOB);
		            }

		            ps.setString(9, encryptedContent);

		            ps.setString(10, "request");
		           
		            ps.setString(11, fileName);

		            int row = ps.executeUpdate();

		            if (row > 0) {
		                response.sendRedirect("customerreg.jsp?success=1");
		            } else {
		                response.sendRedirect("error.jsp");
		            }

		        } catch (Exception e) {
		            e.printStackTrace();
		            response.sendRedirect("error.jsp");
		        }
		        
		        
		        
		        
		    }
		    
		    
		    private String getFileName(Part part) {
		        String contentDisp = part.getHeader("content-disposition");
		        String[] tokens = contentDisp.split(";");
		        for (String token : tokens) {
		            if (token.trim().startsWith("filename")) {
		                return token.substring(token.indexOf("=") + 2, token.length() - 1);
		            }
		        }
		        return "";
		    }

}
