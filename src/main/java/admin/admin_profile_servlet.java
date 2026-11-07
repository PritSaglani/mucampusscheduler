package admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin_profile")
public class admin_profile_servlet extends HttpServlet {
    protected void doGet(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException{
        

        HttpSession session = request.getSession(false); 
        //false che atle new session creeate no thay existing session call thase
        String adminid = (session != null) ? (String) session.getAttribute("userid") : null; 
        //jo existing session hase toh emathi userid nu attribute get thase baki adminid null thay jase

        if (adminid == null) {
            //jo adminid null hse atle session exist nay krtu hoy toh user login page upar redirect thay jase
            response.sendRedirect(request.getContextPath()+"/login_servlet");
            return;
        }
        try(Connection con = login_database.dbconnection.getConnection()){
            
            

            // je admin nu session existing hse ani bdhi details database ma thi backend ma lai lesu
            String sql = "select * from admin where id = ?";
            PreparedStatement ps =con.prepareStatement(sql);
            ps.setString(1, adminid);

            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                
                 
                // je value datbase ma thi maydi ane apde key value pair ma store kri desu
                request.setAttribute("adminid", rs.getString("id"));
                request.setAttribute("name", rs.getString("name"));
                request.setAttribute("pass", rs.getString("password"));
                request.setAttribute("email", rs.getString("email"));
            }
            else {

                    // jo database ma ee admin no record nay hoy toh apde errormessage store/set kri desu
                    request.setAttribute("errorMessage", "Admin record not found.");
            }

            // attribute set thay jaay pchi admin_profile.jsp upar request forward thay jase
            RequestDispatcher rd = request.getRequestDispatcher("admin/a_pages/admin_profile.jsp");
            rd.forward(request, response);
        }    
        catch (Exception e) {
            // TODO: handle exception
            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Database Error</h2>"+
                "<p>" + e.getMessage() + "</p>"
            );
        }
    }
}
