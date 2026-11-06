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

@WebServlet("/update_professor")
public class update_professor extends HttpServlet {
    public void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException{
        String facultyid = request.getParameter("facultyId");
        try{
                Connection con = login_database.dbconnection.getConnection();
                String firstname = request.getParameter("firstName");
                String middlename = request.getParameter("middleName");
                String lastname = request.getParameter("lastName");
                String gender = request.getParameter("gender");
                String dob = request.getParameter("dob");
                String bloodgroup = request.getParameter("bloodGroup");
                String department = request.getParameter("department");
                String facultyrole = request.getParameter("facultyRole");
                String qualification = request.getParameter("qualification");
                String experience = request.getParameter("experience");
                String joiningdate = request.getParameter("joiningDate");
                String cabinlocation = request.getParameter("cabinLocation");
                String contactno = request.getParameter("contactNo");
                String personalmail = request.getParameter("personalMail");
                String umail = request.getParameter("professionalMail");
                String country = request.getParameter("country");
                String state = request.getParameter("state");
                String city = request.getParameter("city");
                String facultypassword = request.getParameter("facultyPassword");

                String f_update = "update faculty set f_name=?,m_name=?,l_name=?,gender=?,dob=?,blood_group=?,dept=?,f_role=?,qualification=?,exp_yr=?,j_date=?,loc=?,mo_no=?,p_mail=?,u_mail=?,country=?,state=?,city=?,pass=? where fac_id=?";
                PreparedStatement f_ps = con.prepareStatement(f_update);
                f_ps.setString(1,firstname );
                f_ps.setString(2,middlename );
                f_ps.setString(3,lastname );
                f_ps.setString(4,gender );
                f_ps.setString(5,dob );
                f_ps.setString(6,bloodgroup );
                f_ps.setString(7,department );
                f_ps.setString(8,facultyrole );
                f_ps.setString(9,qualification );
                f_ps.setString(10,experience );
                f_ps.setString(11,joiningdate );
                f_ps.setString(12,cabinlocation );
                f_ps.setString(13,contactno );
                f_ps.setString(14,personalmail );
                f_ps.setString(15,umail );
                f_ps.setString(16,country );
                f_ps.setString(17,state );
                f_ps.setString(18,city );
                f_ps.setString(19,facultypassword );
                f_ps.setString(20,facultyid );

                int x = f_ps.executeUpdate();

                String l_update = "update login set name =?,password=?,email=? where login_id=?";
                PreparedStatement l_ps = con.prepareStatement(l_update);

                l_ps.setString(1, firstname);
                l_ps.setString(2, facultypassword);
                l_ps.setString(3,umail);
                l_ps.setString(4, facultyid);

                int y = l_ps.executeUpdate();

                request.setAttribute("update", "true");
                RequestDispatcher rd = request.getRequestDispatcher("admin/a_pages/change_professor_details.jsp");
                rd.forward(request, response);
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
