package login_database;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login_servlet") // annotation
public class login_servlet extends HttpServlet {
    public void doPost(HttpServletRequest request,HttpServletResponse response) throws IOException {
        // storing the value of username and password in local variable (id , password) fetched from the form
        String id = request.getParameter("username");
        String password = request.getParameter("password");
        try{
             // Connect to database
            Connection con = dbconnection.getConnection();

            // SQL query to fetch role and name from the database as we have to redirect that user according to his/her respective role
            String sql = "SELECT role,name FROM login WHERE login_id = ? AND password = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            // setting the id and pass which we have already stored in local variable previously
            ps.setString(1, id);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            // if login is succesful then if part will execute
            if (rs.next()) {

                // fetching the role and username 
                String type = rs.getString("role");
                String name = rs.getString("name");

                // Create session
                HttpSession session = request.getSession();

                // setting the attribute using session object
                session.setAttribute("userid", id);
                session.setAttribute("name", name);
                //if the role is equal to admin this  part will execute
                if(type.equalsIgnoreCase("admin")) {
                    // forwading the request to admin.jsp
                    RequestDispatcher rd = request.getRequestDispatcher("admin/a_pages/admin_d.jsp");
                    rd.forward(request, response);
                } 
                //if the role is equal to student this  part will execute
                else if (type.equalsIgnoreCase("student")) {
                    // forwading the request student_dashboard.jsp 
                    RequestDispatcher rd = request.getRequestDispatcher("student/s_pages/student_dashboard.jsp");
                    rd.forward(request, response);

                } 
                //if the role is equal to professor this  part will execute
                else if (type.equalsIgnoreCase("professor")) {
                    // forwading the request to professor_dashboad.jsp
                    RequestDispatcher rd = request.getRequestDispatcher("professor/p_pages/professor_dashboard.jsp");
                    rd.forward(request, response);

                }
                
            }
            // if login failed (no user found) then this part will execute
            else{

                // setting the error message and forwading the request to index.jsp
                request.setAttribute("error", "Invalid UserId Or Password");
                request.setAttribute("userId", id);
                RequestDispatcher rd = request.getRequestDispatcher("index.jsp");
                rd.forward(request, response);
            }

        con.close(); 
        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Database Error</h2>"+
                "<p>" + e.getMessage() + "</p>"
            );
        }
    }
}