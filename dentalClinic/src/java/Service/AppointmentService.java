package Service;

import Dao.AppointmentDAO;
import Model.Appointment;
import java.time.LocalDate;

public class AppointmentService {

    private final AppointmentDAO dao = new AppointmentDAO();

    public void createAppointment(String patientName, String doctorName, String branch,
                                  LocalDate appointmentDate, String appointmentTime,
                                  String notes, long createdBy) throws Exception {

        if (patientName == null || patientName.trim().isEmpty()) {
            throw new IllegalArgumentException("Patient name is required");
        }
        if (doctorName == null || doctorName.trim().isEmpty()) {
            throw new IllegalArgumentException("Doctor name is required");
        }
        if (appointmentDate == null || appointmentDate.isBefore(LocalDate.now())) {
            throw new IllegalArgumentException("Appointment date must be in future");
        }

        Appointment appointment = new Appointment(
                patientName.trim(),
                doctorName.trim(),
                branch,
                appointmentDate,
                appointmentTime,
                notes != null ? notes.trim() : "",
                "SCHEDULED",
                createdBy
        );

        dao.insert(appointment);
    }
}