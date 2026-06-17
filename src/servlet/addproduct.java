package servlet;

import java.io.*;
import java.math.BigInteger;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.security.SecureRandom;
import java.sql.*;
import java.time.LocalDateTime;

import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.json.JSONObject;
import org.web3j.crypto.*;
import org.web3j.protocol.Web3j;
import org.web3j.protocol.core.DefaultBlockParameterName;
import org.web3j.protocol.core.methods.response.EthSendTransaction;
import org.web3j.protocol.http.HttpService;
import org.web3j.utils.Numeric;

import com.amazonaws.auth.*;
import com.amazonaws.services.s3.*;
import com.amazonaws.services.s3.model.*;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.client.j2se.MatrixToImageWriter;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.qrcode.QRCodeWriter;

import DBcon.dbconn;

@WebServlet("/addproduct")
@MultipartConfig(maxFileSize = 10 * 1024 * 1024)
public class addproduct extends HttpServlet {

    private static final long serialVersionUID = 1L;

    
    private static final String FILEBASE_KEY = "CC6AAA775434B1793C51";
    private static final String FILEBASE_SECRET = "qQJjJPo1SqXoqedMdAUlIN6miRpl2hc43UZwAWie";
    private static final String BUCKET_NAME = "ayurtraceqr";

   
    private static final String GANACHE_URL = "http://192.168.1.41:7545";
    private static final String PRIVATE_KEY = "0x486cf91adac74eb0a57c4d3e74e630a83af220ac5dde684201b81f9a38d5ed8a";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

       
        String role = (String) session.getAttribute("role");
        if (role == null || !role.equalsIgnoreCase("FARMER")) {
            response.sendRedirect("Errorpage.jsp?error=Only farmers can add products");
            return;
        }

       
        String farmer_contact = (String) session.getAttribute("contact");
        String farmer_email = (String) session.getAttribute("email");

      
        try {
            String herbName = request.getParameter("herb_name").toLowerCase();
            String validationServlet = getValidationServlet(herbName);

            if (validationServlet == null) {
                response.sendRedirect("error.jsp?error=Invalid Herb Selected");
                return;
            }

            RequestDispatcher rd = request.getRequestDispatcher(validationServlet);

            CharArrayWriter writer = new CharArrayWriter();
            HttpServletResponseWrapper wrappedResponse =
                    new HttpServletResponseWrapper(response) {
                        public PrintWriter getWriter() {
                            return new PrintWriter(writer);
                        }
                    };

            rd.forward(request, wrappedResponse);
            String validationResult = writer.toString();

            if (!validationResult.startsWith("APPROVED")) {
                response.sendRedirect(
                        "validationFailed.jsp?msg=" +
                        URLEncoder.encode(validationResult, "UTF-8"));
                return;
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp?error=Herb Validation Error");
            return;
        }

        
        String batch_id = request.getParameter("batch_id");
        String herb_name = request.getParameter("herb_name");
        String farmer_name = request.getParameter("farmer_name");
        String farmer_address = request.getParameter("farmer_address");
        String latitude = request.getParameter("latitude");
        String longitude = request.getParameter("longitude");
        String harvest_date = request.getParameter("harvest_date");
        String harvest_time = request.getParameter("harvest_time");
        String harvest_quantity = request.getParameter("harvest_quantity");
        String harvest_details = request.getParameter("harvest_details");

        Part filePart = request.getPart("file");
        String fileName1 = null;
        byte[] fileBytes = null;

        if (filePart != null && filePart.getSize() > 0) {
            fileName1 = getFileName(filePart);
            try (InputStream is = filePart.getInputStream();
                 ByteArrayOutputStream baos = new ByteArrayOutputStream()) {

                byte[] buffer = new byte[1024];
                int read = 0;
                while ((read = is.read(buffer)) != -1) {
                    baos.write(buffer, 0, read);
                }
                fileBytes = baos.toByteArray(); 
            }
        }


       
        SecureRandom random = new SecureRandom();
        String uniqueId = String.valueOf(10000 + random.nextInt(90000));

        
        JSONObject obj = new JSONObject();
        String fileName = null;
        String cid = null;

        try {
            obj.put("batch_id", batch_id);
            obj.put("herb_name", herb_name);
            obj.put("farmer_name", farmer_name);
            obj.put("farmer_address", farmer_address);
            obj.put("latitude", latitude);
            obj.put("longitude", longitude);
            obj.put("harvest_date", harvest_date);
            obj.put("harvest_time", harvest_time);
            obj.put("harvest_quantity", harvest_quantity);
            obj.put("harvest_details", harvest_details);
            obj.put("farmer_contact", farmer_contact);
            obj.put("farmer_email", farmer_email);
            obj.put("timestamp", LocalDateTime.now().toString());

            byte[] jsonBytes = obj.toString().getBytes(StandardCharsets.UTF_8);
            fileName = batch_id + "_" + herb_name + "_" + uniqueId + "_" + role + ".json";

            BasicAWSCredentials creds = new BasicAWSCredentials(FILEBASE_KEY, FILEBASE_SECRET);

            AmazonS3 s3 = AmazonS3ClientBuilder.standard()
                    .withEndpointConfiguration(
                            new AmazonS3ClientBuilder.EndpointConfiguration(
                                    "https://s3.filebase.com", "us-east-1"))
                    .withCredentials(new AWSStaticCredentialsProvider(creds))
                    .withPathStyleAccessEnabled(true)
                    .build();

            ObjectMetadata meta = new ObjectMetadata();
            meta.setContentLength(jsonBytes.length);
            meta.setContentType("application/json");

            s3.putObject(new PutObjectRequest(BUCKET_NAME, fileName, new ByteArrayInputStream(jsonBytes), meta));

            cid = "https://ipfs.filebase.io/ipfs/" + fileName;

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp?error=Filebase upload failed");
            return;
        }

        
        String txHash;
        try {
            txHash = sendCIDtoGanache(obj.toString());
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp?error=Blockchain error");
            return;
        }

        
        try (Connection con = dbconn.create()) {

            
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO herbtrace.farming VALUES(id,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");

            ps.setString(1, batch_id);
            ps.setString(2, uniqueId);
            ps.setString(3, herb_name);
            ps.setString(4, latitude);
            ps.setString(5, longitude);
            ps.setString(6, harvest_date);
            ps.setString(7, harvest_time);
            ps.setString(8, harvest_quantity);
            ps.setString(9, harvest_details);

            if (fileBytes != null)
                ps.setBinaryStream(10, new ByteArrayInputStream(fileBytes), fileBytes.length);
            else
                ps.setNull(10, Types.BLOB);

            ps.setString(11, fileName1);
            ps.setString(12, farmer_name);
            ps.setString(13, farmer_email);
            ps.setString(14, farmer_contact);
            ps.setString(15, farmer_address);
            ps.setString(16, cid);
            ps.setString(17, txHash);
            ps.setString(18, "Accepted");
            ps.executeUpdate();

           
            PreparedStatement ps1 = con.prepareStatement(
                    "INSERT INTO herbtrace.herbs VALUES(id,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");

            ps1.setString(1, batch_id);
            ps1.setString(2, uniqueId);
            ps1.setString(3, herb_name);
            ps1.setString(4, latitude);
            ps1.setString(5, longitude);
            ps1.setString(6, harvest_date);
            ps1.setString(7, harvest_time);
            ps1.setString(8, harvest_quantity);
            ps1.setString(9, harvest_details);

            if (fileBytes != null)
                ps1.setBinaryStream(10, new ByteArrayInputStream(fileBytes), fileBytes.length);
            else
                ps1.setNull(10, Types.BLOB);

            ps1.setString(11, fileName1);
            ps1.setString(12, farmer_name);
            ps1.setString(13, farmer_email);
            ps1.setString(14, farmer_contact);
            ps1.setString(15, farmer_address);
            ps1.setString(16, cid);
            ps1.setString(17, txHash);
            ps1.setString(18, "Accepted");
            
            for (int i = 19; i <= 55; i++) {
                ps1.setString(i, "");
            }
            
            
            ps1.executeUpdate();

            
            String qrData =
                    		"HERB DETAILS\n" +
                            "----------------------\n" +
                            "Batch ID: " + batch_id + "\n" +
                            "Herb ID: " + uniqueId + "\n" +
                            "Herb: " + herb_name + "\n" +
                            "Latitude: " + latitude + "\n" +
                            "Longitude: " + longitude + "\n" +
                            "Date: " + harvest_date + "\n" +
                            "Time: " + harvest_time + "\n" +
                            "Qty: " + harvest_quantity + "\n" +
                            "Details: " + harvest_details + "\n\n" +

                            "FARMER DETAILS\n" +
                            "----------------------\n" +
                            "Name: " + farmer_name + "\n" +
                            "Email: " + farmer_email + "\n" +
                            "Contact: " + farmer_contact + "\n" +
                            "Location: " + farmer_address + "\n";

            byte[] qrImageBytes = generateQRCodeBytes(qrData);
            PreparedStatement psQR = con.prepareStatement("INSERT INTO herbtrace.qr VALUES(id,?,?,?)");
            psQR.setString(1, uniqueId);
            psQR.setBytes(2, qrImageBytes);
            psQR.setString(3, qrData);
            psQR.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("addherb.jsp");
    }

   
    private String getValidationServlet(String herbName) {
        if (herbName == null) return null;
        switch (herbName.toLowerCase()) {
            case "ashwagandha": return "/ashwagandha";
            case "amla": return "/amla";
            case "giloy": return "/giloy";
            case "shatavari": return "/shatavari";
            case "yashtimadhu": return "/yashtimadhu";
            default: return null;
        }
    }

   
    private byte[] generateQRCodeBytes(String data) throws Exception {
        QRCodeWriter writer = new QRCodeWriter();
        BitMatrix matrix = writer.encode(data, BarcodeFormat.QR_CODE, 250, 250);
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        MatrixToImageWriter.writeToStream(matrix, "PNG", baos);
        return baos.toByteArray();
    }

    
    private String sendCIDtoGanache(String data) throws Exception {
        Web3j web3j = Web3j.build(new HttpService(GANACHE_URL));
        Credentials credentials = Credentials.create(PRIVATE_KEY);

        String hexData = Numeric.toHexString(data.getBytes(StandardCharsets.UTF_8));
        BigInteger nonce = web3j.ethGetTransactionCount(
                credentials.getAddress(),
                DefaultBlockParameterName.LATEST).send().getTransactionCount();

        RawTransaction tx = RawTransaction.createTransaction(
                nonce,
                BigInteger.valueOf(20_000_000_000L),
                BigInteger.valueOf(3000000),
                credentials.getAddress(),
                BigInteger.ZERO,
                hexData
        );

        byte[] signed = TransactionEncoder.signMessage(tx, credentials);
        EthSendTransaction res = web3j.ethSendRawTransaction(Numeric.toHexString(signed)).send();

        if (res.hasError()) throw new RuntimeException(res.getError().getMessage());
        return res.getTransactionHash();
    }

    
    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String token : contentDisp.split(";")) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "";
    }
}
