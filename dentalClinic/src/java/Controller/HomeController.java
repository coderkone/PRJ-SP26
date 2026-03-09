package Controller;

import Dal.DoctorDAO;
import Service.AppointmentService;
import Model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;

@WebServlet("/home")
public class HomeController extends HttpServlet {

    private final AppointmentService service = new AppointmentService();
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

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = null;
        
        if (session != null) {
            user = (User) session.getAttribute("user");
        }
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            String patientName = request.getParameter("patientName");
            String doctorName = request.getParameter("doctorName");
            String branch = request.getParameter("branch");
            LocalDate appointmentDate = LocalDate.parse(request.getParameter("appointmentDate"));
            String appointmentTime = request.getParameter("appointmentTime");
            String notes = request.getParameter("notes");
            
            long createdBy = user.getUserId();

            service.createAppointment(patientName, doctorName, branch, 
                    appointmentDate, appointmentTime, notes, createdBy);
            
            request.setAttribute("success", "Đặt lịch hẹn thành công! Chúng tôi sẽ liên hệ lại với bạn sớm.");
            loadDoctors(request);
            request.getRequestDispatcher("/home.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
            loadDoctors(request);
            request.getRequestDispatcher("/home.jsp").forward(request, response);
        }
    }
}
