package Controller;

import Service.AppointmentService;
import Dao.DoctorDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/appointment")
public class AppointmentServlet extends HttpServlet {

    private final AppointmentService service = new AppointmentService();
    private final DoctorDAO doctorDAO = new DoctorDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("doctors", doctorDAO.getAll());
        } catch (Exception e) {
            request.setAttribute("doctors", new java.util.ArrayList<>());
        }
        request.getRequestDispatcher("/view/appointment/create.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String patientName = request.getParameter("patientName");
            String doctorName = request.getParameter("doctorName");
            String branch = request.getParameter("branch");
            LocalDate appointmentDate = LocalDate.parse(request.getParameter("appointmentDate"));
            String appointmentTime = request.getParameter("appointmentTime");
            String notes = request.getParameter("notes");
            long createdBy = 1;

            service.createAppointment(patientName, doctorName, branch, 
                    appointmentDate, appointmentTime, notes, createdBy);
            
            response.sendRedirect("/dentalClinic/view/appointment/success.jsp");

        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/view/appointment/create.jsp")
                    .forward(request, response);
        }
    }
}