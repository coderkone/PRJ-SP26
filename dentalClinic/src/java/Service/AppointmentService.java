package Service;

import Dal.AppointmentDAO;
import Dal.PatientDAO;
import Model.Appointment;
import Model.Patient;
import java.sql.Date;
import java.sql.Time;

public class AppointmentService {

    private final AppointmentDAO appointmentDAO = new AppointmentDAO();
    private final PatientDAO patientDAO = new PatientDAO();

    public int createAppointment(String patientName, String patientPhone, String patientEmail,
                                 int dentistId, int roomId, int serviceId,
                                 Date appointmentDate, Time appointmentTime,
                                 String notes) throws Exception {

        if (patientName == null || patientName.trim().isEmpty()) {
            throw new IllegalArgumentException("Patient name is required");
        }
        if (patientPhone == null || patientPhone.trim().isEmpty()) {
            throw new IllegalArgumentException("Phone is required");
        }
        if (appointmentDate == null) {
            throw new IllegalArgumentException("Appointment date is required");
        }
        if (dentistId <= 0 || roomId <= 0 || serviceId <= 0) {
            throw new IllegalArgumentException("Invalid dentist, room, or service");
        }

        // Create or get patient
        Patient existingPatient = patientDAO.getByPhone(patientPhone.trim());
        int patientId;

        if (existingPatient != null) {
            patientId = existingPatient.getPatientId();
        } else {
            Patient newPatient = new Patient(
                    patientName.trim(),
                    null,
                    patientPhone.trim(),
                    patientEmail != null ? patientEmail.trim() : null,
                    null
            );
            patientId = patientDAO.create(newPatient);
            if (patientId <= 0) {
                throw new Exception("Failed to create patient");
            }
        }

        // Create appointment
        Appointment appointment = new Appointment(
                patientId,
                dentistId,
                roomId,
                serviceId,
                appointmentDate,
                appointmentTime,
                notes != null ? notes.trim() : "",
                "SCHEDULED"
        );

        return appointmentDAO.insert(appointment);
    }
}

