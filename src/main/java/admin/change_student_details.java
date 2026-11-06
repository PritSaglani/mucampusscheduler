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

@WebServlet("/change_student_details")
public class change_student_details extends HttpServlet {
    public void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException,IOException{
        String enroll = request.getParameter("enrollNo");
        try{

            Connection con = login_database.dbconnection.getConnection();
            String sql = "Select * from student where Enroll_no=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, enroll);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                request.setAttribute("firstName", rs.getString("F_name")); 
                request.setAttribute("middleName", rs.getString("M_name"));  
                request.setAttribute("lastName", rs.getString("L_name")); 
                request.setAttribute("gender", rs.getString("Gender"));   
                request.setAttribute("dob", rs.getString("DOB")); 
                request.setAttribute("bloodGroup", rs.getString("Blood_group")); 
                request.setAttribute("enrollmentNo", rs.getString("Enroll_no"));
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
                request.setAttribute("fatherNo", rs.getString("F_no")); 
                request.setAttribute("fatherOccupation", rs.getString("F_occup")); 
                request.setAttribute("motherName", rs.getString("Mo_name")); 
                request.setAttribute("password", rs.getString("Pass")); 

                RequestDispatcher rd = request.getRequestDispatcher("admin/a_pages/edit_student_details.jsp");
                rd.forward(request, response);
            }
            else{
                
                request.setAttribute(
                    "enrollNo",enroll);
                request.setAttribute("notFound", "true");
                RequestDispatcher rd = request.getRequestDispatcher("admin/a_pages/change_student_details.jsp");
                rd.forward(request, response);
            }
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
