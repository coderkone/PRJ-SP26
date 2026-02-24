package Controller;


import Service.AppointmentService;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
@WebServlet("/appointment")
public class AppointmentServlet extends HttpServlet {

    private AppointmentService service = new AppointmentService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/view/appointment/create.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            long patientId = Long.parseLong(request.getParameter("patientId"));
            long dentistId = Long.parseLong(request.getParameter("dentistId"));
            long roomId = Long.parseLong(request.getParameter("roomId"));
            LocalDateTime time = LocalDateTime.parse(request.getParameter("appointmentTime"));
            long createdBy = 1;

            service.createAppointment(patientId, dentistId, roomId, time, createdBy);

            response.sendRedirect("appointment-success.jsp");

        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/view/create.jsp")
                    .forward(request, response);
        }
    }
}