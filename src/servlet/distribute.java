package servlet;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.time.LocalDateTime;


import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.json.JSONObject;
import org.web3j.crypto.Credentials;
import org.web3j.crypto.RawTransaction;
import org.web3j.crypto.TransactionEncoder;
import org.web3j.protocol.Web3j;
import org.web3j.protocol.core.DefaultBlockParameterName;
import org.web3j.protocol.core.methods.response.EthSendTransaction;
import org.web3j.protocol.http.HttpService;
import org.web3j.utils.Numeric;

import com.amazonaws.auth.AWSStaticCredentialsProvider;
import com.amazonaws.auth.BasicAWSCredentials;
import com.amazonaws.services.s3.AmazonS3;
import com.amazonaws.services.s3.AmazonS3ClientBuilder;
import com.amazonaws.services.s3.model.ObjectMetadata;
import com.amazonaws.services.s3.model.PutObjectRequest;
import com.google.zxing.BarcodeFormat;
import com.google.zxing.client.j2se.MatrixToImageWriter;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.qrcode.QRCodeWriter;

import DBcon.dbconn;


@WebServlet("/distribute")
@MultipartConfig(maxFileSize = 10 * 1024 * 1024)
public class distribute extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
    private static final String FILEBASE_KEY = "CC6AAA775434B1793C51";
    private static final String FILEBASE_SECRET = "qQJjJPo1SqXoqedMdAUlIN6miRpl2hc43UZwAWie";
    private static final String BUCKET_NAME = "ayurtraceqr";

	    private static final String GANACHE_URL = "http://192.168.1.41:7545";
	    private static final String PRIVATE_KEY = "0x486cf91adac74eb0a57c4d3e74e630a83af220ac5dde684201b81f9a38d5ed8a";
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		 HttpSession session = request.getSession();

	        String role = (String) session.getAttribute("role");
	        if (role == null || !role.equalsIgnoreCase("PROCESS")) {
	            response.sendRedirect("Errorpage.jsp?error=Unauthorized");
	            return;
	        }
	        
	        String processName = (String) session.getAttribute("name");
	        String processEmail = (String) session.getAttribute("email");
	        String processContact = (String) session.getAttribute("contact");
	        String processLocation = (String) session.getAttribute("location");
	        
	        
	        String herbId = request.getParameter("herbId");
	        String batchId = request.getParameter("batchId");
	        String herbName = request.getParameter("herbName");
	        
	        
	    
	        
	        String process1 = "";
	        String process2 = "";
	        String process3 = "";

	        String status = "APPROVED";
	        String processremarks = "All processing standards met";
	      

	        String latitude = "";
	        String longitude = "";
	        String harvest_date = "";
	        String harvest_time = "";
	        String harvest_quantity = "";
	        String harvest_details = "";
	        String farmer_name = "";
	        String farmer_email = "";
	        String farmer_contact = "";
	        String farmer_address = "";
	        
	        
	        String lab_name = "";
	        String lab_email = "";
	        String lab_contact = "";
	        String lab_address = "";
	        String test1 = "";
	        String test2 = "";
	        String test3 = "";
	        String test4 = "";
	        String labremarks="";
	        String labtesttime="";
	        
	        JSONObject labJson = new JSONObject();

	        try {
	            labJson.put("herb_id", herbId);
	            labJson.put("batch_id", batchId);
	            labJson.put("herb_name", herbName);
	            labJson.put("process_name", processName);
	            labJson.put("process_email", processEmail);
	            labJson.put("process_contact", processContact);
	            labJson.put("process_location", processLocation);
	            labJson.put("tested_on", LocalDateTime.now().toString());

	            if ("ashwagandha".equalsIgnoreCase(herbName)) {
	            	
	            	 process1 = request.getParameter("drying_method");
	            	 process2 = request.getParameter("grinding_method");
	            	 process3 = request.getParameter("storage_condition");
	            	
	            	

	                if (!"Shade Drying".equalsIgnoreCase(process1) ||
	                    !"Fine Powder".equalsIgnoreCase(process2) ||
	                    !"Airtight Container".equalsIgnoreCase(process3)) {

	                    status = "REJECTED";
	                    processremarks = "Ashwagandha processing standards not met";
	                }
	            }

	            else if ("yashtimadhu".equalsIgnoreCase(herbName)) {
	            	
	            	
	            	 process1 = request.getParameter("root_cleaning");
	            	 process2 = request.getParameter("drying_method");
	            	 process3 = request.getParameter("grinding");

	                if (!"Root Cleaning".equalsIgnoreCase(process1) ||
	                    !"Low-Temperature Drying".equalsIgnoreCase(process2) ||
	                    !"Powder Form".equalsIgnoreCase(process3)) {

	                    status = "REJECTED";
	                    processremarks = "Yashtimadhu processing standards not met";
	                }
	            }

	            else if ("shatavari".equalsIgnoreCase(herbName)) {
	            	
	            	
	            	 process1 = request.getParameter("root_washing");
	            	 process2 = request.getParameter("drying");
	            	 process3 = request.getParameter("powdering");

	                if (!"Root Washing".equalsIgnoreCase(process1) ||
	                    !"Shade Drying".equalsIgnoreCase(process2) ||
	                    !"Fine Powder".equalsIgnoreCase(process3)) {

	                    status = "REJECTED";
	                    processremarks = "Shatavari processing standards not met";
	                }
	            }

	            else if ("amla".equalsIgnoreCase(herbName)) {
	            	
	            	 process1 = request.getParameter("washing");
	            	 process2 = request.getParameter("slicing");
	            	 process3 = request.getParameter("drying");

	                if (!"Done".equalsIgnoreCase(process1) ||
	                    !"Done".equalsIgnoreCase(process2) ||
	                    !"Mechanical Dryer".equalsIgnoreCase(process3)) {

	                    status = "REJECTED";
	                    processremarks = "Amla processing standards not met";
	                }
	            }

	            else if ("giloy".equalsIgnoreCase(herbName)) {
	            	
	            	 process1 = request.getParameter("stem_cutting");
	            	 process2 = request.getParameter("drying");
	            	 process3 = request.getParameter("storage");

	                if (!"Completed".equalsIgnoreCase(process1) ||
	                    !"Shade Drying".equalsIgnoreCase(process2) ||
	                    !"Jute Bags".equalsIgnoreCase(process3)) {

	                    status = "REJECTED";
	                    processremarks = "Giloy processing standards not met";
	                }
	            }
	            
	            
	            labJson.put("process1", process1);
	            labJson.put("process2", process2);
	            labJson.put("process3", process3);
	           
	            labJson.put("status", status);
	            labJson.put("processremarks", processremarks);
	        } catch (Exception e) {
	            response.sendRedirect("error.jsp?error=Invalid input");
	            return;
	        }
	        
	        
	        if ("REJECTED".equalsIgnoreCase(status)) {
	            response.sendRedirect(
	                "processreject.jsp?msg=" +
	                URLEncoder.encode("PROCESS REJECTED : " + processremarks, "UTF-8")
	            );
	            return;
	        }
	        
	        
	        String cid;
	        try {
	            byte[] jsonBytes = labJson.toString().getBytes(StandardCharsets.UTF_8);
	            String fileName = "PROCESS_" + herbId + "_" + herbName + ".json";

	            AmazonS3 s3 = AmazonS3ClientBuilder.standard()
	                    .withEndpointConfiguration(
	                            new AmazonS3ClientBuilder.EndpointConfiguration(
	                                    "https://s3.filebase.com", "us-east-1"))
	                    .withCredentials(
	                            new AWSStaticCredentialsProvider(
	                                    new BasicAWSCredentials(FILEBASE_KEY, FILEBASE_SECRET)))
	                    .withPathStyleAccessEnabled(true)
	                    .build();

	            ObjectMetadata meta = new ObjectMetadata();
	            meta.setContentLength(jsonBytes.length);
	            meta.setContentType("application/json");

	            s3.putObject(new PutObjectRequest(
	                    BUCKET_NAME, fileName,
	                    new ByteArrayInputStream(jsonBytes), meta));

	            cid = "https://ipfs.filebase.io/ipfs/" + fileName;

	        } catch (Exception e) {
	            response.sendRedirect("error.jsp?error=Filebase failed");
	            return;
	        }

	        String txHash;
	        try {
	            txHash = sendToGanache(labJson.toString());
	        } catch (Exception e) {
	            response.sendRedirect("error.jsp?error=Blockchain failed");
	            return;
	        }

	        try (Connection con = dbconn.create()) {

	            Statement st = con.createStatement();
	            ResultSet rs = st.executeQuery(
	                "SELECT * FROM herbtrace.herbs WHERE uniqueId='" + herbId + "'");

	            if (rs.next()) {
	                latitude = rs.getString(5);
	                longitude = rs.getString(6);
	                harvest_date = rs.getString(7);
	                harvest_time = rs.getString(8);
	                harvest_quantity = rs.getString(9);
	                harvest_details = rs.getString(10);
	                farmer_name = rs.getString(13);
	                farmer_email = rs.getString(14);
	                farmer_contact = rs.getString(15);
	                farmer_address = rs.getString(16);
	                
	                
	                lab_name = rs.getString(20);
	    	        lab_email = rs.getString(21);
	    	        lab_contact = rs.getString(22);
	    	        lab_address = rs.getString(23);
	    	        test1 = rs.getString(25);
	    	        test2 = rs.getString(26);
	    	        test3 = rs.getString(27);
	    	        test4 = rs.getString(28);
	    	        labremarks= rs.getString(29);
	    	        labtesttime= rs.getString(30);
	    	        
	            }
	            
	            PreparedStatement ps = con.prepareStatement(
	                    "INSERT INTO herbtrace.processing VALUES (id,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");

	                ps.setString(1, herbId);
	                ps.setString(2, batchId);
	                ps.setString(3, herbName);
	               
	                ps.setString(4, process1);
	                ps.setString(5, process2);
	                ps.setString(6, process3);
	               
	                ps.setString(7, processremarks);
	                ps.setString(8, cid);
	                ps.setString(9, txHash);
	                ps.setString(10, processName);
	                ps.setString(11, processEmail);
	                ps.setString(12, processContact);
	                ps.setString(13, processLocation);
	                ps.setString(14, LocalDateTime.now().toString());
	                ps.setString(15, status);

	                ps.executeUpdate();
	            
	            
	                PreparedStatement ps2 = con.prepareStatement(
	                        "UPDATE herbtrace.herbs SET process_status=?,process1=?,process2=?,process3=?,process_remarks=?,process_time=?,pcid=?,ptxhash=? WHERE uniqueId=?");

	                    ps2.setString(1, "Processed");
	                  
	                    ps2.setString(2, process1);
		                ps2.setString(3, process2);
		                ps2.setString(4, process3);
	                    ps2.setString(5, processremarks);
	                    ps2.setString(6, LocalDateTime.now().toString());
	                    ps2.setString(7, cid);
	                    ps2.setString(8, txHash);
	                    ps2.setString(9, herbId);
	                    ps2.executeUpdate();
	            
	                    String qrData =
	                            "HERB DETAILS\n" +
	                            "----------------------\n" +
	                            "Batch ID: " + batchId + "\n" +
	                            "Herb ID: " + herbId + "\n" +
	                            "Herb: " + herbName + "\n" +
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
	                            "Location: " + farmer_address + "\n\n" +
	                        
	                        	"TESTING DETAILS\n" +
	                        	"----------------------\n" +
	                        	"Test1: " + test1 + "\n" +
	                        	"Test2: " + test2 + "\n" +
	                        	"Test3: " + test3 + "\n" +
	                        	"Test4: " + test4 + "\n" +
	                        	"Remarks: " + labremarks + "\n\n" +
	                        
	             				"LAB DETAILS\n" +
	             				"----------------------\n" +
	             				"Name: " + lab_name + "\n" +
	             				"Email: " + lab_email + "\n" +
	             				"Contact: " + lab_contact + "\n" +
	             				"Loaction: " + lab_address + "\n" +
	             				"Time: " + labtesttime + "\n\n" +
	             				
	                        	
								"PROCESSING DETAILS\n" +
								"----------------------\n" +
								"Process1: " + process1 + "\n" +
								"Process2: " + process2 + "\n" +
								"Process3: " + process3 + "\n" +
								"Remarks: " + processremarks + "\n\n" +
	                        	
	                        	
								"PROCESSOR DETAILS\n" +
								"----------------------\n" +
								"Name: " + processName + "\n" +
								"Email: " + processEmail + "\n" +
								"Contact: " + processContact + "\n" +
								"Loaction: " + processLocation + "\n" +
	                        	"Time: " + LocalDateTime.now().toString();

	                        byte[] qrImageBytes = generateQRCodeBytes(qrData);

	                        PreparedStatement psQR =
	                            con.prepareStatement(
	                                "UPDATE herbtrace.qr SET image=?, data=? WHERE puid=?");

	                        psQR.setBytes(1, qrImageBytes);
	                        psQR.setString(2, qrData);
	                        psQR.setString(3, herbId);
	                        psQR.executeUpdate();

	                    } catch (Exception e) {
	                        e.printStackTrace();
	                    }

	                    response.sendRedirect(
	                        "processingrequests.jsp?msg=" +
	                        URLEncoder.encode("All Process APPROVED", "UTF-8"));
	                }

	            
	            
	 private String sendToGanache(String data) throws Exception {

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
	        EthSendTransaction res =
	            web3j.ethSendRawTransaction(Numeric.toHexString(signed)).send();

	        if (res.hasError()) {
	            throw new RuntimeException(res.getError().getMessage());
	        }

	        return res.getTransactionHash();
	    }

	    private byte[] generateQRCodeBytes(String data) throws Exception {
	        QRCodeWriter writer = new QRCodeWriter();
	        BitMatrix matrix = writer.encode(data, BarcodeFormat.QR_CODE, 250, 250);
	        ByteArrayOutputStream baos = new ByteArrayOutputStream();
	        MatrixToImageWriter.writeToStream(matrix, "PNG", baos);
	        return baos.toByteArray();
	    }
}
