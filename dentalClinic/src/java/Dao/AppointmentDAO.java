package Dao;


import Model.Appointment;
import java.sql.Connection;
import java.sql.PreparedStatement;
import config.DBContext;

public class AppointmentDAO {

    public void insert(Appointment appointment) throws Exception {
        String sql = "INSERT INTO Appointment "
                + "(patient_id, dentist_id, room_id, appointment_time, status, created_by, created_at) "
                + "VALUES (?, ?, ?, ?, ?, ?, GETDATE())";

        try (Connection con = DBContext.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, appointment.getPatientId());
            ps.setLong(2, appointment.getDentistId());
            ps.setLong(3, appointment.getRoomId());
            ps.setTimestamp(4, java.sql.Timestamp.valueOf(appointment.getAppointmentTime()));
            ps.setString(5, appointment.getStatus());
            ps.setLong(6, appointment.getCreatedBy());

            ps.executeUpdate();
        }
    }
}