package Dal;

import Model.Patient;
import config.DBContext;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PatientDAO {

    public List<Patient> getAllPatients() throws Exception {

        List<Patient> list = new ArrayList<>();

        String sql = "SELECT patient_id, name, gender, phone, email, address, date_of_birth, created_at, updated_at FROM patients";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement stm = conn.prepareStatement(sql);
             ResultSet rs = stm.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToPatient(rs));
            }
        }
        return list;
    }

    public Patient getByPhone(String phone) throws Exception {
        String sql = "SELECT patient_id, name, phone, email, date_of_birth, gender, address, created_at, updated_at "
                + "FROM patients WHERE phone = ?";
        
        try (Connection conn = DBContext.getConnection();
             PreparedStatement stm = conn.prepareStatement(sql)) {
            
            stm.setString(1, phone);
            ResultSet rs = stm.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToPatient(rs);
            }
        }
        return null;
    }

    public int create(Patient p) throws Exception {
        String sql = "INSERT INTO patients (name, phone, email, date_of_birth, gender, address, created_at, updated_at) "
                + "VALUES (?, ?, ?, ?, ?, ?, GETDATE(), GETDATE())";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement stm = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stm.setString(1, p.getName());
            stm.setString(2, p.getPhone());
            stm.setString(3, p.getEmail());
            stm.setDate(4, p.getDateOfBirth());
            stm.setString(5, p.getGender());
            stm.setString(6, p.getAddress());
            
            int result = stm.executeUpdate();
            
            if (result > 0) {
                try (ResultSet generatedKeys = stm.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        return generatedKeys.getInt(1);
                    }
                }
            }
        }
        return -1;
    }

    // Backward compatibility alias
    public void insertPatient(Patient p) throws Exception {
        create(p);
    }

    public Patient getPatientById(int patientId) throws Exception {
        String sql = "SELECT patient_id, name, phone, email, date_of_birth, gender, address, created_at, updated_at "
                + "FROM patients WHERE patient_id = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement stm = conn.prepareStatement(sql)) {
            stm.setInt(1, patientId);
            try (ResultSet rs = stm.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToPatient(rs);
                }
            }
        }
        return null;
    }

    private Patient mapResultSetToPatient(ResultSet rs) throws Exception {
        Patient p = new Patient();
        p.setPatientId(rs.getInt("patient_id"));
        p.setName(rs.getString("name"));
        p.setGender(rs.getString("gender"));
        p.setPhone(rs.getString("phone"));
        p.setEmail(rs.getString("email"));
        p.setAddress(rs.getString("address"));
        p.setDateOfBirth(rs.getDate("date_of_birth"));
        p.setCreatedAt(rs.getDate("created_at"));
        p.setUpdatedAt(rs.getDate("updated_at"));
        return p;
    }
}