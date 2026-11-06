package login_database;

import java.io.IOException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/logout_servlet")
public class logout_servlet extends HttpServlet{
    protected  void doGet(HttpServletRequest request , HttpServletResponse response) throws IOException {
         HttpSession session = request.getSession(false);
         // Destroy the session
        if (session != null) {
            session.invalidate();
        }

        // Redirect to login page
        response.sendRedirect("index.jsp");
    }
}