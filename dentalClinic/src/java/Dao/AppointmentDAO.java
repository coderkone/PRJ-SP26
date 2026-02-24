package Dao;

import Model.Appointment;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Date;
import config.DBContext;

public class AppointmentDAO {

    public void insert(Appointment appointment) throws Exception {
        String sql = "INSERT INTO Appointment "
                + "(patient_name, doctor_name, branch, appointment_date, appointment_time, notes, status, created_by, created_at) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, GETDATE())";

        try (Connection con = DBContext.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, appointment.getPatientName());
            ps.setString(2, appointment.getDoctorName());
            ps.setString(3, appointment.getBranch());
            ps.setDate(4, Date.valueOf(appointment.getAppointmentDate()));
            ps.setString(5, appointment.getAppointmentTime());
            ps.setString(6, appointment.getNotes());
            ps.setString(7, appointment.getStatus());
            ps.setLong(8, appointment.getCreatedBy());

            ps.executeUpdate();
        }
    }
}