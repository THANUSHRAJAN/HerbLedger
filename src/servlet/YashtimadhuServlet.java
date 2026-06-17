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

@WebServlet("/yashtimadhu")
public class YashtimadhuServlet extends HttpServlet {

    // FARMER
    private static final int MAX_QTY = 60;
    private static final int START_MONTH = 10;
    private static final int END_MONTH = 12;

    // LAB
    private static final double MIN_MOISTURE = 1.0;
    private static final double MAX_MOISTURE = 9.0;
    private static final double MIN_GLYCYRRHIZIN = 2.5;
    private static final double MAX_FOREIGN = 2.0;
    private static final boolean HEAVY_METALS_ALLOWED = true;

    // PROCESS
    private static final String CLEANING_REQUIRED = "YES";
    private static final String DRYING_ALLOWED = "LOW_TEMP";
    private static final String GRINDING_ALLOWED = "POWDER";

    // MANUFACTURING
    private static final int MIN_EXPIRY_MONTHS = 24;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.setContentType("text/plain");
        PrintWriter out = resp.getWriter();

        try {
            String role = (String) req.getAttribute("role");
            if (role == null) role = "FARMER";

            /* ---------------- FARMER ---------------- */
            if ("FARMER".equalsIgnoreCase(role)) {
                int quantity = parseInt(req.getParameter("quantity"), 0);
                int harvestMonth = parseInt(req.getParameter("harvest_month"), 0);

                if (harvestMonth < START_MONTH || harvestMonth > END_MONTH) {
                    out.println("REJECTED: Harvest month not allowed");
                    return;
                }

                if (quantity > MAX_QTY) {
                    out.println("REJECTED: Quantity exceeds 60 kg");
                    return;
                }

                out.println("APPROVED: Farmer validation passed");
                return;
            }

            /* ---------------- LAB ---------------- */
            if ("LAB".equalsIgnoreCase(role)) {
                double moisture = parseDouble(req.getParameter("moisture"), -1);
                double glycyrrhizin = parseDouble(req.getParameter("glycyrrhizin"), -1);
                boolean heavyMetalOk = Boolean.parseBoolean(getOrDefault(req.getParameter("heavy_metal_ok"), "true"));
                double foreignMatter = parseDouble(req.getParameter("foreign_matter"), -1);

                if (moisture < MIN_MOISTURE || moisture > MAX_MOISTURE) {
                    out.println("REJECTED: Moisture must be between 1% and 9%");
                    return;
                }

                if (glycyrrhizin < MIN_GLYCYRRHIZIN) {
                    out.println("REJECTED: Glycyrrhizin below 2.5%");
                    return;
                }

                if (!HEAVY_METALS_ALLOWED && !heavyMetalOk) {
                    out.println("REJECTED: Heavy metals exceeded permissible limit");
                    return;
                }

                if (foreignMatter > MAX_FOREIGN) {
                    out.println("REJECTED: Foreign matter exceeds 2%");
                    return;
                }

                out.println("APPROVED: Lab validation passed");
                return;
            }

            /* ---------------- PROCESS ---------------- */
            if ("PROCESS".equalsIgnoreCase(role)) {
                String cleaning = getOrDefault(req.getParameter("cleaning"), "");
                String drying = getOrDefault(req.getParameter("drying"), "");
                String grinding = getOrDefault(req.getParameter("grinding"), "");

                if (!cleaning.equalsIgnoreCase(CLEANING_REQUIRED)) {
                    out.println("REJECTED: Cleaning not performed");
                    return;
                }

                if (!drying.equalsIgnoreCase(DRYING_ALLOWED)) {
                    out.println("REJECTED: Drying method invalid");
                    return;
                }

                if (!grinding.equalsIgnoreCase(GRINDING_ALLOWED)) {
                    out.println("REJECTED: Grinding method invalid");
                    return;
                }

                out.println("APPROVED: Processing validation passed");
                return;
            }

            /* ---------------- MANUFACTURING ---------------- */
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
