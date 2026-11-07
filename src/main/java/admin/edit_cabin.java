package admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/edit_cabin")
public class edit_cabin extends HttpServlet {
    protected void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException{

        //jyare user display_cabin.jsp ma edit click krse tyare form mathi facultyName ane cabinLocation vada parameter ama get krsu
        String f_name = request.getParameter("facultyName");
        String f_location = request.getParameter("cabinLocation");

        try(Connection con = login_database.dbconnection.getConnection()){
            

            //user ae je faculty select kri hse ana name thi new location apde db ma update kri desu
            String sql = "update cabin set location = ? where faculty_name = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1,f_location);
            ps.setString(2,f_name);
            int x = ps.executeUpdate();

            if(x>0)
                //jo location edit thay he toh x=1 thase tyare user ne /faculty upar redirect kri desu ane url ma edit=true append kri desu
                response.sendRedirect(request.getContextPath() + "/faculty?edit=true");
            else
                // jo location edit nay thay toh user ne normally /faculty upar redirect kri desu
                response.sendRedirect(request.getContextPath() + "/faculty");
        }
        catch(Exception e){
            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Database Error</h2>"+
                "<p>" + e.getMessage() + "</p>"
            );
        }
    }

}
