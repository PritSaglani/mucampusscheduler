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

@WebServlet("/reg_prof_servlet")
public class reg_prof_servlet extends HttpServlet {
    public void doPost(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
        
        //admin ae register_professor na form ma je new faculty nu id insert kayru hse ee ama get krsu 
        String facultyid = request.getParameter("facultyId");

        try{
            Connection con = login_database.dbconnection.getConnection();

            //hve db ma check krsu k ee same id upar thi koy bijo user registered nathi ne
            String dup_check = "Select login_id from login where login_id = ?";
            PreparedStatement ps_check = con.prepareStatement(dup_check);
            ps_check.setString(1, facultyid);
            ResultSet rs_check = ps_check.executeQuery();

            //jo same id thi bijo user registered hse toh aa if run thase
            if(rs_check.next()) {

                //same id upar hse atle apde error msg set kri ne admin ne register_professoor vada page upar forward kri desu
                request.setAttribute("error", "User Already Exist");
                request.setAttribute("userId", facultyid);
                RequestDispatcher rd_check = request.getRequestDispatcher("admin/a_pages/register_professor.jsp");
                rd_check.forward(request, response);
            }

            //jo ee id thi ekoy user registered nay hoy toh else part run tase
            else{

                //register_professor na form ma admin ae je details fill kayri hse ee ama get krsu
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

                //hve get kare li values db ma add krsu
                String f_insert = "insert into faculty values(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
                PreparedStatement ps_ins_f = con.prepareStatement(f_insert);
                ps_ins_f.setString(1, firstname);
                ps_ins_f.setString(2, middlename);
                ps_ins_f.setString(3, lastname);
                ps_ins_f.setString(4, gender);
                ps_ins_f.setString(5, dob);
                ps_ins_f.setString(6, bloodgroup);
                ps_ins_f.setString(7, facultyid);
                ps_ins_f.setString(8, department);
                ps_ins_f.setString(9, facultyrole);
                ps_ins_f.setString(10, qualification);
                ps_ins_f.setString(11, experience);
                ps_ins_f.setString(12, joiningdate);
                ps_ins_f.setString(13, cabinlocation);
                ps_ins_f.setString(14, contactno);
                ps_ins_f.setString(15, personalmail);
                ps_ins_f.setString(16, umail);
                ps_ins_f.setString(17, country);
                ps_ins_f.setString(18, state);
                ps_ins_f.setString(19, city);
                ps_ins_f.setString(20, facultypassword);

                int x = ps_ins_f.executeUpdate();

                //login tablema je required values hse ee ama insert kri desu
                String l_insert = "insert into login values(?,?,?,?,?)";
                PreparedStatement ps_ins_l = con.prepareStatement(l_insert);
                ps_ins_l.setString(1, facultyid);
                ps_ins_l.setString(2, firstname);
                ps_ins_l.setString(3, facultypassword);
                ps_ins_l.setString(4, umail);
                ps_ins_l.setString(5, "professor");

                int y = ps_ins_l.executeUpdate();

                // data insert thay jaay pchi apde ema message nu attribute set kri desu ane admin ne register_professor na page upar forward kri desu
                request.setAttribute("message", "Data Inserted successfully!");
                RequestDispatcher rd_success = request.getRequestDispatcher("admin/a_pages/register_professor.jsp");
                rd_success.forward(request, response);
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
