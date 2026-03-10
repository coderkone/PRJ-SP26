package Controller;

import Dal.DoctorDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/doctors")
public class DoctorController extends HttpServlet {

    private final DoctorDAO doctorDAO = new DoctorDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("doctors", doctorDAO.getAll());
        } catch (Exception e) {
            request.setAttribute("doctors", new java.util.ArrayList<>());
            request.setAttribute("error", "Không thể tải dữ liệu bác sĩ. Vui lòng thử lại.");
        }
        request.getRequestDispatcher("/view/doctors.jsp")
                .forward(request, response);
    }
}
