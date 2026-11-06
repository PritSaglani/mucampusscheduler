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

@WebServlet("/delete_professor_servlet")
public class delete_professor_servlet extends HttpServlet {
    public void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException{
        String facultyId = request.getParameter("facultyId");
        try{
            Connection con = login_database.dbconnection.getConnection();
            String sql1 = "Delete from faculty where fac_id=?";
            String sql2 = "Delete from login where login_id=?";
            PreparedStatement ps1 = con.prepareStatement(sql1);
            PreparedStatement ps2 = con.prepareStatement(sql2);
            ps1.setString(1,facultyId);
            ps2.setString(1,facultyId);
            int x = ps1.executeUpdate();
            int y = ps2.executeUpdate();
            request.setAttribute("dltmsg","true");
            RequestDispatcher rd = request.getRequestDispatcher("admin/a_pages/change_professor_details.jsp");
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
