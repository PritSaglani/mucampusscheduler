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

@WebServlet("/update_student")
public class update_student extends HttpServlet{
    public void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException{
        String enroll = request.getParameter("enrollmentNo");
        try{
            Connection con = login_database.dbconnection.getConnection();
            String Firstname = request.getParameter("firstName");
            String Middlename = request.getParameter("middleName");
            String Lastname = request.getParameter("lastName");
            String Gender = request.getParameter("gender");
            String Dob = request.getParameter("dob");
            String bloodgrp = request.getParameter("bloodGroup");
            String gr = request.getParameter("grNo");
            String Stream = request.getParameter("stream");
            String clas = request.getParameter("studentClass");
            String Batch = request.getParameter("batch");
            String mob = request.getParameter("mobileNo");
            String mail = request.getParameter("personalMail");
            String umail = request.getParameter("universityMail");
            String Country = request.getParameter("country");
            String State = request.getParameter("state");
            String city = request.getParameter("city");
            String Fathersnumber = request.getParameter("fatherNo");
            String Fathersoccupation = request.getParameter("fatherOccupation");
            String Mothersname = request.getParameter("motherName"); 
            String Studentpassword = request.getParameter("studentPassword");

            String s_update = "update student set f_name=?,m_name=?,l_name=?,gender=?,dob=?,blood_group=?,gr_no=?,stream=?,class=?,batch=?,mo_no=?,p_mail=?,u_mail=?,country=?,state=?,city=?,f_no=?,f_occup=?,mo_name=?,pass=? where enroll_no=?";
            PreparedStatement s_ps = con.prepareStatement(s_update);
            
            s_ps.setString(1,Firstname );
            s_ps.setString(2,Middlename );
            s_ps.setString(3,Lastname );
            s_ps.setString(4,Gender );
            s_ps.setString(5,Dob);
            s_ps.setString(6,bloodgrp );
            s_ps.setString(7,gr );
            s_ps.setString(8,Stream );
            s_ps.setString(9,clas );
            s_ps.setString(10,Batch );
            s_ps.setString(11,mob );
            s_ps.setString(12,mail );
            s_ps.setString(13,umail );
            s_ps.setString(14,Country );
            s_ps.setString(15,State );
            s_ps.setString(16,city );
            s_ps.setString(17,Fathersnumber );
            s_ps.setString(18,Fathersoccupation );
            s_ps.setString(19,Mothersname );
            s_ps.setString(20,Studentpassword );
            s_ps.setString(21,enroll );
            
            int x= s_ps.executeUpdate();

            String l_update = "update login set name =?,password=?,email=? where login_id=?";
                PreparedStatement l_ps = con.prepareStatement(l_update);

                l_ps.setString(1, Firstname);
                l_ps.setString(2, Studentpassword);
                l_ps.setString(3,umail);
                l_ps.setString(4, enroll);

                int y = l_ps.executeUpdate();

                request.setAttribute("update", "true");
                RequestDispatcher rd = request.getRequestDispatcher("admin/a_pages/change_student_details.jsp");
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
