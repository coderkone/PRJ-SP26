package Dal;

import Model.Doctor;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import config.DBContext;

public class DoctorDAO {

    public List<Doctor> getAll() throws Exception {
        List<Doctor> doctors = new ArrayList<>();
        String sql = "SELECT user_id, username FROM users WHERE role = 'dentist' ORDER BY username";

        try (Connection con = DBContext.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                long dentistId = rs.getInt("user_id");
                String name = rs.getString("username");
                doctors.add(new Doctor(dentistId, name));
            }
        }
        return doctors;
    }
}


