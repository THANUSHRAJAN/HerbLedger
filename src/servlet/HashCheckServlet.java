package servlet;

import java.io.IOException;
import java.security.MessageDigest;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/checkHash")
public class HashCheckServlet extends HttpServlet {

    
    private static final String DEFAULT_TEXT = "thanush";

  
    private String generateHash(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashBytes = md.digest(input.getBytes("UTF-8"));

            StringBuilder hexString = new StringBuilder();
            for (byte b : hashBytes) {
                hexString.append(String.format("%02x", b));
            }
            return hexString.toString();

        } catch (Exception e) {
            return null;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userInput = request.getParameter("username");

        
        String defaultHash = generateHash(DEFAULT_TEXT);
        String userHash = generateHash(userInput);

        boolean isSame = defaultHash.equals(userHash);

      
        request.setAttribute("defaultText", DEFAULT_TEXT);
        request.setAttribute("userInput", userInput);
        request.setAttribute("defaultHash", defaultHash);
        request.setAttribute("userHash", userHash);
        request.setAttribute("result", isSame ? "HASH MATCHED ✅" : "HASH NOT MATCHED ❌");

        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
}
