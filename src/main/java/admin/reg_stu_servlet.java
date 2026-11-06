package admin;
import java.io.IOException;
import java.io.PrintWriter;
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
@WebServlet("/reg_stu_servlet")
public class reg_stu_servlet extends HttpServlet{
    public void doPost(HttpServletRequest request , HttpServletResponse response) throws IOException,ServletException {
         //admin ae register_student na form ma je new student nu enroll insert kayru hse ee ama get krsu  
        String enroll = request.getParameter("enrollmentNo");
         
        try {
           Connection con = login_database.dbconnection.getConnection();
           //hve db ma check krsu k ee same enroll upar thi koy bijo user registered nathi ne 
           String dup_check = "select login_id from login where login_id = ?";
           PreparedStatement ps_check = con.prepareStatement(dup_check);
           ps_check.setString(1, enroll);

           ResultSet rs_check = ps_check.executeQuery();
            // if user alredy exist krse to if run thase ane user alredy exist value set thase ane register_student.jsp ma forward thai jase
           if(rs_check.next()){
                request.setAttribute("error", "User already exist");
                request.setAttribute("userId", enroll);
                RequestDispatcher rd_check = request.getRequestDispatcher("admin/a_pages/register_student.jsp");
                rd_check.forward(request, response);
           }
           // if user already exist nath krtu to badho data form mathi get kri lese ane set kri dese
           else{
                
                String Firstname = request.getParameter("firstName");
                String Middlename = request.getParameter("middleName");
                String Lastname = request.getParameter("lastName");
                String Gender = request.getParameter("gender");
                String Date = request.getParameter("dob");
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
                String s_insert = "Insert into student values(? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ?)";
                PreparedStatement ps_ins_s = con.prepareStatement(s_insert);
                ps_ins_s.setString(1, Firstname);
                ps_ins_s.setString(2,  Middlename);
                ps_ins_s.setString(3,  Lastname);
                ps_ins_s.setString(4,  Gender);
                ps_ins_s.setString(5,  Date);
                ps_ins_s.setString(6,  bloodgrp);
                ps_ins_s.setString(7,  enroll);
                ps_ins_s.setString(8,  gr);
                ps_ins_s.setString(9,  Stream);
                ps_ins_s.setString(10,  clas);
                ps_ins_s.setString(11,  Batch);
                ps_ins_s.setString(12,  mob);
                ps_ins_s.setString(13,  mail);
                ps_ins_s.setString(14,  umail);
                ps_ins_s.setString(15,  Country);
                ps_ins_s.setString(16,  State);
                ps_ins_s.setString(17,  city);
                ps_ins_s.setString(18,  Fathersnumber);
                ps_ins_s.setString(19,  Fathersoccupation);
                ps_ins_s.setString(20,  Mothersname);
                ps_ins_s.setString(21,  Studentpassword);

                int x = ps_ins_s.executeUpdate();

                //login tablema je required values hse ee ama insert kri desu
                String l_insert = "Insert into login Values(? , ? , ? , ? , ?)";
                PreparedStatement ps_ins_l = con.prepareStatement(l_insert);
                ps_ins_l.setString(1, enroll);
                ps_ins_l.setString(2, Firstname);
                ps_ins_l.setString(3, Studentpassword);
                ps_ins_l.setString(4, umail);
                ps_ins_l.setString(5, "Student");

                int y = ps_ins_l.executeUpdate();
                // data insert thay jaay pchi apde ema message nu attribute set kri desu ane admin ne register_student na page upar forward kri desu
                request.setAttribute("message", "Data inserted successfully");
                RequestDispatcher rd_success = request.getRequestDispatcher("admin/a_pages/register_student.jsp");
                rd_success.forward(request, response);
                
                

           }
           con.close();
        } catch (Exception e) {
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