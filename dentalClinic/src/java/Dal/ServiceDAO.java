package Dal;

import Model.Service;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import config.DBContext;

public class ServiceDAO {

    public List<Service> getAll() throws Exception {
        List<Service> services = new ArrayList<>();
        String sql = "SELECT service_id, name, price FROM services ORDER BY name";

        try (Connection con = DBContext.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Service service = new Service();
                service.setServiceId(rs.getInt("service_id"));
                service.setName(rs.getString("name"));
                service.setPrice(rs.getBigDecimal("price"));
                services.add(service);
            }
        }
        return services;
    }
}
