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

@WebServlet("/packing")
@MultipartConfig
public class packing extends HttpServlet {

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
        if (role == null || !role.equalsIgnoreCase("LAB")) {
            response.sendRedirect("Errorpage.jsp?error=Unauthorized");
            return;
        }

        String labName = (String) session.getAttribute("name");
        String labEmail = (String) session.getAttribute("email");
        String labContact = (String) session.getAttribute("contact");
        String labLocation = (String) session.getAttribute("location");

        String herbId = request.getParameter("herbId");
        String batchId = request.getParameter("batchId");
        String herbName = request.getParameter("herbName");

        String status = "APPROVED";
        String remarks = "All parameters within limits";

        String test1 = "";
        String test2 = "";
        String test3 = "";
        String test4 = "";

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

        JSONObject labJson = new JSONObject();

        try {
            labJson.put("herb_id", herbId);
            labJson.put("batch_id", batchId);
            labJson.put("herb_name", herbName);
            labJson.put("lab_name", labName);
            labJson.put("lab_email", labEmail);
            labJson.put("lab_contact", labContact);
            labJson.put("lab_location", labLocation);
            labJson.put("tested_on", LocalDateTime.now().toString());

            /* ===== YOUR HERB LOGIC – UNTOUCHED ===== */
            if ("ashwagandha".equalsIgnoreCase(herbName)) {
                double moisture = Double.parseDouble(request.getParameter("moisture"));
                double ash = Double.parseDouble(request.getParameter("total_ash"));
                String pesticide = request.getParameter("pesticide");
                String dna = request.getParameter("dna");

                test1 = "Moisture=" + moisture;
                test2 = "Ash=" + ash;
                test3 = "Pesticide=" + pesticide;
                test4 = "DNA=" + dna;

                if (moisture < 1 || moisture > 8 ||
                    ash < 1 || ash > 7 ||
                    !"ND".equalsIgnoreCase(pesticide) ||
                    !"MATCH".equalsIgnoreCase(dna)) {

                    status = "REJECTED";
                    remarks = "Ashwagandha lab limits failed";
                }
            }

            else if ("amla".equalsIgnoreCase(herbName)) {
                double moisture = Double.parseDouble(request.getParameter("moisture"));
                double vitaminC = Double.parseDouble(request.getParameter("vitamin_c"));
                String fungal = request.getParameter("fungal");
                double ash = Double.parseDouble(request.getParameter("ash"));

                test1 = "Moisture=" + moisture;
                test2 = "VitaminC=" + vitaminC;
                test3 = "Fungal=" + fungal;
                test4 = "Ash=" + ash;

                if (moisture < 1 || moisture > 12 ||
                    vitaminC < 300 ||
                    !"ABSENT".equalsIgnoreCase(fungal) ||
                    ash < 1 || ash > 5) {

                    status = "REJECTED";
                    remarks = "Amla lab limits failed";
                }
            }

            else if ("giloy".equalsIgnoreCase(herbName)) {
                double moisture = Double.parseDouble(request.getParameter("moisture"));
                String alkaloid = request.getParameter("alkaloid");
                String heavy = request.getParameter("heavy_metals");
                double foreign = Double.parseDouble(request.getParameter("foreign_matter"));

                test1 = "Moisture=" + moisture;
                test2 = "Alkaloid=" + alkaloid;
                test3 = "HeavyMetals=" + heavy;
                test4 = "ForeignMatter=" + foreign;

                if (moisture < 1 || moisture > 11 ||
                    !"POSITIVE".equalsIgnoreCase(alkaloid) ||
                    !"OK".equalsIgnoreCase(heavy) ||
                    foreign < 1 || foreign > 2) {

                    status = "REJECTED";
                    remarks = "Giloy lab limits failed";
                }
            }

            else if ("shatavari".equalsIgnoreCase(herbName)) {
                double moisture = Double.parseDouble(request.getParameter("moisture"));
                double ash = Double.parseDouble(request.getParameter("ash"));
                double saponin = Double.parseDouble(request.getParameter("saponin"));
                String heavy = request.getParameter("heavy_metals");

                test1 = "Moisture=" + moisture;
                test2 = "Ash=" + ash;
                test3 = "Saponin=" + saponin;
                test4 = "HeavyMetals=" + heavy;

                if (moisture < 1 || moisture > 9 ||
                    ash < 1 || ash > 6 ||
                    saponin < 0.5 ||
                    !"OK".equalsIgnoreCase(heavy)) {

                    status = "REJECTED";
                    remarks = "Shatavari lab limits failed";
                }
            }

            else if ("yashtimadhu".equalsIgnoreCase(herbName)) {
                double moisture = Double.parseDouble(request.getParameter("moisture"));
                double gly = Double.parseDouble(request.getParameter("glycyrrhizin"));
                String heavy = request.getParameter("heavy_metals");
                double foreign = Double.parseDouble(request.getParameter("foreign_matter"));

                test1 = "Moisture=" + moisture;
                test2 = "Glycyrrhizin=" + gly;
                test3 = "HeavyMetals=" + heavy;
                test4 = "ForeignMatter=" + foreign;

                if (moisture < 1 || moisture > 9 ||
                    gly < 2.5 ||
                    !"OK".equalsIgnoreCase(heavy) ||
                    foreign < 1 || foreign > 2) {

                    status = "REJECTED";
                    remarks = "Yashtimadhu lab limits failed";
                }
            }

            labJson.put("test1", test1);
            labJson.put("test2", test2);
            labJson.put("test3", test3);
            labJson.put("test4", test4);
            labJson.put("status", status);
            labJson.put("remarks", remarks);

        } catch (Exception e) {
            response.sendRedirect("error.jsp?error=Invalid input");
            return;
        }

