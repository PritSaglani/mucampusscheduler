package student;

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

@WebServlet("/student_profile")
public class s_profile_servlet extends HttpServlet{
    protected  void doGet(HttpServletRequest request , HttpServletResponse response) throws IOException , ServletException{
       HttpSession session = request.getSession(false); 
       String s_id = (session != null) ? (String) session.getAttribute("userid") : null;

        if (s_id == null) {
            response.sendRedirect(request.getContextPath()+"/login_servlet");
            return;
        }
        try(Connection con = login_database.dbconnection.getConnection()){
            
            String sql = "select * from student where Enroll_no = ?";
            PreparedStatement ps =con.prepareStatement(sql);
            ps.setString(1, s_id);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
             request.setAttribute("firstName", rs.getString("F_name")); 
             request.setAttribute("middleName", rs.getString("M_name"));  
             request.setAttribute("lastName", rs.getString("L_name")); 
             request.setAttribute("gender", rs.getString("Gender"));   
             request.setAttribute("dob", rs.getString("DOB")); 
             request.setAttribute("bloodGroup", rs.getString("Blood_group")); 
             request.setAttribute("enrollNo", rs.getString("Enroll_no"));
             request.setAttribute("grNo", rs.getString("Gr_no"));
             request.setAttribute("stream", rs.getString("stream"));   
             request.setAttribute("studentClass", rs.getString("class")); 
             request.setAttribute("batch", rs.getString("Batch")); 
             request.setAttribute("mobileNo", rs.getString("Mo_no")); 
             request.setAttribute("personalMail", rs.getString("P_mail")); 
             request.setAttribute("universityMail", rs.getString("U_mail")); 
             request.setAttribute("country", rs.getString("Country"));
             request.setAttribute("state", rs.getString("State")); 
             request.setAttribute("city", rs.getString("City"));  
             request.setAttribute("fatherNumber", rs.getString("F_no")); 
             request.setAttribute("fatherOccupation", rs.getString("F_occup")); 
             request.setAttribute("motherName", rs.getString("Mo_name")); 
             request.setAttribute("password", rs.getString("Pass")); 
            }
            else {
                    request.setAttribute("errorMessage", "Admin record not found.");
            }
            RequestDispatcher rd = request.getRequestDispatcher("student/s_pages/student_profile.jsp");
            rd.forward(request, response);
        }catch(Exception e){
             e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Database Error</h2>"+
                "<p>" + e.getMessage() + "</p>"
            );
        }

    }
}