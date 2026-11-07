package professor;   // use the same package as your other professor servlets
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


@WebServlet("/prof_auditorium")
public class prof_auditorium extends HttpServlet {

    // ---------- page opens / date or slot changes ----------
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String dayOrDate = request.getParameter("dayOrDate");  
        String slot      = request.getParameter("slot");        

        // auditoriumId -> "booked"
        Map<String, String> bookedAuds = new HashMap<>();

        // First time the page opens there is no date or slot yet.
        // The JSP works them out and sends the browser back here with them.
        if (dayOrDate != null && slot != null) {
            try {
                Connection con = dbconnection.getConnection();

                String sql = "SELECT aud_id FROM audi_booking WHERE date=? AND slot=? AND status='approved'";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, dayOrDate);
                ps.setString(2, slot);

                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    bookedAuds.put(rs.getString("aud_id"), "booked");
                }

                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // give the booked auditoriums to the JSP and open the page
        request.setAttribute("bookedAuds", bookedAuds);
        RequestDispatcher rd = request.getRequestDispatcher("/professor/p_pages/prof_auditorium.jsp");
        rd.forward(request, response);
    }

    // ---------- professor clicked Send Request ----------
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String profid = (session != null) ? (String) session.getAttribute("userid") : null;

        String audId     = request.getParameter("audId");
        String dayOrDate = request.getParameter("dayOrDate");
        String slot      = request.getParameter("slot");
        String reason    = request.getParameter("reason");

        boolean sent = false;
        if (reason != null && !reason.trim().isEmpty()) {
            reason = reason.trim();
            if (reason.length() > 300) reason = reason.substring(0, 300);

            try(Connection con = login_database.dbconnection.getConnection()) {
                

                PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO audi_booking VALUES (?,?,?,?,?,?,CURDATE(),?)");
                ps.setString(1, profid);
                ps.setString(2, audId);
                ps.setString(3, dayOrDate);
                ps.setString(4, slot);
                ps.setString(5, reason);
                ps.setString(6, "professor");
                ps.setString(7, "pending");
                ps.executeUpdate();
                sent = true;

                
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // go back to the same date and slot; sent=1 makes the page show the success alert
        response.sendRedirect(request.getContextPath() + "/prof_auditorium?dayOrDate=" + dayOrDate
                + "&slot=" + slot + (sent ? "&sent=1" : ""));
    }
}
