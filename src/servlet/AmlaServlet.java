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

@WebServlet("/amla")
public class AmlaServlet extends HttpServlet {

    
    private static final int MAX_QTY = 90;
    private static final int START_MONTH = 2;
    private static final int END_MONTH = 5;

    
    private static final double MIN_MOISTURE = 1.0;
    private static final double MAX_MOISTURE = 12.0;
    private static final double MIN_VITC = 300.0;
    private static final double MIN_ASH = 1.0;
    private static final double MAX_ASH = 5.0;

   
    private static final String DRYING_METHOD = "MECHANICAL";

   
    private static final int MAX_EXPIRY_MONTHS = 24;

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
                    out.println("REJECTED: Quantity exceeds 90 kg");
                    return;
                }

                out.println("APPROVED: Farmer validation passed");
                return;
            }

            
            if ("LAB".equalsIgnoreCase(role)) {

                double moisture = parseDouble(req.getParameter("moisture"), -1);
                double vitC = parseDouble(req.getParameter("vitc"), -1);
                double ash = parseDouble(req.getParameter("ash"), -1);
                String fungalTest = getOrDefault(req.getParameter("fungal_test"), "ABSENT");

                if (moisture < MIN_MOISTURE || moisture > MAX_MOISTURE) {
                    out.println("REJECTED: Moisture must be between 1% and 12%");
                    return;
                }

                if (vitC < MIN_VITC) {
                    out.println("REJECTED: Vitamin C below 300 mg/100g");
                    return;
                }

                if (!fungalTest.equalsIgnoreCase("ABSENT")) {
                    out.println("REJECTED: Fungal contamination detected");
                    return;
                }

                if (ash < MIN_ASH || ash > MAX_ASH) {
                    out.println("REJECTED: Ash must be between 1% and 5%");
                    return;
                }

                out.println("APPROVED: Lab validation passed");
                return;
            }

           
            if ("PROCESS".equalsIgnoreCase(role)) {

                boolean washingDone = parseBoolean(req.getParameter("washing_done"), false);
                boolean slicingDone = parseBoolean(req.getParameter("slicing_done"), false);
                String dryingMethod = getOrDefault(req.getParameter("drying_method"), "");

                if (!washingDone) {
                    out.println("REJECTED: Washing not done");
                    return;
                }

                if (!slicingDone) {
                    out.println("REJECTED: Slicing not done");
                    return;
                }

                if (!dryingMethod.equalsIgnoreCase(DRYING_METHOD)) {
                    out.println("REJECTED: Drying method not mechanical");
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

                if (months > MAX_EXPIRY_MONTHS) {
                    out.println("REJECTED: Expiry exceeds 24 months");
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

    
    private double parseDouble(String val, double def) {
        try { return Double.parseDouble(val); } catch (Exception e) { return def; }
    }

    private boolean parseBoolean(String val, boolean def) {
        if (val == null) return def;
        return Boolean.parseBoolean(val);
    }

    private String getOrDefault(String val, String def) {
        return (val == null || val.trim().isEmpty()) ? def : val;
    }
}
