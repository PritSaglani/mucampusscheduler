package admin;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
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

@WebServlet("/reserve_class")
public class reserve_class extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String floor       = request.getParameter("floor");
        String bookingType = request.getParameter("bookingType");
        String dayOrDate   = request.getParameter("dayOrDate");
        String slot        = request.getParameter("slot");

        // first time the page opens, nothing is sent, so use these
        if (floor == null)       floor = "0";
        if (bookingType == null) bookingType = "permanent";
        if (dayOrDate == null)   dayOrDate = "Monday";
        if (slot == null)        slot = "07:30-08:30";

        Map<String, String> bookedRooms = new HashMap<>();

        try {
            Connection con = dbconnection.getConnection();
            if (bookingType.equals("permanent")) {

                // PERMANENT: only permanent bookings for that day and slot
                String sql= "SELECT room_id, bookedby FROM per_booked WHERE floor=? AND day=? AND slot=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, floor);
                ps.setString(2, dayOrDate);                
                ps.setString(3, slot);

                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    bookedRooms.put(rs.getString("room_id"), rs.getString("bookedby"));
                }

            } else {
                
                String sql1 = "SELECT room_id, bookedby FROM per_booked WHERE floor=? AND day=DAYNAME(?) AND slot=?"; 
                // TEMPORARY, part 1: permanent bookings on that date's weekday
                PreparedStatement ps1 = con.prepareStatement(sql1);
                ps1.setString(1, floor);
                ps1.setString(2, dayOrDate);               
                ps1.setString(3, slot);

                ResultSet rs1 = ps1.executeQuery();
                while (rs1.next()) {
                    bookedRooms.put(rs1.getString("room_id"), rs1.getString("bookedby"));
                }

                String sql2 = "SELECT room_id, bookedby FROM tem_booked WHERE floor=? AND booking_date=? AND slot=?";
                // TEMPORARY, part 2: temporary bookings for exactly that date and slot
                PreparedStatement ps2 = con.prepareStatement(sql2);
                ps2.setString(1, floor);
                ps2.setString(2, dayOrDate);              
                ps2.setString(3, slot);

                ResultSet rs2 = ps2.executeQuery();
                while (rs2.next()) {
                    bookedRooms.put(rs2.getString("room_id"), rs2.getString("bookedby"));
                }
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // give the booked rooms to the JSP and open the page
        request.setAttribute("bookedRooms", bookedRooms);
        RequestDispatcher rd = request.getRequestDispatcher("/admin/a_pages/reserve_class.jsp");
        rd.forward(request, response);
    }

    // ---------- admin clicked Book or Delete ----------
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false); 
        String adminid = (session != null) ? (String) session.getAttribute("userid") : null; 
        String action      = request.getParameter("action");   // "book" or "delete"
        String roomId      = request.getParameter("roomId");
        String floor       = request.getParameter("floor");
        String bookingType = request.getParameter("bookingType");
        String dayOrDate   = request.getParameter("dayOrDate");
        String slot        = request.getParameter("slot");

        try(Connection con = login_database.dbconnection.getConnection()) {
            

            PreparedStatement ps;

            if (bookingType.equals("permanent")) {
                if (action.equals("book")) {
                    ps = con.prepareStatement(
                            "INSERT INTO per_booked VALUES (?,?,?,?,?,?)");
                    ps.setString(1, adminid);
                    ps.setString(2, roomId);
                    ps.setString(3, floor);
                    ps.setString(4, dayOrDate);
                    ps.setString(5, slot);
                    ps.setString(6, "admin");
                } else {
                    ps = con.prepareStatement(
                            "DELETE FROM per_booked WHERE room_id=? AND day=? AND slot=?");
                    ps.setString(1, roomId);
                    ps.setString(2, dayOrDate);
                    ps.setString(3, slot);
                }
            } else {
                if (action.equals("book")) {
                    ps = con.prepareStatement(
                            "INSERT INTO tem_booked VALUES (?,?,?,?,?,?)");
                    ps.setString(1, adminid);
                    ps.setString(2, roomId);
                    ps.setString(3, floor);
                    ps.setString(4, dayOrDate);
                    ps.setString(5, slot);
                    ps.setString(6, "admin");
                    PreparedStatement pst = con.prepareStatement("DELETE FROM tem_booked WHERE booking_date < CURDATE()");
                    pst.executeUpdate();
                } else {
                    ps = con.prepareStatement(
                            "DELETE FROM tem_booked WHERE room_id=? AND booking_date=? AND slot=?");
                    ps.setString(1, roomId);
                    ps.setString(2, dayOrDate);
                    ps.setString(3, slot);
                }
            }

            ps.executeUpdate();
            
        } catch (Exception e) {
            e.printStackTrace();
        }

        // go back to the same page view
        response.sendRedirect(request.getContextPath() + "/reserve_class?floor=" + floor
                + "&bookingType=" + bookingType + "&dayOrDate=" + dayOrDate + "&slot=" + slot);
    }
}
