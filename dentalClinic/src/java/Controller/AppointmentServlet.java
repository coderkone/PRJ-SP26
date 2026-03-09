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

@WebServlet("/appointment")
public class AppointmentServlet extends HttpServlet {

    private final AppointmentService service = new AppointmentService();
    private final DoctorDAO doctorDAO = new DoctorDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        User user = null;
        
        if (session != null) {
            user = (User) session.getAttribute("user");
        }
        
        // Redirect to login if not authenticated
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        try {
            request.setAttribute("doctors", doctorDAO.getAll());
            request.setAttribute("currentUser", user);
        } catch (Exception e) {
            request.setAttribute("doctors", new java.util.ArrayList<>());
            request.setAttribute("currentUser", user);
        }
        request.getRequestDispatcher("/view/appointment/create.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        User user = null;
        
        if (session != null) {
            user = (User) session.getAttribute("user");
        }
        
        // Redirect to login if not authenticated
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
            
            // Get logged-in user's ID instead of hardcoding
            long createdBy = user.getUserId();

            service.createAppointment(patientName, doctorName, branch, 
                    appointmentDate, appointmentTime, notes, createdBy);
            
            // Set success message and forward back to create.jsp
            request.setAttribute("success", "Đặt lịch hẹn thành công! Chúng tôi sẽ liên hệ lại với bạn sớm.");
            try {
                request.setAttribute("doctors", doctorDAO.getAll());
            } catch (Exception e) {
                request.setAttribute("doctors", new java.util.ArrayList<>());
            }
            request.setAttribute("currentUser", user);
            request.getRequestDispatcher("/view/appointment/create.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            request.setAttribute("currentUser", user);
            try {
                request.setAttribute("doctors", doctorDAO.getAll());
            } catch (Exception ex) {
                request.setAttribute("doctors", new java.util.ArrayList<>());
            }
            request.getRequestDispatcher("/view/appointment/create.jsp")
                    .forward(request, response);
        }
    }
}