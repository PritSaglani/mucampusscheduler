package admin;

import java.io.IOException;
import java.rmi.ServerException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/delete_student_servlet")
public class delete_student_servlet extends HttpServlet {
    public void doPost(HttpServletRequest request,HttpServletResponse response) throws ServerException,IOException{ 
        String enroll = request.getParameter("enrollmentNo");
        try(Connection con = login_database.dbconnection.getConnection()){
            
            String sql1 = "Delete from student where enroll_no=?";
            String sql2 = "Delete from login where login_id=?";
            PreparedStatement ps1 = con.prepareStatement(sql1);
            PreparedStatement ps2 = con.prepareStatement(sql2);
            ps1.setString(1,enroll);
            ps2.setString(1,enroll);
            int x = ps1.executeUpdate();
            int y = ps2.executeUpdate();
            request.setAttribute("dltmsg","true");
            RequestDispatcher rd = request.getRequestDispatcher("admin/a_pages/change_student_details.jsp");
            rd.forward(request, response);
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
