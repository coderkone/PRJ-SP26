package Controller;

import Dal.ServiceDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/services")
public class ServiceController extends HttpServlet {

    private final ServiceDAO serviceDAO = new ServiceDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("services", serviceDAO.getAll());
        } catch (Exception e) {
            request.setAttribute("services", new java.util.ArrayList<>());
            request.setAttribute("error", "Không thể tải dữ liệu dịch vụ. Vui lòng thử lại.");
        }
        request.getRequestDispatcher("/view/services.jsp")
                .forward(request, response);
    }
}
