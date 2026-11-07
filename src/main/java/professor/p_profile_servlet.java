package professor;

import java.io.IOException;
import java.rmi.ServerException;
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

@WebServlet("/professor_profile")
public class p_profile_servlet extends HttpServlet {
    protected void doGet(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException{
        
        HttpSession session = request.getSession(false);
        String p_id = (session != null) ? (String) session.getAttribute("userid") : null;

        if (p_id == null) {
            response.sendRedirect(request.getContextPath()+"/login_servlet");
            return;
        }
        try(Connection con = login_database.dbconnection.getConnection()){
           
            
            String sql = "select * from faculty where Fac_id = ?";
            PreparedStatement ps =con.prepareStatement(sql);
            ps.setString(1, p_id);

            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                request.setAttribute("firstName", rs.getString("F_name"));
                request.setAttribute("middleName", rs.getString("M_name"));
                request.setAttribute("lastName", rs.getString("L_name"));
                request.setAttribute("gender", rs.getString("Gender"));
                request.setAttribute("dob", rs.getString("DOB"));
                request.setAttribute("bloodGroup", rs.getString("Blood_group"));
                request.setAttribute("facultyId", rs.getString("Fac_id"));
                request.setAttribute("department", rs.getString("Dept"));
                request.setAttribute("facultyRole", rs.getString("F_role"));
                request.setAttribute("qualification", rs.getString("qualification"));
                request.setAttribute("experienceYear", rs.getString("Exp_yr"));
                request.setAttribute("joiningDate", rs.getString("J_date"));
                request.setAttribute("location", rs.getString("loc"));
                request.setAttribute("mobileNo", rs.getString("Mo_no"));
                request.setAttribute("personalMail", rs.getString("P_mail"));
                request.setAttribute("universityMail", rs.getString("U_mail"));
                request.setAttribute("country", rs.getString("Country"));
                request.setAttribute("state", rs.getString("State"));
                request.setAttribute("city", rs.getString("City"));
                request.setAttribute("password", rs.getString("Pass"));
            }
            else {
                    request.setAttribute("errorMessage", "Admin record not found.");
            }
            RequestDispatcher rd = request.getRequestDispatcher("professor/p_pages/professor_profile.jsp");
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
