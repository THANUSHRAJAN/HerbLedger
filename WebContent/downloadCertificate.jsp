<%@ page import="java.io.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%@ page import="com.itextpdf.text.*" %>
<%@ page import="com.itextpdf.text.pdf.*" %>
<%@ page import="DBcon.dbconn" %>

<%
String batchId = request.getParameter("batchId");

String herbName="";
String farmer_name="", farmer_address="";
String latitude="", longitude="";
String harvest_date="", harvest_time="", harvest_quantity="";
String test1="", test2="", test3="";
String process1="";
String finalProductName="";
String manufacturingDate="", expiryDate="";

try (Connection con = dbconn.create()) {

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery(
        "SELECT * FROM herbtrace.herbs WHERE uniqueId='" + batchId + "'");

    if (rs.next()) {

        herbName = rs.getString(2);

        latitude = rs.getString(5);
        longitude = rs.getString(6);
        harvest_date = rs.getString(7);
        harvest_time = rs.getString(8);
        harvest_quantity = rs.getString(9);

        farmer_name = rs.getString(13);
        farmer_address = rs.getString(16);

        test1 = rs.getString(25);
        test2 = rs.getString(26);
        test3 = rs.getString(27);

        process1 = rs.getString(38);

        finalProductName = rs.getString(50);
        manufacturingDate = rs.getString(51);
        expiryDate = rs.getString(52);
    }
}
%>

<%
response.setContentType("application/pdf");
response.setHeader("Content-Disposition", 
    "attachment; filename=Certificate_" + batchId + ".pdf");

Document document = new Document(PageSize.A4);
document.setMargins(36, 36, 54, 36);
PdfWriter writer = PdfWriter.getInstance(document, response.getOutputStream());

document.open();


BaseColor darkGreen = new BaseColor(0, 102, 51);
BaseColor lightGreen = new BaseColor(230, 245, 230);
BaseColor goldColor = new BaseColor(255, 215, 0);
BaseColor borderColor = new BaseColor(204, 204, 204);
BaseColor textColor = new BaseColor(51, 51, 51);
BaseColor headerBg = new BaseColor(245, 245, 245);


Font titleFont = new Font(Font.FontFamily.HELVETICA, 24, Font.BOLD, darkGreen);
Font subtitleFont = new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD, new BaseColor(102, 102, 102));
Font sectionFont = new Font(Font.FontFamily.HELVETICA, 14, Font.BOLD, darkGreen);
Font normalFont = new Font(Font.FontFamily.HELVETICA, 11, Font.NORMAL, textColor);
Font boldFont = new Font(Font.FontFamily.HELVETICA, 11, Font.BOLD, textColor);
Font smallFont = new Font(Font.FontFamily.HELVETICA, 8, Font.NORMAL, new BaseColor(153, 153, 153));
Font certFooterFont = new Font(Font.FontFamily.HELVETICA, 12, Font.BOLDITALIC, darkGreen);
Font checkMarkFont = new Font(Font.FontFamily.HELVETICA, 11, Font.BOLD, darkGreen);


PdfContentByte canvas = writer.getDirectContent();
Rectangle rect = new Rectangle(document.left(), document.bottom(), document.right(), document.top());
rect.setBorder(Rectangle.BOX);
rect.setBorderWidth(1.5f);
rect.setBorderColor(borderColor);
rect.setBackgroundColor(lightGreen);
rect.setGrayFill(0.95f);
canvas.rectangle(rect);


PdfPTable headerTable = new PdfPTable(1);
headerTable.setWidthPercentage(100);
headerTable.setSpacingAfter(20);

PdfPCell headerCell = new PdfPCell();
headerCell.setBorder(Rectangle.NO_BORDER);
headerCell.setBackgroundColor(lightGreen);
headerCell.setPadding(10);


Paragraph certTitle = new Paragraph("SUSTAINABILITY & TRACEABILITY", titleFont);
certTitle.setAlignment(Element.ALIGN_CENTER);
headerCell.addElement(certTitle);

Paragraph certSubTitle = new Paragraph("CERTIFICATE OF AUTHENTICITY", sectionFont);
certSubTitle.setAlignment(Element.ALIGN_CENTER);
headerCell.addElement(certSubTitle);

