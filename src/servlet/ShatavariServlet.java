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

@WebServlet("/shatavari")
public class ShatavariServlet extends HttpServlet {

    // FARMER
    private static final int MAX_QTY = 70;
    private static final int START_MONTH = 1;
    private static final int END_MONTH = 5;

    // LAB
    private static final double MIN_MOISTURE = 1.0;
    private static final double MAX_MOISTURE = 9.0;
    private static final double MIN_ASH = 1.0;
    private static final double MAX_ASH = 6.0;
    private static final double MIN_SAPONIN = 0.5;
    private static final boolean HEAVY_METALS_ALLOWED = true;

    // PROCESS
    private static final boolean WASHING_MANDATORY = true;
    private static final String DRYING_METHOD = "SHADE";
    private static final String POWDERING_METHOD = "FINE";

    // MANUFACTURING
    private static final int MIN_EXPIRY_MONTHS = 24;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.setContentType("text/plain");
        PrintWriter out = resp.getWriter();

        try {
            // Determine the role of validation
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
                    out.println("REJECTED: Quantity exceeds 70 kg");
                    return;
                }

                out.println("APPROVED: Farmer validation passed");
                return;
            }

            /* ---------------- LAB ---------------- */
            if ("LAB".equalsIgnoreCase(role)) {
                double moisture = parseDouble(req.getParameter("moisture"), -1);
                double ash = parseDouble(req.getParameter("ash"), -1);
                double saponin = parseDouble(req.getParameter("saponin"), -1);
                boolean heavyMetals = Boolean.parseBoolean(getOrDefault(req.getParameter("heavy_metals"), "false"));

                if (moisture < MIN_MOISTURE || moisture > MAX_MOISTURE) {
                    out.println("REJECTED: Moisture must be between 1% and 9%");
                    return;
                }

                if (ash < MIN_ASH || ash > MAX_ASH) {
                    out.println("REJECTED: Total Ash must be between 1% and 6%");
                    return;
                }

                if (saponin < MIN_SAPONIN) {
                    out.println("REJECTED: Saponin below 0.5%");
                    return;
                }

                if (!HEAVY_METALS_ALLOWED && heavyMetals) {
                    out.println("REJECTED: Heavy metals detected");
                    return;
                }

                out.println("APPROVED: Lab validation passed");
                return;
            }

            /* ---------------- PROCESS ---------------- */
            if ("PROCESS".equalsIgnoreCase(role)) {
                boolean washingDone = Boolean.parseBoolean(getOrDefault(req.getParameter("washing_done"), "true"));
                String drying = getOrDefault(req.getParameter("drying"), "SHADE");
                String powdering = getOrDefault(req.getParameter("powdering"), "FINE");

                if (WASHING_MANDATORY && !washingDone) {
                    out.println("REJECTED: Washing not completed");
                    return;
                }

                if (!drying.equalsIgnoreCase(DRYING_METHOD)) {
                    out.println("REJECTED: Drying method invalid");
                    return;
                }

                if (!powdering.equalsIgnoreCase(POWDERING_METHOD)) {
                    out.println("REJECTED: Powdering method invalid");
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
