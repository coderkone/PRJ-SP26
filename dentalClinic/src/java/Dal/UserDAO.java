package Dal;

import Model.User;
import config.DBContext;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {

    public User get(String email, String passwordHash) throws Exception {

       String sql = "SELECT id, username, email, password_hash, role, status "
           + "FROM Users "
           + "WHERE email = ? "
           + "AND password_hash = ? "
           + "AND status = 'ACTIVE'";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement stm = conn.prepareStatement(sql)) {

            stm.setString(1, email);
            stm.setString(2, passwordHash);

            ResultSet rs = stm.executeQuery();

            if (rs.next()) {
                User user = new User();

                user.setUserId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password_hash"));
                user.setRoleId(rs.getInt("role"));

                return user;
            }
        }

        return null;
    }
}