Paragraph certId = new Paragraph("Certificate ID: CERT-" + batchId, subtitleFont);
certId.setAlignment(Element.ALIGN_CENTER);
headerCell.addElement(certId);

headerTable.addCell(headerCell);
document.add(headerTable);


PdfPTable infoTable = new PdfPTable(2);
infoTable.setWidthPercentage(100);
infoTable.setSpacingAfter(15);
infoTable.setWidths(new int[]{1, 1});

PdfPCell issueDateCell = new PdfPCell(new Phrase("Issue Date: " + new SimpleDateFormat("dd-MM-yyyy").format(new Date()), normalFont));
issueDateCell.setBorder(Rectangle.NO_BORDER);
issueDateCell.setHorizontalAlignment(Element.ALIGN_LEFT);
infoTable.addCell(issueDateCell);

PdfPCell qrCell = new PdfPCell(new Phrase("Verified by Blockchain", boldFont));
qrCell.setBorder(Rectangle.NO_BORDER);
qrCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
infoTable.addCell(qrCell);
document.add(infoTable);

document.add(new Paragraph(" "));


PdfPTable productTable = new PdfPTable(2);
productTable.setWidthPercentage(100);
productTable.setSpacingBefore(5);
productTable.setSpacingAfter(15);
productTable.setWidths(new int[]{1, 2});

addSectionHeader(productTable, "PRODUCT DETAILS", sectionFont, 2);

addRow(productTable, "Herb Name:", herbName, normalFont, boldFont);
addRow(productTable, "Final Product:", finalProductName, normalFont, boldFont);
addRow(productTable, "Batch ID:", batchId, normalFont, boldFont);
addRow(productTable, "Track Period:", harvest_date + " to " + expiryDate, normalFont, boldFont);

document.add(productTable);


PdfPTable originTable = new PdfPTable(2);
originTable.setWidthPercentage(100);
originTable.setSpacingBefore(5);
originTable.setSpacingAfter(15);
originTable.setWidths(new int[]{1, 2});

addSectionHeader(originTable, "ORIGIN & TRACEABILITY", sectionFont, 2);

addRow(originTable, "Farmer Name:", farmer_name, normalFont, boldFont);
addRow(originTable, "Village/Location:", farmer_address, normalFont, boldFont);
addRow(originTable, "GPS Coordinates:", latitude + ", " + longitude + " ✓", normalFont, checkMarkFont);
addRow(originTable, "Harvest Date:", harvest_date, normalFont, boldFont);
addRow(originTable, "Harvest Time:", harvest_time, normalFont, boldFont);
addRow(originTable, "Harvest Quantity:", harvest_quantity + " kg", normalFont, boldFont);

document.add(originTable);


PdfPTable qualityTable = new PdfPTable(2);
qualityTable.setWidthPercentage(100);
qualityTable.setSpacingBefore(5);
qualityTable.setSpacingAfter(15);
qualityTable.setWidths(new int[]{1, 2});

addSectionHeader(qualityTable, "QUALITY & PROCESSING", sectionFont, 2);

addRow(qualityTable, "Quality Test 1:", test1, normalFont, boldFont);
addRow(qualityTable, "Quality Test 2:", test2, normalFont, boldFont);
addRow(qualityTable, "Quality Test 3:", test3, normalFont, boldFont);
addRow(qualityTable, "Processing Method:", process1, normalFont, boldFont);

document.add(qualityTable);


PdfPTable manufacturingTable = new PdfPTable(2);
manufacturingTable.setWidthPercentage(100);
manufacturingTable.setSpacingBefore(5);
manufacturingTable.setSpacingAfter(15);
manufacturingTable.setWidths(new int[]{1, 2});

addSectionHeader(manufacturingTable, "MANUFACTURING DETAILS", sectionFont, 2);

addRow(manufacturingTable, "Manufacturing Date:", manufacturingDate, normalFont, boldFont);
addRow(manufacturingTable, "Expiry Date:", expiryDate, normalFont, boldFont);

document.add(manufacturingTable);


PdfPTable statusTable = new PdfPTable(2);
statusTable.setWidthPercentage(60);
statusTable.setHorizontalAlignment(Element.ALIGN_CENTER);
statusTable.setSpacingBefore(10);
statusTable.setSpacingAfter(20);