        /* 🔥 THE ACTUAL FIX */
        if ("REJECTED".equalsIgnoreCase(status)) {
            response.sendRedirect(
                "labtestingreject.jsp?msg=" +
                URLEncoder.encode("Lab Test REJECTED : " + remarks, "UTF-8")
            );
            return;
        }

        /* ===== EVERYTHING BELOW RUNS ONLY IF APPROVED ===== */

        String cid;
        try {
            byte[] jsonBytes = labJson.toString().getBytes(StandardCharsets.UTF_8);
            String fileName = "LAB_" + herbId + "_" + herbName + ".json";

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
            }

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO herbtrace.testing VALUES (id,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");

            ps.setString(1, herbId);
            ps.setString(2, batchId);
            ps.setString(3, herbName);
            ps.setString(4, labName);
            ps.setString(5, labEmail);
            ps.setString(6, labContact);
            ps.setString(7, labLocation);
            ps.setString(8, LocalDateTime.now().toString());
            ps.setString(9, test1);
            ps.setString(10, test2);
            ps.setString(11, test3);
            ps.setString(12, test4);
            ps.setString(13, remarks);
            ps.setString(14, cid);
            ps.setString(15, txHash);
            ps.setString(16, status);

            ps.executeUpdate();

            PreparedStatement ps2 = con.prepareStatement(
                "UPDATE herbtrace.herbs SET lab_status=?,test1=?,test2=?,test3=?,test4=?,remarks=?,time=?,lcid=?,ltxhash=? WHERE uniqueId=?");

            ps2.setString(1, "Tested");
            ps2.setString(2, test1);
            ps2.setString(3, test2);
            ps2.setString(4, test3);
            ps2.setString(5, test4);
            ps2.setString(6, remarks);
            ps2.setString(7, LocalDateTime.now().toString());
            ps2.setString(8, cid);
            ps2.setString(9, txHash);
            ps2.setString(10, herbId);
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
            	"Remarks: " + remarks + "\n\n" +
            
 				"LAB DETAILS\n" +
 				"----------------------\n" +
 				"Name: " + labName + "\n" +
 				"Email: " + labEmail + "\n" +
 				"Contact: " + labContact + "\n" +
 				"Loaction: " + labLocation + "\n" +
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
            "labrequest.jsp?msg=" +
            URLEncoder.encode("Lab Test APPROVED", "UTF-8"));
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
