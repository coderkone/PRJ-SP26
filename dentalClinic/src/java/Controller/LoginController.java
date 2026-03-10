package Controller;

import Dal.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import Model.User;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet(urlPatterns = "/login")
public class LoginController extends HttpServlet {

    @Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {

    String username = req.getParameter("username");
    String password = req.getParameter("password");

    UserDAO udao = new UserDAO();
    User u = null;

    try {
        u = udao.get(username, password);
    } catch (Exception ex) {
        Logger.getLogger(LoginController.class.getName()).log(Level.SEVERE, null, ex);
    }

    if (u != null) {
        HttpSession session = req.getSession();
        session.setAttribute("user", u);
        session.setMaxInactiveInterval(30 * 60);

        resp.sendRedirect(req.getContextPath() + "/home");
        return;   // rất quan trọng
    }

    req.setAttribute("message", "Login Failed!");
    req.getRequestDispatcher("view/login.jsp").forward(req, resp);
}

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("view/login.jsp").forward(req, resp);
    }
}
