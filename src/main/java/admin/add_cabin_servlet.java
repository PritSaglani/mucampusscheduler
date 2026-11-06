package admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/add_cabin")
public class add_cabin_servlet extends HttpServlet {
    protected void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException{
        
        //display_cabin.jsp ma add vada form mathi facultyName and cabinLocation ama get thay che
        String name = request.getParameter("facultyName");
        String location = request.getParameter("cabinLocation");

        try {
            Connection con = login_database.dbconnection.getConnection();
            String sql = "insert into cabin values(?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1,name);
            ps.setString(2,location);
            int x = ps.executeUpdate();
            

            // getContextPath - to get path of directive dynamically
            if(x>0)
                response.sendRedirect(request.getContextPath() + "/faculty?added=true"); 
            // jo faculty add thay toh x ni value 1 thay atle redirect time ae url ma added=true add thay jaay
            else
                response.sendRedirect(request.getContextPath() + "/faculty");
            // jo add no thyu hoy toh direct /faculty ae redirect thay jaay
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