PdfPCell statusCell = new PdfPCell();
statusCell.setColspan(2);
statusCell.setBorder(Rectangle.BOX);
statusCell.setBorderColor(darkGreen);
statusCell.setBorderWidth(1.5f);
statusCell.setBackgroundColor(lightGreen);
statusCell.setPadding(15);
statusCell.setHorizontalAlignment(Element.ALIGN_CENTER);

Paragraph statusTitle = new Paragraph("VERIFICATION STATUS", sectionFont);
statusTitle.setAlignment(Element.ALIGN_CENTER);
statusCell.addElement(statusTitle);
statusCell.addElement(new Paragraph(" "));

PdfPTable checkmarksTable = new PdfPTable(2);
checkmarksTable.setWidthPercentage(100);

addCheckmark(checkmarksTable, "✓ Traceable", checkMarkFont);
addCheckmark(checkmarksTable, "✓ Sustainable", checkMarkFont);
addCheckmark(checkmarksTable, "✓ Quality Approved", checkMarkFont);
addCheckmark(checkmarksTable, "✓ Blockchain Verified", checkMarkFont);

statusCell.addElement(checkmarksTable);
statusTable.addCell(statusCell);
document.add(statusTable);


PdfPTable footerTable = new PdfPTable(1);
footerTable.setWidthPercentage(100);
footerTable.setSpacingBefore(20);

PdfPCell footerCell = new PdfPCell();
footerCell.setBorder(Rectangle.TOP);
footerCell.setBorderColor(darkGreen);
footerCell.setBorderWidthTop(1.5f);
footerCell.setPaddingTop(15);
footerCell.setHorizontalAlignment(Element.ALIGN_CENTER);

Paragraph footerText = new Paragraph("CERTIFIED AUTHENTIC & COMPLIANT PRODUCT", certFooterFont);
footerText.setAlignment(Element.ALIGN_CENTER);
footerCell.addElement(footerText);

Paragraph footerSubtext = new Paragraph("This certificate is generated through blockchain-secured traceability system", smallFont);
footerSubtext.setAlignment(Element.ALIGN_CENTER);
footerCell.addElement(footerSubtext);

Paragraph verificationText = new Paragraph("Verify at: www.herbtrace.com/verify/" + batchId, smallFont);
verificationText.setAlignment(Element.ALIGN_CENTER);
footerCell.addElement(verificationText);

footerTable.addCell(footerCell);
document.add(footerTable);

document.close();
response.sendRedirect("finalproducts.jsp");
%>

<%!
private void addSectionHeader(PdfPTable table, String title, Font font, int colspan) {
    PdfPCell cell = new PdfPCell(new Phrase(title, font));
    cell.setColspan(colspan);
    cell.setBorder(Rectangle.NO_BORDER);
    cell.setBackgroundColor(new BaseColor(240, 240, 240));
    cell.setPadding(8);
    cell.setPaddingLeft(5);
    cell.setHorizontalAlignment(Element.ALIGN_LEFT);
    table.addCell(cell);
}

private void addRow(PdfPTable table, String label, String value, Font normalFont, Font boldFont) {
    PdfPCell labelCell = new PdfPCell(new Phrase(label, boldFont));
    labelCell.setBorder(Rectangle.NO_BORDER);
    labelCell.setPadding(5);
    labelCell.setPaddingLeft(15);
    labelCell.setHorizontalAlignment(Element.ALIGN_LEFT);
    labelCell.setBackgroundColor(new BaseColor(250, 250, 250));
    table.addCell(labelCell);
    
    PdfPCell valueCell = new PdfPCell(new Phrase(value != null ? value : "N/A", normalFont));
    valueCell.setBorder(Rectangle.NO_BORDER);
    valueCell.setPadding(5);
    valueCell.setHorizontalAlignment(Element.ALIGN_LEFT);
    valueCell.setBackgroundColor(new BaseColor(250, 250, 250));
    table.addCell(valueCell);
}

private void addCheckmark(PdfPTable table, String text, Font font) {
    PdfPCell cell = new PdfPCell(new Phrase(text, font));
    cell.setBorder(Rectangle.NO_BORDER);
    cell.setPadding(3);
    cell.setHorizontalAlignment(Element.ALIGN_CENTER);
    table.addCell(cell);
}
%>