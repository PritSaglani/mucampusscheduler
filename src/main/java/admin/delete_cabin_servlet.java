package admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/delete_cabin")
public class delete_cabin_servlet extends HttpServlet {
    public void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException{

        //display_cabin.jsp mathi delete vada form ma thi facultyName(je faculty delete krvani hoy ae) vadu parameter get thay che
        String f_name = request.getParameter("facultyName");
        
        try{
            
            Connection con = login_database.dbconnection.getConnection();

            // db ma thi user ae je facultyname kidhi hoy ae  cabin delete krva mate
            String sql = "Delete from cabin where faculty_name = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, f_name);
            int x = ps.executeUpdate();

            if(x>0)
                // jo  delete thay jase toh x ni value 1 thase to pchi apde user ne /faculty upar redirect krsu ane sathe delete=true pn url ma add kri desu 
                response.sendRedirect(request.getContextPath() + "/faculty?delete=true");
            else

                //jo delete nay thay toh user directly /faculty upar redirect thay jase 
                response.sendRedirect(request.getContextPath() + "/faculty");
            
            con.close();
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
