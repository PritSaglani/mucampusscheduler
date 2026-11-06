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

@WebServlet("/change_professor_details")
public class change_professor_details extends HttpServlet {
    public void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException{
        String fid = request.getParameter("facultyId");
        try{

            Connection con = login_database.dbconnection.getConnection();
            String sql = "Select * from faculty where Fac_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, fid);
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
                request.setAttribute("experience", rs.getString("Exp_yr"));
                request.setAttribute("joiningDate", rs.getString("J_date"));
                request.setAttribute("cabinLocation", rs.getString("loc"));
                request.setAttribute("contactNo", rs.getString("Mo_no"));
                request.setAttribute("personalMail", rs.getString("P_mail"));
                request.setAttribute("professionalMail", rs.getString("U_mail"));
                request.setAttribute("country", rs.getString("Country"));
                request.setAttribute("state", rs.getString("State"));
                request.setAttribute("city", rs.getString("City"));
                request.setAttribute("password", rs.getString("Pass"));
                RequestDispatcher rd = request.getRequestDispatcher("admin/a_pages/edit_professor_details.jsp");
                rd.forward(request, response);
            }
            else{
                request.setAttribute("facultyId",fid);
                request.setAttribute("notFound", "true");
                RequestDispatcher rd = request.getRequestDispatcher("admin/a_pages/change_professor_details.jsp");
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
