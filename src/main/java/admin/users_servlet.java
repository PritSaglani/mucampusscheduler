package admin;

import java.io.IOException;
import java.net.http.HttpRequest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/users")
public class users_servlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
        try
        {
            Connection con = login_database.dbconnection.getConnection();
            // sql query for counting total number of rows or total admin from admin table
            String asql = "select count(*) as total_admin from admin";
            // sql query for counting total number of rows or total student from student table
            String ssql = "select count(*) as total_student from student"; 
            // sql query for counting total number of rows or total faculty from faculty table           
            String psql = "select count(*) as total_faculty from faculty";
            PreparedStatement aps = con.prepareStatement(asql);
            PreparedStatement sps = con.prepareStatement(ssql);
            PreparedStatement pps = con.prepareStatement(psql);
            ResultSet ars = aps.executeQuery();
            ResultSet srs = sps.executeQuery();
            ResultSet prs = pps.executeQuery();
            ars.next();
            srs.next();
            prs.next();
            int admin_count = ars.getInt(1); // storing the value in local variable which we get by executing the query
            int student_count = srs.getInt(1); // storing the value in local variable which we get by executing the query
            int professor_count = prs.getInt(1); // storing the value in local variable which we get by executing the query
            // setting the attribute of admin_count , student_count , professor_count
            request.setAttribute("admin", admin_count);
            request.setAttribute("student", student_count);
            request.setAttribute("professor", professor_count);
            // dispatching the request to users.jsp
            RequestDispatcher rd = request.getRequestDispatcher("admin/a_pages/users.jsp");
            rd.forward(request, response);
            // closing all the connection to prevent data leaks
            aps.close();
            sps.close();
            pps.close();
            ars.close();
            srs.close();
            prs.close();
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
