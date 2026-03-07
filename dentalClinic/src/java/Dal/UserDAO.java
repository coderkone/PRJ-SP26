package Dal;

import Model.User;
import config.DBContext;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {

    public User get(String username, String passwordHash) throws Exception {

        Connection conn = DBContext.getConnection();

        String sql = """
                     SELECT id, username, password_hash, role, status
                     FROM Users
                     WHERE username = ? 
                     AND password_hash = ?
                     AND status = 'ACTIVE'
                     """;

        PreparedStatement stm = conn.prepareStatement(sql);
        stm.setString(1, username);
        stm.setString(2, passwordHash);

        ResultSet rs = stm.executeQuery();

        if (rs.next()) {
            User user = new User();

            user.setUserId(rs.getLong("id"));
            user.setUsername(rs.getString("username"));
            user.setPassword(rs.getString("password_hash"));
            user.setRoleId(rs.getString("role"));
            user.setStatus(rs.getString("status"));
            user.setCreatedAt(rs.getTimestamp("created_at"));

            conn.close();
            return user;
        }

        conn.close();
        return null;
    }
}