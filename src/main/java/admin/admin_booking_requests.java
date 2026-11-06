package admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import emails.bookingdecisionemail;
import emails.emailutil;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import login_database.dbconnection;

/*
   Uses your audi_booking table (per_id, aud_id, date, slot, reason, bookedby, request_date, status)
   and the faculty table (fac_id, f_name) to show the professor's name.

   pending  -> shown on this page
   approve  -> status becomes 'approved'  (the hall turns red on the professor and admin pages)
   cancel   -> the row is deleted
*/
@WebServlet("/admin_booking_requests")
public class admin_booking_requests extends HttpServlet {

    // ---------- page opens ----------
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // each item: { per_id, professor name, aud_id, date, slot, reason, request_date
        // }
        List<String[]> requests = new ArrayList<>();

        try {
            Connection con = dbconnection.getConnection();
            PreparedStatement pst = con.prepareStatement("DELETE FROM audi_booking WHERE date < CURDATE()");
                pst.executeUpdate();

            String sql = "SELECT a.per_id, f.f_name, a.aud_id, a.date, a.slot, a.reason, a.request_date "
                    + "FROM audi_booking a LEFT JOIN faculty f ON f.fac_id = a.per_id "
                    + "WHERE a.status='pending' ORDER BY a.request_date, a.date, a.slot";
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                requests.add(new String[] {
                        rs.getString("per_id"),
                        rs.getString("f_name"),
                        rs.getString("aud_id"),
                        rs.getString("date"),
                        rs.getString("slot"),
                        rs.getString("reason"),
                        rs.getString("request_date")
                });
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Could not load the requests. Please try again.");
        }

        // message shown after approve / cancel (set by the redirect in doPost)
        String done = request.getParameter("done");
        if ("approved".equals(done))
            request.setAttribute("message", "Request approved. The hall is now booked.");
        if ("cancelled".equals(done))
            request.setAttribute("message", "Request cancelled and removed.");
        if ("taken".equals(done))
            request.setAttribute("error", "Not approved: that hall is already booked for this date and time.");

        request.setAttribute("requests", requests);
        RequestDispatcher rd = request.getRequestDispatcher("/admin/a_pages/admin_booking_requests.jsp");
        rd.forward(request, response);
    }

    // ---------- admin confirmed Approve or Cancel ----------
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String perId = request.getParameter("perId");
        String audId = request.getParameter("audId");
        String dayOrDate = request.getParameter("dayOrDate");
        String slot = request.getParameter("slot");

        String result = "";

        try {
            Connection con = dbconnection.getConnection();
            String profName = "", profEmail = "", reason = "";
            PreparedStatement info = con.prepareStatement(
                    "SELECT f.f_name, f.u_mail AS email, a.reason FROM audi_booking a LEFT JOIN faculty f ON f.fac_id = a.per_id WHERE a.per_id=? AND a.aud_id=? AND a.date=? AND a.slot=? AND a.status='pending'");
            info.setString(1, perId);
            info.setString(2, audId);
            info.setString(3, dayOrDate);
            info.setString(4, slot);
            ResultSet ir = info.executeQuery();
            if (ir.next()) {
                profName = ir.getString("f_name");
                profEmail = ir.getString("email");
                reason = ir.getString("reason");
            }
            ir.close();
            info.close();
            if (action.equals("approve")) {
                // do not approve if the hall is already booked for that date and slot
                PreparedStatement chk = con.prepareStatement(
                        "SELECT aud_id FROM audi_booking WHERE aud_id=? AND date=? AND slot=? AND status='approved'");
                chk.setString(1, audId);
                chk.setString(2, dayOrDate);
                chk.setString(3, slot);

                if (chk.executeQuery().next()) {
                    result = "taken";
                } else {
                    PreparedStatement ps = con.prepareStatement(
                            "UPDATE audi_booking SET status='approved' WHERE per_id=? AND aud_id=? AND date=? AND slot=? AND status='pending'");
                    ps.setString(1, perId);
                    ps.setString(2, audId);
                    ps.setString(3, dayOrDate);
                    ps.setString(4, slot);
                    ps.executeUpdate();
                    result = "approved";
                }
            } else {
                PreparedStatement ps = con.prepareStatement(
                        "DELETE FROM audi_booking "
                                + "WHERE per_id=? AND aud_id=? AND date=? AND slot=? AND status='pending'");
                ps.setString(1, perId);
                ps.setString(2, audId);
                ps.setString(3, dayOrDate);
                ps.setString(4, slot);
                ps.executeUpdate();
                result = "cancelled";
            }
            if (("approved".equals(result) || "cancelled".equals(result))
                    && profEmail != null && !profEmail.trim().isEmpty()) {
                boolean approved = "approved".equals(result);
                try {
                    emails.emailutil.sendEmail(
                            profEmail.trim(),
                            emails.bookingdecisionemail.subject(approved, audId, dayOrDate),
                            emails.bookingdecisionemail.build(approved, profName, audId, dayOrDate, slot, reason));
                } catch (Exception mailEx) {
                    mailEx.printStackTrace(); // booking change is already saved; only the email failed
                }
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // back to the list
        response.sendRedirect(request.getContextPath() + "/admin_booking_requests?done=" + result);
    }
}
