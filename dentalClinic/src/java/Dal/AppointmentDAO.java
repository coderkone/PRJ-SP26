package Dal;

import Model.Appointment;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import config.DBContext;

public class AppointmentDAO {

    public int insert(Appointment appointment) throws Exception {
        String sql = "INSERT INTO appointments "
                + "(patient_id, dentist_id, room_id, service_id, appointment_date, appointment_time, notes, status, created_at, updated_at) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, GETDATE(), GETDATE())";

        try (Connection con = DBContext.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, appointment.getPatientId());
            ps.setInt(2, appointment.getDentistId());
            ps.setInt(3, appointment.getRoomId());
            ps.setInt(4, appointment.getServiceId());
            ps.setDate(5, appointment.getAppointmentDate());
            ps.setTime(6, appointment.getAppointmentTime());
            ps.setString(7, appointment.getNotes());
            ps.setString(8, appointment.getStatus() != null ? appointment.getStatus() : "SCHEDULED");

            int result = ps.executeUpdate();
            if (result > 0) {
                try (ResultSet generatedKeys = ps.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        return generatedKeys.getInt(1);
                    }
                }
            }
        }
        return -1;
    }

    public Appointment get(int appointmentId) throws Exception {
        String sql = "SELECT appointment_id, patient_id, dentist_id, room_id, service_id, "
                + "appointment_date, appointment_time, notes, status, created_at, updated_at "
                + "FROM appointments WHERE appointment_id = ?";

        try (Connection con = DBContext.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, appointmentId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapResultSetToAppointment(rs);
            }
        }
        return null;
    }

    public List<Appointment> getAll() throws Exception {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT appointment_id, patient_id, dentist_id, room_id, service_id, "
                + "appointment_date, appointment_time, notes, status, created_at, updated_at "
                + "FROM appointments ORDER BY appointment_date DESC";

        try (Connection con = DBContext.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToAppointment(rs));
            }
        }
        return list;
    }

    private Appointment mapResultSetToAppointment(ResultSet rs) throws Exception {
        Appointment appointment = new Appointment();
        appointment.setAppointmentId(rs.getInt("appointment_id"));
        appointment.setPatientId(rs.getInt("patient_id"));
        appointment.setDentistId(rs.getInt("dentist_id"));
        appointment.setRoomId(rs.getInt("room_id"));
        appointment.setServiceId(rs.getInt("service_id"));
        appointment.setAppointmentDate(rs.getDate("appointment_date"));
        appointment.setAppointmentTime(rs.getTime("appointment_time"));
        appointment.setNotes(rs.getString("notes"));
        appointment.setStatus(rs.getString("status"));
        appointment.setCreatedAt(rs.getDate("created_at"));
        appointment.setUpdatedAt(rs.getDate("updated_at"));
        return appointment;
    }
}
