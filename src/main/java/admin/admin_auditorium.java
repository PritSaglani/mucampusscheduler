package admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import login_database.dbconnection;

@WebServlet("/admin_auditorium")
public class admin_auditorium extends HttpServlet {

    // ---------- page opens / date or slot changes ----------
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String dayOrDate = request.getParameter("dayOrDate");
        String slot = request.getParameter("slot");

        Map<String, String> bookedAuds = new HashMap<>();

        if (dayOrDate != null && slot != null) {
            try {
                Connection con = dbconnection.getConnection();

                String sql = "SELECT aud_id, bookedby FROM audi_booking WHERE date=? AND slot=? AND status='approved'";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, dayOrDate);
                ps.setString(2, slot);

                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    bookedAuds.put(rs.getString("aud_id"), rs.getString("bookedby"));
                }

                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // give the booked auditoriums to the JSP and open the page
        request.setAttribute("bookedAuds", bookedAuds);
        RequestDispatcher rd = request.getRequestDispatcher("/admin/a_pages/admin_auditorium.jsp");
        rd.forward(request, response);
    }

    // ---------- admin clicked Book Auditorium or Delete booking ----------
        protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String adminid = (session != null) ? (String) session.getAttribute("userid") : null;

        String action    = request.getParameter("action");
        String audId     = request.getParameter("audId");
        String dayOrDate = request.getParameter("dayOrDate");
        String slot      = request.getParameter("slot");
        String reason    = request.getParameter("reason");

        try {
            Connection con = dbconnection.getConnection();

            if (action.equals("book")) {
                // booking needs a reason
                if (reason != null && !reason.trim().isEmpty()) {
                    reason = reason.trim();
                    if (reason.length() > 300) reason = reason.substring(0, 300);

                    PreparedStatement ps = con.prepareStatement(
                            "INSERT INTO audi_booking VALUES (?,?,?,?,?,?,CURDATE(),?)");
                    ps.setString(1, adminid);
                    ps.setString(2, audId);
                    ps.setString(3, dayOrDate);
                    ps.setString(4, slot);
                    ps.setString(5, reason);
                    ps.setString(6, "admin");
                    ps.setString(7, "approved");
                    ps.executeUpdate();
                }
            } else {
                // find who booked it, so a professor gets the cancellation mail
                PreparedStatement psp = con.prepareStatement(
                        "SELECT per_id, bookedby FROM audi_booking WHERE aud_id=? AND date=? AND slot=? AND status='approved'");
                psp.setString(1, audId);
                psp.setString(2, dayOrDate);
                psp.setString(3, slot);
                ResultSet rsp = psp.executeQuery();

                if (rsp.next() && "professor".equals(rsp.getString("bookedby"))) {
                    try {
                        String id = rsp.getString("per_id");
                      

                        PreparedStatement pse = con.prepareStatement("SELECT f_name, u_mail FROM faculty WHERE fac_id=?");
                        pse.setString(1, id);
                        ResultSet rse = pse.executeQuery();

                        if (!rse.next()) {
                        } else {
                            String name = rse.getString("f_name");
                            String email = rse.getString("u_mail");

                            String body = emails.emailutil.createCancellationEmail(name, audId, dayOrDate, slot);
                            emails.emailutil.sendEmail(email, "Location Booking Cancellation", body);
                        }
                    } catch (Throwable e) {
                        System.out.println("EMAIL FAILED: " + e);
                        e.printStackTrace();
                    }
                }

                // delete the booking (admin or professor)
                PreparedStatement ps = con.prepareStatement(
                        "DELETE FROM audi_booking WHERE aud_id=? AND date=? AND slot=? AND status='approved'");
                ps.setString(1, audId);
                ps.setString(2, dayOrDate);
                ps.setString(3, slot);
                ps.executeUpdate();
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // go back to the same date and slot
        response.sendRedirect(request.getContextPath() + "/admin_auditorium?dayOrDate=" + dayOrDate
                + "&slot=" + slot);
    }
}
