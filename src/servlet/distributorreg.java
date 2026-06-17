package servlet;

import java.io.*;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import DBcon.dbconn;

@WebServlet("/distributorreg")
@MultipartConfig(maxFileSize = 10 * 1024 * 1024)
public class distributorreg extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String contact = request.getParameter("contact");
        String email = request.getParameter("email");
        String location = request.getParameter("location");
        String password = request.getParameter("password");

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
                "INSERT INTO herbtrace.processor VALUES (id,?,?,?,?,?,?,?,?,?)"
            );

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, contact);

            if (fileContent != null && fileSize > 0) {
                ps.setBinaryStream(5, fileContent, (int) fileSize);
            } else {
                ps.setNull(5, java.sql.Types.BLOB);
            }

            ps.setString(6, encryptedContent);
            ps.setString(7, "request");
            ps.setString(8, location);
            ps.setString(9, fileName);   

            int row = ps.executeUpdate();

            if (row > 0) {
                response.sendRedirect("processreg.jsp");
            } else {
                response.sendRedirect("error.jsp");
            }

            ps.close();
            con.close();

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
