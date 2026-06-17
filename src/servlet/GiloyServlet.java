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

@WebServlet("/giloy")
public class GiloyServlet extends HttpServlet {

    // FARMER
    private static final int MAX_QTY = 60;
    private static final int START_MONTH = 1;
    private static final int END_MONTH = 5;

    // LAB
    private static final double MIN_MOISTURE = 1.0;
    private static final double MAX_MOISTURE = 11.0;
    private static final String REQUIRED_ALKALOID = "POSITIVE";
    private static final double MAX_FOREIGN = 2.0;
    private static final String HEAVY_METALS_RULE = "PERMISSIBLE";

    // PROCESS
    private static final String STEM_CUTTING_REQUIRED = "MANDATORY";
    private static final String DRYING_METHOD = "SHADE";
    private static final String STORAGE_METHOD = "JUTE";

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

                int quantity = Integer.parseInt(req.getParameter("harvest_quantity"));
                LocalDate harvestDate = LocalDate.parse(req.getParameter("harvest_date"));
                int harvestMonth = harvestDate.getMonthValue();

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
                double foreignMatter = parseDouble(req.getParameter("foreign_matter"), -1);

                String alkaloidTest = getOrDefault(req.getParameter("alkaloid"), "");
                String heavyMetals = getOrDefault(req.getParameter("heavy_metals"), "");

                if (moisture < MIN_MOISTURE || moisture > MAX_MOISTURE) {
                    out.println("REJECTED: Moisture must be between 1% and 11%");
                    return;
                }

                if (!alkaloidTest.equalsIgnoreCase(REQUIRED_ALKALOID)) {
                    out.println("REJECTED: Alkaloid test failed");
                    return;
                }

                if (!heavyMetals.equalsIgnoreCase(HEAVY_METALS_RULE)) {
                    out.println("REJECTED: Heavy metals exceeded permissible limits");
                    return;
                }

                if (foreignMatter > MAX_FOREIGN) {
                    out.println("REJECTED: Foreign matter > 2%");
                    return;
                }

                out.println("APPROVED: Lab validation passed");
                return;
            }

            /* ---------------- PROCESS ---------------- */
            if ("PROCESS".equalsIgnoreCase(role)) {

                String stemCutting = getOrDefault(req.getParameter("stem_cutting"), "");
                String drying = getOrDefault(req.getParameter("drying_method"), "");
                String storage = getOrDefault(req.getParameter("storage"), "");

                if (!stemCutting.equalsIgnoreCase(STEM_CUTTING_REQUIRED)) {
                    out.println("REJECTED: Stem cutting not done");
                    return;
                }

                if (!drying.equalsIgnoreCase(DRYING_METHOD)) {
                    out.println("REJECTED: Drying method invalid");
                    return;
                }

                if (!storage.equalsIgnoreCase(STORAGE_METHOD)) {
                    out.println("REJECTED: Storage method invalid");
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

    /* ---------- Helpers ---------- */
    private double parseDouble(String val, double def) {
        try { return Double.parseDouble(val); } catch (Exception e) { return def; }
    }

    private String getOrDefault(String val, String def) {
        return (val == null || val.trim().isEmpty()) ? def : val;
    }
}
