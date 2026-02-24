package Dao;

import Model.Doctor;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import config.DBContext;

public class DoctorDAO {

    public List<Doctor> getAll() throws Exception {
        List<Doctor> doctors = new ArrayList<>();
        String sql = "SELECT id, name FROM Doctor WHERE is_active = 1 ORDER BY name";

        try (Connection con = DBContext.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                doctors.add(new Doctor(rs.getLong("id"), rs.getString("name")));
            }
        }
        return doctors;
    }
}
