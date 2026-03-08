package Dal;

import Model.Patient;
import config.DBContext;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PatientDAO {

    public List<Patient> getAllPatients() throws Exception {

        List<Patient> list = new ArrayList<>();

        String sql = "SELECT * FROM patients";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement stm = conn.prepareStatement(sql);
             ResultSet rs = stm.executeQuery()) {

            while (rs.next()) {
                Patient p = new Patient();
                p.setId(rs.getInt("id"));
                p.setFullName(rs.getString("full_name"));
                p.setGender(rs.getString("gender"));
                p.setPhone(rs.getString("phone"));
                p.setEmail(rs.getString("email"));
                p.setAddress(rs.getString("address"));
                p.setDateOfBirth(rs.getDate("date_of_birth"));
                list.add(p);
            }
        }
        return list;
    }

    public void insertPatient(Patient p) throws Exception {

        String sql = "INSERT INTO patients (full_name, gender, phone, email, address, date_of_birth) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement stm = conn.prepareStatement(sql)) {
            stm.setString(1, p.getFullName());
            stm.setString(2, p.getGender());
            stm.setString(3, p.getPhone());
            stm.setString(4, p.getEmail());
            stm.setString(5, p.getAddress());
            stm.setDate(6, p.getDateOfBirth());
            stm.executeUpdate();
        }
    }

    public Patient getPatientById(int id) throws Exception {

        String sql = "SELECT * FROM patients WHERE id = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement stm = conn.prepareStatement(sql)) {
            stm.setInt(1, id);
            try (ResultSet rs = stm.executeQuery()) {
                if (rs.next()) {
                    Patient p = new Patient();
                    p.setId(rs.getInt("id"));
                    p.setFullName(rs.getString("full_name"));
                    p.setGender(rs.getString("gender"));
                    p.setPhone(rs.getString("phone"));
                    p.setEmail(rs.getString("email"));
                    p.setAddress(rs.getString("address"));
                    p.setDateOfBirth(rs.getDate("date_of_birth"));
                    return p;
                }
            }
        }
        return null;
    }
}