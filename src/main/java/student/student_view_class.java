package student;   // use the same package as your other student servlets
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

import login_database.dbconnection;

@WebServlet("/student_view_class")
public class student_view_class extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String floor     = request.getParameter("floor");
        String dayOrDate = request.getParameter("dayOrDate");   // "2026-10-20"
        String slot      = request.getParameter("slot");        // "07:30-08:30"

        if (floor == null) floor = "0";

        // roomId -> "booked"  (students only see booked or available)
        Map<String, String> bookedRooms = new HashMap<>();

        // First time the page opens there is no date or slot yet.
        // The JSP works them out and sends the browser back here with them.
        if (dayOrDate != null && slot != null) {
            try(Connection con = login_database.dbconnection.getConnection()) {
                

                // part 1: permanent bookings on that date's weekday
                String sql1 = "SELECT room_id FROM per_booked WHERE floor=? AND day=DAYNAME(?) AND slot=?";
                PreparedStatement ps1 = con.prepareStatement(sql1);
                ps1.setString(1, floor);
                ps1.setString(2, dayOrDate);
                ps1.setString(3, slot);

                ResultSet rs1 = ps1.executeQuery();
                while (rs1.next()) {
                    bookedRooms.put(rs1.getString("room_id"), "booked");
                }

                // part 2: temporary bookings for exactly that date and slot
                String sql2 = "SELECT room_id FROM tem_booked WHERE floor=? AND booking_date=? AND slot=?";
                PreparedStatement ps2 = con.prepareStatement(sql2);
                ps2.setString(1, floor);
                ps2.setString(2, dayOrDate);
                ps2.setString(3, slot);

                ResultSet rs2 = ps2.executeQuery();
                while (rs2.next()) {
                    bookedRooms.put(rs2.getString("room_id"), "booked");
                }

                
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // give the booked rooms to the JSP and open the page
        request.setAttribute("bookedRooms", bookedRooms);
        RequestDispatcher rd = request.getRequestDispatcher("/student/s_pages/student_view_class.jsp");
        rd.forward(request, response);
    }
}
