



<%@ page import="java.sql.*, java.io.*" %>
<%@ page import="DBcon.dbconn" %>
<%
    String id = request.getParameter("id");
    
   
    if (id == null || id.trim().isEmpty()) {
        response.setContentType("text/html");
        out.println("Error: No ID parameter provided");
        return;
    }

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    InputStream is = null;
    OutputStream os = null;

    try {
    	con = dbconn.create();
        ps = con.prepareStatement("SELECT filename, file FROM manufacturer WHERE id=?");
        ps.setString(1, id);
        rs = ps.executeQuery();

        if (rs.next()) {
            String filename = rs.getString("filename");
            Blob blob = rs.getBlob("file");
            
            if (blob == null) {
                response.setContentType("text/html");
                out.println("No file data found for ID: " + id);
                return;
            }

            
            String mimeType = "application/octet-stream";
            
            if (filename != null) {
                if (filename.toLowerCase().endsWith(".pdf")) {
                    mimeType = "application/pdf";
                } else if (filename.toLowerCase().endsWith(".jpg") || filename.toLowerCase().endsWith(".jpeg")) {
                    mimeType = "image/jpeg";
                } else if (filename.toLowerCase().endsWith(".png")) {
                    mimeType = "image/png";
                } else if (filename.toLowerCase().endsWith(".gif")) {
                    mimeType = "image/gif";
                }
            }

            response.setContentType(mimeType);
            response.setHeader("Content-Disposition", "inline; filename=\"" + filename + "\"");
            
            is = blob.getBinaryStream();
            os = response.getOutputStream();
            
            byte[] buffer = new byte[4096];
            int bytesRead = -1;
            
            while ((bytesRead = is.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
            
            os.flush();
        } else {
            response.setContentType("text/html");
            out.println("No record found for ID: " + id);
        }
    } catch (Exception e) {
        response.setContentType("text/html");
        out.println("Error retrieving file: " + e.getMessage());
        e.printStackTrace();
    } finally {
        if (is != null) {
            try { is.close(); } catch (IOException ex) {}
        }
        if (os != null) {
            try { os.close(); } catch (IOException ex) {}
        }
        if (rs != null) {
            try { rs.close(); } catch (SQLException ex) {}
        }
        if (ps != null) {
            try { ps.close(); } catch (SQLException ex) {}
        }
        if (con != null) {
            try { con.close(); } catch (SQLException ex) {}
        }
    }
%>