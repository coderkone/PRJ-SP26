package Service;


import Dao.AppointmentDAO;
import Model.Appointment;
import java.time.LocalDateTime;

public class AppointmentService {

    private AppointmentDAO dao = new AppointmentDAO();

    public void createAppointment(long patientId,
                                  long dentistId,
                                  long roomId,
                                  LocalDateTime time,
                                  long createdBy) throws Exception {

        if (time.isBefore(LocalDateTime.now())) {
            throw new IllegalArgumentException("Appointment time must be in future");
        }

        Appointment appointment = new Appointment(
                patientId,
                dentistId,
                roomId,
                time,
                "SCHEDULED",
                createdBy
        );

        dao.insert(appointment);
    }
}