package Dal;

import Model.Room;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import config.DBContext;

public class RoomDAO {

    public List<Room> getAll() throws Exception {
        List<Room> rooms = new ArrayList<>();
        String sql = "SELECT room_id, room_number, room_type FROM rooms ORDER BY room_number";

        try (Connection con = DBContext.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Room room = new Room();
                room.setRoomId(rs.getInt("room_id"));
                room.setRoomNumber(rs.getString("room_number"));
                room.setRoomType(rs.getString("room_type"));
                rooms.add(room);
            }
        }
        return rooms;
    }
}
