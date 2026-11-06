package student;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/student_cabin")
public class student_cabin_servlet extends HttpServlet {
    
     @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<String> facultyNames = new ArrayList<>();
        List<String> locations = new ArrayList<>();

        String search = request.getParameter("facultyName");
        boolean searching = search != null && !search.trim().isEmpty();

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = login_database.dbconnection.getConnection();

            if (!searching) {
                // Page opened normally: show all faculty
                String sql = "SELECT faculty_name, location FROM cabin ORDER BY faculty_name";
                ps = con.prepareStatement(sql);

            } else {
                // User searched: partial, case-insensitive match
                String sql = "SELECT faculty_name, location FROM cabin WHERE LOWER(faculty_name) LIKE LOWER(?) ORDER BY faculty_name";
                ps = con.prepareStatement(sql);
                //setting condittion of like predicate
                ps.setString(1, "%" + search.trim() + "%");
            }

            rs = ps.executeQuery();

            while (rs.next()) {
                // adding faculy name and location to respective list from databse
                facultyNames.add(rs.getString("faculty_name"));
                locations.add(rs.getString("location"));
            }

            request.setAttribute("facultyNames", facultyNames);
            request.setAttribute("locations", locations);
            // ama je user ae search kayru hoy ee backend mathi pachu jsp ma jaay atle search baar ma je search thyu hoy eej rye
            request.setAttribute("searchTerm", searching ? search.trim() : "");


            RequestDispatcher rd = request.getRequestDispatcher("student/s_pages/student_display_cabin.jsp");
            rd.forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Database Error</h2>"+
                "<p>" + e.getMessage() + "</p>"
            );

        } finally {

            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } 
            catch (Exception e) {
                e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Database Error</h2>"+
                "<p>" + e.getMessage() + "</p>"
            );
            }
        }
    }
}
