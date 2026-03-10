package Controller;

import Dal.DoctorDAO;
import Dal.RoomDAO;
import Dal.ServiceDAO;
import Service.AppointmentService;
import Model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;

@WebServlet("/appointment")
public class AppointmentServlet extends HttpServlet {

    private final AppointmentService service = new AppointmentService();
    private final DoctorDAO doctorDAO = new DoctorDAO();
    private final RoomDAO roomDAO = new RoomDAO();
    private final ServiceDAO serviceDAO = new ServiceDAO();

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
            request.setAttribute("rooms", roomDAO.getAll());
            request.setAttribute("services", serviceDAO.getAll());
            request.setAttribute("currentUser", user);
        } catch (Exception e) {
            request.setAttribute("doctors", new java.util.ArrayList<>());
            request.setAttribute("rooms", new java.util.ArrayList<>());
            request.setAttribute("services", new java.util.ArrayList<>());
            request.setAttribute("currentUser", user);
            request.setAttribute("error", "Không thể tải dữ liệu. Vui lòng thử lại.");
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
            String patientPhone = request.getParameter("phone");
            String patientEmail = request.getParameter("email");
            int dentistId = Integer.parseInt(request.getParameter("dentistId"));
            int roomId = Integer.parseInt(request.getParameter("roomId"));
            int serviceId = Integer.parseInt(request.getParameter("serviceId"));
            Date appointmentDate = Date.valueOf(request.getParameter("appointmentDate"));
            Time appointmentTime = Time.valueOf(request.getParameter("appointmentTime") + ":00");
            String notes = request.getParameter("notes");

            service.createAppointment(patientName, patientPhone, patientEmail,
                    dentistId, roomId, serviceId, appointmentDate, appointmentTime, notes);
            
            // Set success message and forward back to create.jsp
            request.setAttribute("success", "Đặt lịch hẹn thành công! Chúng tôi sẽ liên hệ lại với bạn sớm.");
            try {
                request.setAttribute("doctors", doctorDAO.getAll());
                request.setAttribute("rooms", roomDAO.getAll());
                request.setAttribute("services", serviceDAO.getAll());
            } catch (Exception e) {
                request.setAttribute("doctors", new java.util.ArrayList<>());
                request.setAttribute("rooms", new java.util.ArrayList<>());
                request.setAttribute("services", new java.util.ArrayList<>());
            }
            request.setAttribute("currentUser", user);
            request.getRequestDispatcher("/view/appointment/create.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            request.setAttribute("currentUser", user);
            try {
                request.setAttribute("doctors", doctorDAO.getAll());
                request.setAttribute("rooms", roomDAO.getAll());
                request.setAttribute("services", serviceDAO.getAll());
            } catch (Exception ex) {
                request.setAttribute("doctors", new java.util.ArrayList<>());
                request.setAttribute("rooms", new java.util.ArrayList<>());
                request.setAttribute("services", new java.util.ArrayList<>());
            }
            request.getRequestDispatcher("/view/appointment/create.jsp")
                    .forward(request, response);
        }
    }
}