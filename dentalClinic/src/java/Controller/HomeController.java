package Controller;

import Dal.DoctorDAO;
import Model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/home")
public class HomeController extends HttpServlet {

    private final DoctorDAO doctorDAO = new DoctorDAO();

    private void loadDoctors(HttpServletRequest request) {
        try {
            var doctors = doctorDAO.getAll();
            request.setAttribute("doctors", doctors != null ? doctors : new ArrayList<>());
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("doctors", new ArrayList<>());
            request.setAttribute("doctorError", "Không thể tải danh sách bác sĩ: " + e.getMessage());
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        loadDoctors(request);
        request.getRequestDispatcher("/home.jsp").forward(request, response);
    }
}
