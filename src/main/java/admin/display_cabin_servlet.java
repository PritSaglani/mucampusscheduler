package admin;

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

@WebServlet("/faculty")
public class display_cabin_servlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        //faculty name ane location store krva mate apde bey na separated list create kri chi
        List<String> facultyNames = new ArrayList<>();
        List<String> locations = new ArrayList<>();
        
        //jo user ae search kayru hse to display_cabin.jsp ma thi user ae je search kayru hse ee ama facultyName na attribute thi get kri lesu
        String search = request.getParameter("facultyName");

        //jo search variable ma kaay hse means user ae kaay search kayru hse toh searching true thase netar false
        boolean searching = search != null && !search.trim().isEmpty();

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = login_database.dbconnection.getConnection();

            //jyare searching false hse tyare atle user ae kaay search nay kayru hoy tyare aa if run thase
            if (!searching) {

                // search nath thyu atle bdhi name,location display krva ni query lakhsu ane faculty na namewise order krsu
                String sql = "SELECT faculty_name, location FROM cabin ORDER BY faculty_name";
                ps = con.prepareStatement(sql);

            } 
            
            //jyare user ae kaay search kayru hse tyare else run thase
            else {
                
                //user ae je search kayru hse ee pattern thi jetli faulty name match thati hse ee bdha name display krva ni query lakhsu
                String sql = "SELECT faculty_name, location FROM cabin WHERE LOWER(faculty_name) LIKE LOWER(?) ORDER BY faculty_name";
                ps = con.prepareStatement(sql);
                ps.setString(1, "%" + search.trim() + "%");
            }

            rs = ps.executeQuery();

            while (rs.next()) {

                //jetli value maydi hse ane separateky name and location na list ma add kri desu
                facultyNames.add(rs.getString("faculty_name"));
                locations.add(rs.getString("location"));
            }

            //name and location bey list attribute ma set kri desu
            request.setAttribute("facultyNames", facultyNames);
            request.setAttribute("locations", locations);
            // ama je user ae search kayru hoy ee backend mathi pachu jsp ma jaay atle search baar ma je search thyu hoy eej rye
            request.setAttribute("searchTerm", searching ? search.trim() : "");

            //user ne display_cabin.jsp upar forward kri desu
            RequestDispatcher rd = request.getRequestDispatcher("admin/a_pages/display_cabin.jsp");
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