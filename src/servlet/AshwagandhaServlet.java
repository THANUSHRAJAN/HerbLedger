package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDate;
import java.time.Period;
import java.time.format.DateTimeFormatter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ashwagandha")
public class AshwagandhaServlet extends HttpServlet {

    
    private static final int MAX_QTY = 100;
    private static final int START_MONTH = 1;
    private static final int END_MONTH = 5;

   
    private static final double MIN_MOISTURE = 1.0;
    private static final double MAX_MOISTURE = 10.0;
    private static final double MIN_ASH = 1.0;
    private static final double MAX_ASH = 7.0;

   
    private static final String DRYING_ALLOWED = "SHADE";
    private static final int MAX_DRY_TEMP = 40;
    private static final String GRINDING_ALLOWED = "FINE POWDER";
    private static final String STORAGE_ALLOWED = "AIRTIGHT";

    
    private static final int MIN_EXPIRY_MONTHS = 24;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.setContentType("text/plain");
        PrintWriter out = resp.getWriter();

        try {
            String role = (String) req.getAttribute("role");
            if (role == null) role = "FARMER";

          
            if ("FARMER".equalsIgnoreCase(role)) {

                int quantity = Integer.parseInt(req.getParameter("harvest_quantity"));
                LocalDate harvestDate = LocalDate.parse(req.getParameter("harvest_date"));
                int harvestMonth = harvestDate.getMonthValue();

                if (harvestMonth < START_MONTH || harvestMonth > END_MONTH) {
                    out.println("REJECTED: Harvest month not allowed");
                    return;
                }

                if (quantity > MAX_QTY) {
                    out.println("REJECTED: Quantity exceeds 100 kg");
                    return;
                }

                out.println("APPROVED: Farmer validation passed");
                return;
            }

          
            if ("LAB".equalsIgnoreCase(role)) {

                double moisture = parseDouble(req.getParameter("moisture"), -1);
                double ash = parseDouble(req.getParameter("ash"), -1);
                String pesticide = getOrDefault(req.getParameter("pesticide"), "ND");
                String dna = getOrDefault(req.getParameter("dna"), "MATCH");

                if (moisture < MIN_MOISTURE || moisture > MAX_MOISTURE) {
                    out.println("REJECTED: Moisture must be between 1% and 10%");
                    return;
                }

                if (ash < MIN_ASH || ash > MAX_ASH) {
                    out.println("REJECTED: Ash must be between 1% and 7%");
                    return;
                }

                if (!pesticide.equalsIgnoreCase("ND")) {
                    out.println("REJECTED: Pesticide residue detected");
                    return;
                }

                if (!dna.equalsIgnoreCase("MATCH")) {
                    out.println("REJECTED: DNA authentication failed");
                    return;
                }

                out.println("APPROVED: Lab validation passed");
                return;
            }

            
            if ("PROCESS".equalsIgnoreCase(role)) {

                String dryingMethod = getOrDefault(req.getParameter("drying_method"), "");
                int dryingTemp = parseInt(req.getParameter("drying_temp"), 0);
                String grinding = getOrDefault(req.getParameter("grinding"), "");
                String storage = getOrDefault(req.getParameter("storage"), "");

                if (!dryingMethod.equalsIgnoreCase(DRYING_ALLOWED) || dryingTemp > MAX_DRY_TEMP) {
                    out.println("REJECTED: Invalid drying condition");
                    return;
                }

                if (!grinding.equalsIgnoreCase(GRINDING_ALLOWED)) {
                    out.println("REJECTED: Grinding not fine powder");
                    return;
                }

                if (!storage.equalsIgnoreCase(STORAGE_ALLOWED)) {
                    out.println("REJECTED: Storage not airtight");
                    return;
                }

                out.println("APPROVED: Processing validation passed");
                return;
            }

            
            if ("MANUFACTURING".equalsIgnoreCase(role)) {

                LocalDate mfgDate = LocalDate.parse(req.getParameter("mfg_date"));
                LocalDate expDate = LocalDate.parse(req.getParameter("exp_date"));

                Period shelfLife = Period.between(mfgDate, expDate);
                int months = shelfLife.getYears() * 12 + shelfLife.getMonths();

                if (months < MIN_EXPIRY_MONTHS) {
                    out.println("REJECTED: Expiry less than 24 months");
                    return;
                }

                out.println("APPROVED: Manufacturing validation passed");
                return;
            }

            out.println("REJECTED: Invalid role");

        } catch (Exception e) {
            out.println("REJECTED: Invalid or missing input data");
        }
    }

   
    private int parseInt(String val, int def) {
        try { return Integer.parseInt(val); } catch (Exception e) { return def; }
    }

    private double parseDouble(String val, double def) {
        try { return Double.parseDouble(val); } catch (Exception e) { return def; }
    }

    private String getOrDefault(String val, String def) {
        return (val == null || val.trim().isEmpty()) ? def : val;
    }
}
