package login_database;

import emails.emailutil;
import java.io.IOException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;


@WebServlet("/forgotPasswordServlet")
public class ForgotPasswordServlet extends HttpServlet {
    
    private static final long OTP_VALID_MS   = 5 * 60 * 1000;  // OTP lifetime: 2 minutes
    private static final long RESEND_WAIT_MS = 30 * 1000;      // gap between two OTP emails
    private static final int  MAX_ATTEMPTS   = 5;              // wrong tries allowed per OTP

    private static final SecureRandom RANDOM = new SecureRandom();

    private static final String LOGO_URL =
            "https://gradehistory.marwadiuniversity.ac.in:553/images/mu-logo.png";

    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String ctx = req.getContextPath();
        String action = req.getParameter("action");
        if (action == null) action = "";

        try {
            switch (action) {
                case "sendOtp":       sendOtp(req, resp, false); break;
                case "resend":        sendOtp(req, resp, true);  break;
                case "verifyOtp":     verifyOtp(req, resp);      break;
                case "resetPassword": resetPassword(req, resp);  break;
                case "cancel":        clearState(req.getSession());
                                      resp.sendRedirect(ctx + "/forgot_password/f_jsp/forgotPassword.jsp"); break;
                default:              resp.sendRedirect(ctx + "/forgot_password/f_jsp/forgotPassword.jsp");
            }
        } catch (Exception e) {
            log("Forgot-password error", e);
            fail(req, resp, ctx + "/forgot_password/f_jsp/forgotPassword.jsp", "Something went wrong. Please try again.");
        }
    }

    // ------------------------------------------------------------------
    // Step 1: find the user in the login table and email a 4-digit OTP
    // ------------------------------------------------------------------
    private void sendOtp(HttpServletRequest req, HttpServletResponse resp, boolean resend)
            throws Exception {
        HttpSession session = req.getSession();
        String ctx = req.getContextPath();

        // On "resend" the ID is already in the session
        String id = resend ? (String) session.getAttribute("fpUserId")
                           : req.getParameter("userId");
        if (id == null || id.trim().isEmpty()) {
            fail(req, resp, ctx + "/forgot_password/f_jsp/forgotPassword.jsp", "Please enter your ID.");
            return;
        }
        id = id.trim();

        // Block resend spam
        if (resend) {
            Long sentAt = (Long) session.getAttribute("fpSentAt");
            long wait = (sentAt == null) ? 0
                    : RESEND_WAIT_MS - (System.currentTimeMillis() - sentAt);
            if (wait > 0) {
                fail(req, resp, ctx + "/forgot_password/f_jsp/forgotPassword.jsp",
                        "Please wait " + (wait / 1000 + 1) + " seconds before requesting another OTP.");
                return;
            }
        }

        // Look the user up
        String name = null, email = null, role = null;
        try (Connection con = dbconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "SELECT name, email, role FROM login WHERE login_id = ?")) {
            ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    name  = rs.getString("name");
                    email = rs.getString("email");
                    role  = rs.getString("role");
                }
            }
        }
        if (role == null) {
            fail(req, resp, ctx + "/forgot_password/f_jsp/forgotPassword.jsp", "No account found for this ID.");
            return;
        }
        if (email == null || email.trim().isEmpty()) {
            fail(req, resp, ctx + "/forgot_password/f_jsp/forgotPassword.jsp",
                    "No email is registered for this account. Contact the administrator.");
            return;
        }
        email = email.trim();

        // Create and send the OTP
        String otp = String.format("%04d", RANDOM.nextInt(10000));
        try {
            emailutil.sendEmail(email, "MU Campus Scheduler - Password Reset OTP",
                                buildOtpEmail(name, otp));
        } catch (Exception e) {
            log("Mail failed", e);
            fail(req, resp, ctx + "/forgot_password/f_jsp/forgotPassword.jsp", "Could not send the OTP email. Please try again later.");
            return;
        }

        // Remember everything in the session
        long now = System.currentTimeMillis();
        session.setAttribute("fpUserId",   id);
        session.setAttribute("fpRole",     role);
        session.setAttribute("fpMasked",   email.replaceAll("(?<=.{2}).(?=[^@]*@)", "*")); // ab***@mail.com
        session.setAttribute("fpOtp",      otp);
        session.setAttribute("fpSentAt",   now);
        session.setAttribute("fpExpiry",   now + OTP_VALID_MS);
        session.setAttribute("fpAttempts", 0);
        session.removeAttribute("fpVerified");
        resp.sendRedirect(ctx + "/forgot_password/f_jsp/forgotPassword.jsp");
    }

    // ------------------------------------------------------------------
    // Step 2: check the OTP entered by the user
    // ------------------------------------------------------------------
    private void verifyOtp(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        String ctx = req.getContextPath();
        String otp = (String) session.getAttribute("fpOtp");
        Long expiry = (Long) session.getAttribute("fpExpiry");
        Integer tried = (Integer) session.getAttribute("fpAttempts");
        int attempts = (tried == null) ? 0 : tried;

        if (otp == null || expiry == null) {                 // nothing was sent yet
            resp.sendRedirect(ctx + "/forgot_password/f_jsp/forgotPassword.jsp");
            return;
        }
        if (System.currentTimeMillis() > expiry) {
            fail(req, resp, ctx + "/forgot_password/f_jsp/forgotPassword.jsp", "OTP expired. Please request a new one.");
            return;
        }
        if (attempts >= MAX_ATTEMPTS) {
            fail(req, resp, ctx + "/forgot_password/f_jsp/forgotPassword.jsp", "Too many wrong attempts. Please request a new OTP.");
            return;
        }

        String entered = req.getParameter("otp");
        entered = (entered == null) ? "" : entered.trim();

        if (MessageDigest.isEqual(otp.getBytes(), entered.getBytes())) {
            session.setAttribute("fpVerified", Boolean.TRUE);
            session.removeAttribute("fpOtp");                // one-time use
            resp.sendRedirect(ctx + "/forgot_password/f_jsp/resetPassword.jsp");
        } else {
            attempts++;
            session.setAttribute("fpAttempts", attempts);
            fail(req, resp, ctx + "/forgot_password/f_jsp/forgotPassword.jsp",
                    "Incorrect OTP. " + (MAX_ATTEMPTS - attempts) + " attempt(s) left.");
        }
    }

    // ------------------------------------------------------------------
    // Step 3: save the new password (login table + student/faculty table)
    // ------------------------------------------------------------------
    private void resetPassword(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        HttpSession session = req.getSession();
        String ctx = req.getContextPath();
        if (session.getAttribute("fpVerified") == null) {    // OTP not verified
            resp.sendRedirect(ctx + "/forgot_password/f_jsp/forgotPassword.jsp");
            return;
        }

        String newPass = req.getParameter("newPassword");
        String confirm = req.getParameter("confirmPassword");
        if (newPass == null || !newPass.equals(confirm)) {
            fail(req, resp, ctx + "/forgot_password/f_jsp/resetPassword.jsp", "Password does not match.");
            return;
        }
        if (newPass.length() < 6) {
            fail(req, resp, ctx + "/forgot_password/f_jsp/resetPassword.jsp", "Password must be at least 6 characters.");
            return;
        }

        String id   = (String) session.getAttribute("fpUserId");
        String role = (String) session.getAttribute("fpRole");

        // Which extra table also stores this user's password? (admin has none)
        String table = null, idColumn = null;
        if ("student".equalsIgnoreCase(role)) {
            table = "student";  idColumn = "Enroll_no";
        } else if ("professor".equalsIgnoreCase(role)) {
            table = "faculty";  idColumn = "Fac_id";
        }

        try (Connection con = dbconnection.getConnection()) {
            con.setAutoCommit(false);
            try {
                // 1) login table (must exist)
                try (PreparedStatement ps = con.prepareStatement(
                        "UPDATE login SET password = ? WHERE login_id = ?")) {
                    ps.setString(1, newPass);
                    ps.setString(2, id);
                    if (ps.executeUpdate() == 0) {
                        con.rollback();
                        fail(req, resp, ctx + "/forgot_password/f_jsp/forgotPassword.jsp",
                                "Could not update the password. Please contact the administrator.");
                        return;
                    }
                }
                // 2) student / faculty table (table and column names are fixed above, not user input)
                if (table != null) {
                    try (PreparedStatement ps = con.prepareStatement(
                            "UPDATE " + table + " SET Pass = ? WHERE " + idColumn + " = ?")) {
                        ps.setString(1, newPass);
                        ps.setString(2, id);
                        ps.executeUpdate();
                    }
                }
                con.commit();
            } catch (SQLException e) {
                con.rollback();
                throw e;
            }
        }

        clearState(session);
        resp.sendRedirect(ctx + "/index.jsp?reset=success");
    }

    // ------------------------------------------------------------------
    // Small helpers
    // ------------------------------------------------------------------

    /** Connection from the shared dbconnection class (it returns null on failure). */
    

    /** Store an error message for the JSP and go to the given page. */
    private void fail(HttpServletRequest req, HttpServletResponse resp, String page, String msg)
            throws IOException {
        req.getSession().setAttribute("fpError", msg);
        resp.sendRedirect(page);
    }

    /** HTML body of the OTP email (sent through the existing emailutil.sendEmail). */
    private String buildOtpEmail(String name, String otp) {

        // one box per digit
        StringBuilder boxes = new StringBuilder();
        for (char digit : otp.toCharArray()) {
            boxes.append("<td class='box' align='center' width='56' height='66' bgcolor='#eaf6f7' "
                + "style='width:56px;height:66px;background:#eaf6f7;border:2px solid #078b91;"
                + "border-radius:10px;font-size:34px;font-weight:bold;color:#073653;'>")
                .append(digit).append("</td>");
        }

        // dark-mode colours for mail apps that support it
        String css = "<style>"
            + ":root{color-scheme:light dark;supported-color-schemes:light dark;}"
            + "@media (prefers-color-scheme:dark){"
            +   ".pg{background:#0b141c !important;}"
            +   ".card{background:#121f2b !important;border-color:#23384a !important;}"
            +   ".ink{color:#f1f5f9 !important;}"
            +   ".muted{color:#a9bccb !important;}"
            +   ".box{background:#0f2a33 !important;border-color:#7fd0d6 !important;color:#f1f5f9 !important;}"
            +   ".tip{background:#3a2e12 !important;color:#f5deb3 !important;}"
            +   ".brand{color:#7fd0d6 !important;}"
            + "}"
            + "</style>";

        return "<!DOCTYPE html><html lang='en'><head><meta charset='UTF-8'>"
            + "<meta name='viewport' content='width=device-width, initial-scale=1.0'>"
            + "<meta name='color-scheme' content='light dark'>"
            + "<title>Password reset OTP</title>" + css + "</head>"
            + "<body class='pg' style='margin:0;padding:0;background:#eef2f6;font-family:Segoe UI,Helvetica,Arial,sans-serif;'>"

            // inbox preview text
            + "<div style='display:none;max-height:0;overflow:hidden;opacity:0;'>"
            + "Use this code to reset your MU Campus Scheduler password.</div>"

            + "<table role='presentation' class='pg' width='100%' cellpadding='0' cellspacing='0' bgcolor='#eef2f6' "
            + "style='padding:30px 10px;'><tr><td align='center'>"
            + "<table role='presentation' class='card' width='560' cellpadding='0' cellspacing='0' bgcolor='#ffffff' "
            + "style='width:100%;max-width:560px;background:#ffffff;border:1px solid #d9e2ec;"
            + "border-radius:14px;overflow:hidden;'>"

            // colour strip
            + "<tr><td height='6' style='height:6px;font-size:0;line-height:0;background:#078b91;"
            + "background-image:linear-gradient(90deg,#078b91,#1b6fae);'>&nbsp;</td></tr>"

            // header with logo
            + "<tr><td align='center' bgcolor='#073653' style='background:#073653;padding:26px 24px;'>"
            + "<table role='presentation' cellpadding='0' cellspacing='0'><tr>"
            + "<td align='center' bgcolor='#ffffff' style='background:#ffffff;border-radius:12px;padding:10px 20px;'>"
            + "<img src='" + LOGO_URL + "' alt='Marwadi University' width='190' "
            + "style='display:block;width:190px;max-width:100%;height:auto;border:0;"
            + "font-size:18px;font-weight:bold;color:#073653;'></td></tr></table>"
            + "</td></tr>"

            // title
            + "<tr><td align='center' style='padding:32px 34px 0;'>"
            + "<h1 class='ink' style='margin:0 0 8px;font-size:25px;color:#102a43;'>Reset Your Password</h1>"
            + "<p class='muted' style='margin:0;font-size:15px;color:#52667a;'>"
            + "Use this one-time password to continue.</p></td></tr>"

            // greeting + OTP
            + "<tr><td style='padding:26px 34px 6px;'>"
            + "<p class='ink' style='margin:0 0 10px;font-size:16px;font-weight:bold;color:#102a43;'>Dear "
            + name + ",</p>"
            + "<p class='muted' style='margin:0 0 24px;font-size:15px;line-height:1.7;color:#52667a;'>"
            + "We received a request to reset your MU Campus Scheduler password. "
            + "Enter this OTP on the verification page:</p>"
            + "<table role='presentation' align='center' cellpadding='0' cellspacing='8' style='margin:0 auto 10px;'>"
            + "<tr>" + boxes + "</tr></table>"
            + "<p class='muted' align='center' style='margin:0 0 24px;font-size:14px;color:#52667a;'>"
            + "Valid for <strong>2 minutes</strong></p>"

            // security note
            + "<table role='presentation' width='100%' cellpadding='0' cellspacing='0'><tr>"
            + "<td class='tip' style='padding:14px 16px;background:#fff7e0;border-left:4px solid #f0a500;"
            + "border-radius:6px;font-size:13px;line-height:1.7;color:#6b4e00;'>"
            + "<strong>Keep this code private.</strong> Never share it with anyone. "
            + "If you did not request a password reset, ignore this email &mdash; your password will not change."
            + "</td></tr></table>"

            // signature
            + "<p class='muted' style='margin:24px 0 0;font-size:14px;color:#52667a;'>Regards,<br>"
            + "<strong class='brand' style='font-size:16px;color:#073653;'>Team Marwadi University</strong></p>"
            + "<div style='height:28px;line-height:28px;'>&nbsp;</div>"
            + "</td></tr>"

            // footer
            + "<tr><td align='center' bgcolor='#073653' style='background:#073653;padding:18px 24px;'>"
            + "<p style='margin:0;font-size:12px;line-height:1.8;color:#c9dce9;'>"
            + "This is an automated message from the MU Campus Scheduler.<br>"
            + "Please do not reply to this email.</p></td></tr>"

            + "</table></td></tr></table></body></html>";
    }

    /** Make text safe to place inside HTML. */
    

    private void clearState(HttpSession s) {
        for (String k : new String[]{"fpUserId", "fpRole", "fpMasked", "fpOtp",
                                     "fpSentAt", "fpExpiry", "fpAttempts", "fpVerified"})
            s.removeAttribute(k);
    }
}
